/*
 * Princess Maker 2 resource conversion cache.
 *
 * PT1 -> P2IM: PT1 record headers and their decompressed payloads are kept in
 * original order. This includes type-3 masks and type-4 palette/control data.
 * TXT -> P2TX: remove the English DOS wrapper and decompress the original
 * script command stream without interpreting or rewriting commands.
 * Other members -> P2AS: preserve bytes exactly in a tagged container; this
 * keeps MAP/ATR/BNK/M/MMD/COM/EFC and any future asset types available to the
 * native engine without pretending an unsupported codec has been implemented.
 *
 * No individual asset names or game-state values are embedded here. The only
 * constants below describe documented file/container formats.
 */
#include <pspkernel.h>
#include <pspiofilemgr.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include "assets.h"

#define DATA_DIR "data"
#define CACHE_DIR "data_psp"
#define PATH_CAP 512u
#define LBX_ENTRY_SIZE 20u
#define LBX_FOOTER_SIZE 6u
#define LBX_MAX_ENTRIES 4096u
#define ASSET_FILE_LIMIT (32u * 1024u * 1024u)
#define PT1_RECORD_LIMIT 8192u
#define PT1_PAYLOAD_LIMIT (4u * 1024u * 1024u)
#define SCRIPT_OUTPUT_LIMIT (4u * 1024u * 1024u)
#define CACHE_VERSION 1u

typedef struct LbxEntry {
    char name[13];
    uint32_t offset;
    uint32_t size;
} LbxEntry;

static uint16_t rd16(const uint8_t *p) {
    return (uint16_t)((uint16_t)p[0] | ((uint16_t)p[1] << 8));
}

static uint32_t rd32(const uint8_t *p) {
    return (uint32_t)p[0] | ((uint32_t)p[1] << 8) |
           ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}

static void wr16(uint8_t *p, uint16_t v) {
    p[0] = (uint8_t)v;
    p[1] = (uint8_t)(v >> 8);
}

static void wr32(uint8_t *p, uint32_t v) {
    p[0] = (uint8_t)v;
    p[1] = (uint8_t)(v >> 8);
    p[2] = (uint8_t)(v >> 16);
    p[3] = (uint8_t)(v >> 24);
}

static uint32_t crc32_update(uint32_t crc, const uint8_t *data, unsigned int size) {
    unsigned int i;
    for (i = 0; i < size; ++i) {
        unsigned int bit;
        crc ^= data[i];
        for (bit = 0; bit < 8; ++bit)
            crc = (crc >> 1) ^ (0xEDB88320u & (uint32_t)-(int32_t)(crc & 1u));
    }
    return crc;
}

static uint32_t crc32_bytes(const uint8_t *data, unsigned int size) {
    return crc32_update(0xFFFFFFFFu, data, size) ^ 0xFFFFFFFFu;
}

static int read_exact(SceUID fd, void *buffer, unsigned int size) {
    unsigned int done = 0;
    while (done < size) {
        int got = sceIoRead(fd, (uint8_t *)buffer + done, (SceSize)(size - done));
        if (got <= 0) return 0;
        done += (unsigned int)got;
    }
    return 1;
}

static int write_exact(SceUID fd, const void *buffer, unsigned int size) {
    unsigned int done = 0;
    while (done < size) {
        int put = sceIoWrite(fd, (const uint8_t *)buffer + done, (SceSize)(size - done));
        if (put <= 0) return 0;
        done += (unsigned int)put;
    }
    return 1;
}

static int read_at(SceUID fd, uint32_t offset, void *buffer, unsigned int size) {
    if (sceIoLseek(fd, (SceOff)offset, SEEK_SET) < 0) return 0;
    return read_exact(fd, buffer, size);
}

static int suffix_equal(const char *name, const char *suffix) {
    size_t n = strlen(name), s = strlen(suffix), i;
    if (n < s) return 0;
    name += n - s;
    for (i = 0; i < s; ++i)
        if (toupper((unsigned char)name[i]) != toupper((unsigned char)suffix[i])) return 0;
    return 1;
}

static int valid_asset_name(const char *name) {
    const char *p;
    if (name == NULL || name[0] == '\0' || strstr(name, "..") != NULL) return 0;
    for (p = name; *p; ++p)
        if (*p == '/' || *p == '\\' || *p == ':') return 0;
    return 1;
}

static int make_path(char *out, size_t cap, const char *fmt,
                     const char *a, const char *b, const char *c) {
    int n = snprintf(out, cap, fmt, a, b, c);
    return n >= 0 && (size_t)n < cap;
}

static int output_path_for(const char *archive, const char *member,
                           char *out, size_t cap) {
    const char *suffix;
    if (!valid_asset_name(archive) || !valid_asset_name(member)) return 0;
    if (suffix_equal(member, ".PT1")) suffix = ".p2im";
    else if (suffix_equal(member, ".TXT")) suffix = ".p2tx";
    else suffix = ".p2as";
    {
        int n = snprintf(out, cap, "%s/%s/%s%s", CACHE_DIR, archive, member, suffix);
        return n >= 0 && (size_t)n < cap;
    }
}

int pm2_asset_converted_path(const char *archive_stem, const char *member_name,
                             char *output, size_t output_capacity) {
    return output_path_for(archive_stem, member_name, output, output_capacity);
}

static int extension_tag(const char *name, char tag[8]) {
    const char *dot = strrchr(name, '.');
    size_t i, n = 0;
    memset(tag, 0, 8);
    if (dot == NULL) return 1;
    ++dot;
    while (dot[n] != '\0' && n < 7) {
        tag[n] = (char)toupper((unsigned char)dot[n]);
        ++n;
    }
    for (i = n; i < 8; ++i) tag[i] = 0;
    return 1;
}

static int read_archive_entries(SceUID fd, SceOff file_size,
                                LbxEntry **entries_out, uint16_t *count_out,
                                uint32_t *toc_offset_out) {
    uint8_t footer[LBX_FOOTER_SIZE];
    uint8_t *toc = NULL;
    LbxEntry *entries = NULL;
    uint16_t count;
    uint32_t toc_offset;
    unsigned int toc_size, i;
    int ok = 0;

    *entries_out = NULL;
    *count_out = 0;
    if (file_size < (SceOff)LBX_FOOTER_SIZE ||
        !read_at(fd, (uint32_t)(file_size - LBX_FOOTER_SIZE), footer, sizeof(footer))) return 0;
    count = rd16(footer);
    toc_offset = rd32(footer + 2);
    if (count == 0 || count > LBX_MAX_ENTRIES) return 0;
    toc_size = (unsigned int)count * LBX_ENTRY_SIZE;
    if ((uint64_t)toc_offset + toc_size != (uint64_t)file_size - LBX_FOOTER_SIZE) return 0;
    toc = (uint8_t *)malloc(toc_size);
    entries = (LbxEntry *)calloc(count, sizeof(*entries));
    if (toc == NULL || entries == NULL || !read_at(fd, toc_offset, toc, toc_size)) goto done;

    for (i = 0; i < count; ++i) {
        const uint8_t *raw = toc + i * LBX_ENTRY_SIZE;
        size_t n = 12, j;
        uint32_t offset = rd32(raw + 12);
        uint32_t size = rd32(raw + 16);
        while (n > 0 && (raw[n - 1] == 0 || raw[n - 1] == ' ')) --n;
        if (n == 0 || n > 12) goto done;
        for (j = 0; j < n; ++j) {
            if (raw[j] == '/' || raw[j] == '\\' || raw[j] == ':' || raw[j] < 0x20) goto done;
        }
        if ((uint64_t)offset + size > toc_offset || size > ASSET_FILE_LIMIT) goto done;
        memcpy(entries[i].name, raw, n);
        entries[i].name[n] = '\0';
        entries[i].offset = offset;
        entries[i].size = size;
    }
    *entries_out = entries;
    *count_out = count;
    *toc_offset_out = toc_offset;
    entries = NULL;
    ok = 1;

done:
    free(toc);
    free(entries);
    return ok;
}

static int archive_crc(SceUID fd, uint32_t file_size, uint32_t *crc_out) {
    uint8_t chunk[8192];
    uint32_t left = file_size;
    uint32_t crc = 0xFFFFFFFFu;
    if (sceIoLseek(fd, 0, SEEK_SET) < 0) return 0;
    while (left != 0) {
        unsigned int want = left > sizeof(chunk) ? (unsigned int)sizeof(chunk) : (unsigned int)left;
        if (!read_exact(fd, chunk, want)) return 0;
        crc = crc32_update(crc, chunk, want);
        left -= want;
    }
    *crc_out = crc ^ 0xFFFFFFFFu;
    return 1;
}

/* The LBX/ PT1 word stream. Output capacity is explicit to reject malformed inputs. */
static int unpack_words(const uint8_t *src, unsigned int src_size,
                        uint8_t *dst, unsigned int capacity, unsigned int *dst_size) {
    unsigned int in_pos = 0, out_pos = 0;
    while (in_pos + 2u <= src_size) {
        uint16_t cmd = rd16(src + in_pos);
        unsigned int count = (unsigned int)(cmd & 0x7FFFu) * 2u;
        in_pos += 2u;
        if (count == 0) {
            if (in_pos != src_size) return 0;
            *dst_size = out_pos;
            return 1;
        }
        if (count > capacity - out_pos) return 0;
        if (cmd & 0x8000u) {
            uint16_t distance;
            unsigned int j;
            if (in_pos + 2u > src_size) return 0;
            distance = rd16(src + in_pos);
            in_pos += 2u;
            if (distance == 0 || distance > out_pos) return 0;
            for (j = 0; j < count; ++j) dst[out_pos + j] = dst[out_pos + j - distance];
            out_pos += count;
        } else {
            if (in_pos + count > src_size) return 0;
            memcpy(dst + out_pos, src + in_pos, count);
            in_pos += count;
            out_pos += count;
        }
    }
    return 0;
}

static int script_unwrap(const uint8_t *src, unsigned int src_size,
                         uint8_t **decoded_out, unsigned int *decoded_size_out) {
    static const uint8_t key[6] = {0x13, 0xA2, 0xB4, 0x6C, 0x79, 0x4C};
    uint8_t *stream = NULL, *decoded = NULL;
    unsigned int i, in_pos = 2, out_pos = 0, capacity;
    if (src_size < 4 || rd16(src) != 0x0401u) return 0;
    {
        uint64_t wanted = (uint64_t)src_size * 64u;
        if (wanted < 65536u) wanted = 65536u;
        if (wanted > SCRIPT_OUTPUT_LIMIT) wanted = SCRIPT_OUTPUT_LIMIT;
        capacity = (unsigned int)wanted;
    }
    stream = (uint8_t *)malloc(src_size);
    decoded = (uint8_t *)malloc(capacity);
    if (stream == NULL || decoded == NULL) goto fail;
    memcpy(stream, src, src_size);
    for (i = 2; i < src_size; ++i) stream[i] = (uint8_t)(stream[i] - key[(i - 2u) % 6u]);

    for (;;) {
        uint16_t cmd;
        unsigned int count;
        if (in_pos + 2u > src_size) goto fail;
        cmd = rd16(stream + in_pos);
        in_pos += 2u;
        if (cmd == 0) break;
        count = (unsigned int)(cmd & 0x7FFFu) * 2u;
        if (count == 0 || count > capacity - out_pos) goto fail;
        if (cmd & 0x8000u) {
            uint16_t distance;
            unsigned int j;
            if (in_pos + 2u > src_size) goto fail;
            distance = rd16(stream + in_pos);
            in_pos += 2u;
            if (distance == 0 || distance > out_pos) goto fail;
            for (j = 0; j < count; ++j) decoded[out_pos + j] = decoded[out_pos + j - distance];
            out_pos += count;
        } else {
            if (in_pos + count > src_size) goto fail;
            memcpy(decoded + out_pos, stream + in_pos, count);
            in_pos += count;
            out_pos += count;
        }
    }
    free(stream);
    *decoded_out = decoded;
    *decoded_size_out = out_pos;
    return 1;
fail:
    free(stream);
    free(decoded);
    return 0;
}

static unsigned int pt1_record_capacity(uint16_t kind, uint16_t width_bytes,
                                       uint16_t height, unsigned int compressed_size) {
    uint64_t plane = (uint64_t)width_bytes * height;
    uint64_t cap;
    if ((kind == 2 || kind == 3) && plane != 0) {
        cap = plane * 4u;
        if (kind == 3 && cap < plane + 1u) cap = plane + 1u;
    } else {
        cap = (uint64_t)compressed_size * 64u;
        if (cap < 65536u) cap = 65536u;
    }
    if (cap > PT1_PAYLOAD_LIMIT) cap = PT1_PAYLOAD_LIMIT;
    return (unsigned int)cap;
}

static int write_p2im(SceUID out_fd, const uint8_t *src, unsigned int src_size,
                      uint32_t source_crc) {
    uint8_t header[20];
    unsigned int offset = 0, record_count = 0;
    if (src_size > ASSET_FILE_LIMIT) return 0;
    memset(header, 0, sizeof(header));
    memcpy(header, "P2IM", 4);
    wr16(header + 4, 1);
    wr32(header + 8, src_size);
    wr32(header + 12, source_crc);
    if (!write_exact(out_fd, header, sizeof(header))) return 0;

    while (offset < src_size) {
        uint16_t kind, x_byte, y, width_bytes, height, compressed_size;
        unsigned int cap, decoded_size = 0;
        uint8_t rec_header[20];
        uint8_t *decoded = NULL;
        uint32_t payload_size;
        uint16_t flags = 0;
        if (src_size - offset < 12u || record_count >= PT1_RECORD_LIMIT) return 0;
        kind = rd16(src + offset + 0);
        x_byte = rd16(src + offset + 2);
        y = rd16(src + offset + 4);
        width_bytes = rd16(src + offset + 6);
        height = rd16(src + offset + 8);
        compressed_size = rd16(src + offset + 10);
        if ((uint64_t)offset + 12u + compressed_size > src_size || compressed_size == 0) return 0;
        cap = pt1_record_capacity(kind, width_bytes, height, compressed_size);
        decoded = (uint8_t *)malloc(cap);
        if (decoded == NULL) return 0;
        if (unpack_words(src + offset + 12u, compressed_size, decoded, cap, &decoded_size)) {
            flags = 1; /* payload decompressed; type-2/type-3 remain original bitplanes */
            payload_size = decoded_size;
        } else {
            /* Keep an unrecognised palette/control record losslessly rather than discard it. */
            if (kind == 2 || kind == 3) { free(decoded); return 0; }
            free(decoded);
            decoded = NULL;
            payload_size = compressed_size;
            flags = 2; /* original compressed bytes retained */
        }

        wr16(rec_header + 0, kind);
        wr16(rec_header + 2, flags);
        wr16(rec_header + 4, x_byte);
        wr16(rec_header + 6, y);
        wr16(rec_header + 8, width_bytes);
        wr16(rec_header + 10, height);
        wr32(rec_header + 12, payload_size);
        wr32(rec_header + 16, offset);
        if (!write_exact(out_fd, rec_header, sizeof(rec_header))) { free(decoded); return 0; }
        if (flags == 1) {
            if (!write_exact(out_fd, decoded, payload_size)) { free(decoded); return 0; }
        } else if (!write_exact(out_fd, src + offset + 12u, payload_size)) {
            return 0;
        }
        free(decoded);
        offset += 12u + compressed_size;
        ++record_count;
    }
    {
        SceOff end_pos = sceIoLseek(out_fd, 0, SEEK_END);
        if (end_pos < 0 || sceIoLseek(out_fd, 6, SEEK_SET) < 0) return 0;
        {
            uint8_t patch[2];
            wr16(patch, (uint16_t)record_count);
            if (!write_exact(out_fd, patch, sizeof(patch))) return 0;
        }
        if (sceIoLseek(out_fd, 16, SEEK_SET) < 0) return 0;
        {
            uint8_t patch[4];
            wr32(patch, (uint32_t)end_pos);
            if (!write_exact(out_fd, patch, sizeof(patch))) return 0;
        }
        if (sceIoLseek(out_fd, end_pos, SEEK_SET) < 0) return 0;
    }
    return 1;
}

static int write_p2tx(SceUID out_fd, const uint8_t *src, unsigned int src_size,
                      uint32_t source_crc) {
    uint8_t header[20];
    uint8_t *decoded = NULL;
    const uint8_t *payload = src;
    unsigned int decoded_size = src_size;
    uint16_t flags = 1; /* Plain text fallback; payload remains byte-identical. */
    if (src_size >= 2 && rd16(src) == 0x0401u) {
        if (!script_unwrap(src, src_size, &decoded, &decoded_size)) return 0;
        payload = decoded;
        flags = 0; /* Original wrapper removed and command stream decoded. */
    }
    memset(header, 0, sizeof(header));
    memcpy(header, "P2TX", 4);
    wr16(header + 4, 1);
    wr16(header + 6, flags);
    wr32(header + 8, src_size);
    wr32(header + 12, decoded_size);
    wr32(header + 16, source_crc);
    if (!write_exact(out_fd, header, sizeof(header)) ||
        !write_exact(out_fd, payload, decoded_size)) {
        free(decoded);
        return 0;
    }
    free(decoded);
    return 1;
}

static int write_p2as(SceUID out_fd, const char *member_name,
                      const uint8_t *src, unsigned int src_size, uint32_t source_crc) {
    uint8_t header[24];
    char ext[8];
    memset(header, 0, sizeof(header));
    extension_tag(member_name, ext);
    memcpy(header, "P2AS", 4);
    wr16(header + 4, 1);
    wr16(header + 6, 0); /* opaque payload; extension describes source type */
    wr32(header + 8, src_size);
    wr32(header + 12, source_crc);
    memcpy(header + 16, ext, sizeof(ext));
    return write_exact(out_fd, header, sizeof(header)) && write_exact(out_fd, src, src_size);
}

static int ensure_output_dirs(const char *archive_stem) {
    char path[PATH_CAP];
    int n;
    sceIoMkdir(CACHE_DIR, 0777);
    n = snprintf(path, sizeof(path), "%s/%s", CACHE_DIR, archive_stem);
    if (n < 0 || (size_t)n >= sizeof(path)) return 0;
    sceIoMkdir(path, 0777);
    return 1;
}

static int output_exists(const char *path) {
    SceIoStat st;
    SceUID fd;
    uint8_t header[24];
    unsigned int header_size;
    uint64_t expected_size;
    int valid = 0;
    memset(&st, 0, sizeof(st));
    if (sceIoGetstat(path, &st) < 0 || st.st_size < 20) return 0;
    fd = sceIoOpen(path, PSP_O_RDONLY, 0);
    if (fd < 0) return 0;
    if (read_exact(fd, header, 20)) {
        if (memcmp(header, "P2IM", 4) == 0 && rd16(header + 4) == 1) {
            expected_size = rd32(header + 16);
            valid = expected_size == (uint64_t)st.st_size;
        } else if (memcmp(header, "P2TX", 4) == 0 && rd16(header + 4) == 1) {
            expected_size = 20u + (uint64_t)rd32(header + 12);
            valid = expected_size == (uint64_t)st.st_size;
        } else if (memcmp(header, "P2AS", 4) == 0 && rd16(header + 4) == 1) {
            header_size = 24u;
            if (sceIoLseek(fd, 0, SEEK_SET) >= 0 && read_exact(fd, header, header_size)) {
                expected_size = 24u + (uint64_t)rd32(header + 8);
                valid = expected_size == (uint64_t)st.st_size;
            }
        }
    }
    sceIoClose(fd);
    return valid;
}

static int expected_leaf_name(const char *member, char *leaf, size_t cap) {
    const char *suffix;
    int n;
    if (suffix_equal(member, ".PT1")) suffix = ".p2im";
    else if (suffix_equal(member, ".TXT")) suffix = ".p2tx";
    else suffix = ".p2as";
    n = snprintf(leaf, cap, "%s%s", member, suffix);
    return n >= 0 && (size_t)n < cap;
}

static int cleanup_stale_outputs(const char *archive_stem,
                                 const LbxEntry *entries, uint16_t count) {
    char dir_path[PATH_CAP], path[PATH_CAP], wanted[32];
    SceUID dir;
    SceIoDirent item;
    int n;
    n = snprintf(dir_path, sizeof(dir_path), "%s/%s", CACHE_DIR, archive_stem);
    if (n < 0 || (size_t)n >= sizeof(dir_path)) return 0;
    dir = sceIoDopen(dir_path);
    if (dir < 0) return 1; /* New cache directory. */
    for (;;) {
        int r;
        unsigned int i;
        int keep = 0;
        memset(&item, 0, sizeof(item));
        r = sceIoDread(dir, &item);
        if (r <= 0) break;
        if (item.d_name[0] == '.' &&
            (item.d_name[1] == '\0' || (item.d_name[1] == '.' && item.d_name[2] == '\0')))
            continue;
        if (strcmp(item.d_name, ".ready") == 0) continue;
        for (i = 0; i < count; ++i) {
            if (expected_leaf_name(entries[i].name, wanted, sizeof(wanted)) &&
                strcmp(item.d_name, wanted) == 0) {
                keep = 1;
                break;
            }
        }
        if (!keep) {
            n = snprintf(path, sizeof(path), "%s/%s", dir_path, item.d_name);
            if (n >= 0 && (size_t)n < sizeof(path)) sceIoRemove(path);
        }
    }
    sceIoDclose(dir);
    return 1;
}

static int archive_cache_current(const char *archive_stem, SceUID fd,
                                 const LbxEntry *entries, uint16_t count,
                                 uint32_t file_size, uint32_t source_crc) {
    char marker_path[PATH_CAP], output_path[PATH_CAP];
    uint8_t marker[20];
    SceUID marker_fd;
    unsigned int i;
    if (snprintf(marker_path, sizeof(marker_path), "%s/%s/.ready", CACHE_DIR, archive_stem) < 0)
        return 0;
    marker_fd = sceIoOpen(marker_path, PSP_O_RDONLY, 0);
    if (marker_fd < 0) return 0;
    if (!read_exact(marker_fd, marker, sizeof(marker))) { sceIoClose(marker_fd); return 0; }
    sceIoClose(marker_fd);
    if (memcmp(marker, "P2RD", 4) != 0 || rd16(marker + 4) != CACHE_VERSION ||
        rd16(marker + 6) != count || rd32(marker + 8) != file_size ||
        rd32(marker + 12) != source_crc) return 0;
    (void)fd;
    for (i = 0; i < count; ++i) {
        if (!output_path_for(archive_stem, entries[i].name, output_path, sizeof(output_path)) ||
            !output_exists(output_path)) return 0;
    }
    return 1;
}

static int write_member(SceUID archive_fd, const char *archive_stem,
                        const LbxEntry *entry) {
    uint8_t *source = NULL;
    uint32_t source_crc;
    char output_path[PATH_CAP], temp_path[PATH_CAP];
    SceUID out_fd = -1;
    int ok = 0;
    temp_path[0] = '\0';
    if (entry->size > ASSET_FILE_LIMIT) return 0;
    source = (uint8_t *)malloc(entry->size != 0 ? entry->size : 1u);
    if (source == NULL || !read_at(archive_fd, entry->offset, source, entry->size)) goto done;
    source_crc = crc32_bytes(source, entry->size);
    if (!output_path_for(archive_stem, entry->name, output_path, sizeof(output_path))) goto done;
    if (snprintf(temp_path, sizeof(temp_path), "%s.tmp", output_path) < 0 ||
        strlen(temp_path) >= sizeof(temp_path)) goto done;
    sceIoRemove(temp_path);
    out_fd = sceIoOpen(temp_path, PSP_O_WRONLY | PSP_O_CREAT | PSP_O_TRUNC, 0777);
    if (out_fd < 0) goto done;
    if (suffix_equal(entry->name, ".PT1")) ok = write_p2im(out_fd, source, entry->size, source_crc);
    else if (suffix_equal(entry->name, ".TXT"))
        ok = write_p2tx(out_fd, source, entry->size, source_crc);
    else ok = write_p2as(out_fd, entry->name, source, entry->size, source_crc);
    sceIoClose(out_fd);
    out_fd = -1;
    if (!ok) goto done;
    sceIoRemove(output_path);
    if (sceIoRename(temp_path, output_path) < 0) { sceIoRemove(temp_path); ok = 0; }

done:
    if (out_fd >= 0) sceIoClose(out_fd);
    if (!ok && temp_path[0] != '\0') sceIoRemove(temp_path);
    free(source);
    return ok;
}

static int process_archive(const char *filename, PM2AssetProgressFn progress) {
    char archive_path[PATH_CAP], archive_stem[16], marker_path[PATH_CAP];
    const char *dot;
    SceUID fd = -1;
    SceOff file_size_off;
    uint32_t file_size, source_crc, toc_offset;
    LbxEntry *entries = NULL;
    uint16_t count = 0, i;
    int ok = 0;

    if (!valid_asset_name(filename) || !suffix_equal(filename, ".LBX")) return 0;
    dot = strrchr(filename, '.');
    if (dot == NULL || (size_t)(dot - filename) >= sizeof(archive_stem)) return 0;
    {
        size_t stem_len = (size_t)(dot - filename), k;
        memcpy(archive_stem, filename, stem_len);
        archive_stem[stem_len] = '\0';
        for (k = 0; k < stem_len; ++k)
            archive_stem[k] = (char)toupper((unsigned char)archive_stem[k]);
    }
    if (!make_path(archive_path, sizeof(archive_path), "%s/%s%s", DATA_DIR, filename, "")) return 0;
    fd = sceIoOpen(archive_path, PSP_O_RDONLY, 0);
    if (fd < 0) return 0;
    file_size_off = sceIoLseek(fd, 0, SEEK_END);
    if (file_size_off < (SceOff)LBX_FOOTER_SIZE || (uint64_t)file_size_off > 0xFFFFFFFFu) goto done;
    file_size = (uint32_t)file_size_off;
    if (!read_archive_entries(fd, file_size_off, &entries, &count, &toc_offset)) goto done;
    if (!archive_crc(fd, file_size, &source_crc)) goto done;
    (void)toc_offset;
    if (!ensure_output_dirs(archive_stem)) goto done;
    if (archive_cache_current(archive_stem, fd, entries, count, file_size, source_crc)) {
        ok = 1;
        goto done;
    }
    if (snprintf(marker_path, sizeof(marker_path), "%s/%s/.ready", CACHE_DIR, archive_stem) < 0 ||
        strlen(marker_path) >= sizeof(marker_path)) goto done;
    sceIoRemove(marker_path);
    if (!cleanup_stale_outputs(archive_stem, entries, count)) goto done;
    for (i = 0; i < count; ++i) {
        if (progress != NULL) progress(archive_stem, entries[i].name);
        if (!write_member(fd, archive_stem, &entries[i])) goto done;
    }
    {
        uint8_t marker[20];
        SceUID out;
        memset(marker, 0, sizeof(marker));
        memcpy(marker, "P2RD", 4);
        wr16(marker + 4, CACHE_VERSION);
        wr16(marker + 6, count);
        wr32(marker + 8, file_size);
        wr32(marker + 12, source_crc);
        wr32(marker + 16, crc32_bytes((const uint8_t *)archive_stem, (unsigned int)strlen(archive_stem)));
        out = sceIoOpen(marker_path, PSP_O_WRONLY | PSP_O_CREAT | PSP_O_TRUNC, 0777);
        if (out < 0) goto done;
        ok = write_exact(out, marker, sizeof(marker));
        sceIoClose(out);
    }
done:
    if (fd >= 0) sceIoClose(fd);
    free(entries);
    return ok;
}

int pm2_assets_prepare(PM2AssetProgressFn progress) {
    SceUID dir;
    SceIoDirent entry;
    int seen = 0;
    sceIoMkdir(CACHE_DIR, 0777);
    dir = sceIoDopen(DATA_DIR);
    if (dir < 0) return 0;
    for (;;) {
        int read_result;
        memset(&entry, 0, sizeof(entry));
        read_result = sceIoDread(dir, &entry);
        if (read_result <= 0) break;
        if (entry.d_name[0] == '.' || !suffix_equal(entry.d_name, ".LBX")) continue;
        if (!process_archive(entry.d_name, progress)) {
            sceIoDclose(dir);
            return 0;
        }
        ++seen;
    }
    sceIoDclose(dir);
    return seen > 0;
}
