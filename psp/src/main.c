/*
 * Princess Maker 2 PSP-native port prototype.
 *
 * The application loads its title artwork from data/OP.LBX and caches the
 * PSP-ready RGB565 texture in data_psp/. The current native gameplay slice
 * initializes the opening state and runs the source-referenced housework job
 * for one ten-day schedule period; it does not execute the legacy executable.
 */
#include <pspkernel.h>
#include <pspdisplay.h>
#include <pspctrl.h>
#include <pspgu.h>
#include <pspgum.h>
#include <pspiofilemgr.h>
#include <psputils.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "game.h"

PSP_MODULE_INFO("PM2 Native Port", 0, 1, 0);
PSP_MAIN_THREAD_ATTR(THREAD_ATTR_USER | THREAD_ATTR_VFPU);
PSP_HEAP_SIZE_KB(-1);
PSP_HEAP_THRESHOLD_SIZE_KB(1024);

#define SCREEN_W 480
#define SCREEN_H 272
#define TEX_W 512
#define TEX_H 512
#define TEX_PIXELS (TEX_W * TEX_H)
#define TEX_BYTES (TEX_PIXELS * sizeof(uint16_t))
#define APP_PATH_MAX 256

/* Paths are relative to the EBOOT directory after enter_app_directory(). */
#define SOURCE_LBX_PATH "data/OP.LBX"
#define CACHE_DIR "data_psp"
#define CACHE_PATH "data_psp/title_screen.rgb565"
#define CACHE_META_PATH "data_psp/title_screen.meta"
#define CACHE_TEMP_PATH "data_psp/title_screen.tmp"
#define CACHE_META_TEMP_PATH "data_psp/title_screen.meta.tmp"
#define CACHE_VERSION 1u

/* English title artwork: OP.LBX members TITLE3L.PT1 + TITLE3R.PT1. */
#define TITLE_W 640
#define TITLE_H 400
#define TITLE_HALF_W_BYTES 40
#define TITLE_PLANE_BYTES (TITLE_HALF_W_BYTES * TITLE_H)
#define TITLE_DECODED_BYTES (TITLE_PLANE_BYTES * 4)
#define LBX_ENTRY_SIZE 20u
#define LBX_FOOTER_SIZE 6u
#define LBX_MAX_ENTRIES 4096u

static unsigned int __attribute__((aligned(64))) guList[16384];
static uint16_t __attribute__((aligned(64))) baseTexture[TEX_PIXELS];
static uint16_t __attribute__((aligned(64))) frameTexture[TEX_PIXELS];
static uint16_t titleCanvas[TITLE_W * TITLE_H];

/*
 * Keep this structure tightly packed. sceGuDrawArray derives its vertex
 * stride from the GU_TEXTURE_32BITF, GU_COLOR_8888 and GU_VERTEX_32BITF flags:
 * 8 + 4 + 12 = 24 bytes. Aligning the STRUCT TYPE to 16 bytes silently pads
 * sizeof(struct Vertex) to 32, so the GE reads the second sprite vertex from
 * the wrong address and the entire title sprite can disappear. Align only the
 * array base below, not each vertex.
 */
struct Vertex {
    float u, v;
    unsigned int color;
    float x, y, z;
};
typedef char Vertex_must_match_GU_stride[(sizeof(struct Vertex) == 24) ? 1 : -1];

static const struct Vertex quad[2] __attribute__((aligned(64))) = {
    { 0.0f, 0.0f, 0xffffffff, 0.0f, 0.0f, 0.0f },
    { (float)SCREEN_W, (float)SCREEN_H, 0xffffffff,
      (float)SCREEN_W, (float)SCREEN_H, 0.0f }
};

/* 5x7 uppercase bitmap font. Each row uses the low five bits, MSB first. */
static const unsigned char font_rows[40][7] = {
    {14,17,17,31,17,17,17}, {30,17,17,30,17,17,30}, {14,17,16,16,16,17,14},
    {30,17,17,17,17,17,30}, {31,16,16,30,16,16,31}, {31,16,16,30,16,16,16},
    {14,17,16,23,17,17,15}, {17,17,17,31,17,17,17}, {14,4,4,4,4,4,14},
    {7,2,2,2,18,18,12}, {17,18,20,24,20,18,17}, {16,16,16,16,16,16,31},
    {17,27,21,21,17,17,17}, {17,25,21,19,17,17,17}, {14,17,17,17,17,17,14},
    {30,17,17,30,16,16,16}, {14,17,17,17,21,18,13}, {30,17,17,30,20,18,17},
    {15,16,16,14,1,1,30}, {31,4,4,4,4,4,4}, {17,17,17,17,17,17,14},
    {17,17,17,17,17,10,4}, {17,17,17,21,21,21,10}, {17,17,10,4,10,17,17},
    {17,17,10,4,4,4,4}, {31,1,2,4,8,16,31},
    {0,4,4,0,4,4,0}, {1,1,2,4,8,16,16}, {0,0,0,31,0,0,0}, {0,0,0,0,0,0,0},
    {14,17,19,21,25,17,14}, {4,12,4,4,4,4,14}, {14,17,1,2,4,8,31},
    {30,1,1,14,1,1,30}, {2,6,10,18,31,2,2}, {31,16,16,30,1,1,30},
    {14,16,16,30,17,17,14}, {31,1,2,4,8,8,8}, {14,17,17,14,17,17,14},
    {14,17,17,15,1,1,14}
};

static int exit_callback(int arg1, int arg2, void *common) {
    (void)arg1; (void)arg2; (void)common;
    sceKernelExitGame();
    return 0;
}

static int callback_thread(SceSize args, void *argp) {
    (void)args; (void)argp;
    int cbid = sceKernelCreateCallback("PM2 Exit Callback", exit_callback, NULL);
    if (cbid >= 0) sceKernelRegisterExitCallback(cbid);
    sceKernelSleepThreadCB();
    return 0;
}

static void setup_callbacks(void) {
    SceUID thid = sceKernelCreateThread("PM2 Callback Thread", callback_thread,
                                        0x11, 0x1000, 0, NULL);
    if (thid >= 0) sceKernelStartThread(thid, 0, NULL);
}

static uint16_t rgb565(unsigned int r, unsigned int g, unsigned int b) {
    return (uint16_t)(((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3));
}

static void put_pixel(int x, int y, uint16_t color) {
    if (x < 0 || x >= SCREEN_W || y < 0 || y >= SCREEN_H) return;
    frameTexture[y * TEX_W + x] = color;
}

static int glyph_index(char c) {
    if (c >= 'A' && c <= 'Z') return c - 'A';
    if (c == ':') return 26;
    if (c == '/') return 27;
    if (c == '-') return 28;
    if (c >= '0' && c <= '9') return 30 + c - '0';
    return 29;
}

static void draw_text(int x, int y, const char *text, uint16_t color) {
    size_t n = strlen(text);
    size_t i;
    for (i = 0; i < n; ++i) {
        int gi = glyph_index(text[i]);
        int row, col;
        for (row = 0; row < 7; ++row) {
            unsigned char bits = font_rows[gi][row];
            for (col = 0; col < 5; ++col) {
                if (bits & (1u << (4 - col))) put_pixel(x + (int)i * 6 + col, y + row, color);
            }
        }
    }
}

static void draw_centered(int y, const char *text, uint16_t color) {
    int width = (int)strlen(text) * 6 - 1;
    draw_text((SCREEN_W - width) / 2, y, text, color);
}

static void draw_rect_outline(int x, int y, int w, int h, uint16_t color) {
    int i;
    for (i = 0; i < w; ++i) {
        put_pixel(x + i, y, color);
        put_pixel(x + i, y + h - 1, color);
    }
    for (i = 0; i < h; ++i) {
        put_pixel(x, y + i, color);
        put_pixel(x + w - 1, y + i, color);
    }
}

/*
 * XMB normally starts an EBOOT with argv[0] set to the launched EBOOT path.
 * Change the working directory to its parent, then keep all runtime file paths
 * relative to that directory. This works even if the user renames the game
 * folder or installs the EBOOT on a different device/path.
 */
static int enter_app_directory(const char *executable_path) {
    char app_path[APP_PATH_MAX];
    size_t length;
    char *slash;

    if (executable_path == NULL || executable_path[0] == '\0') {
        /* Some loaders omit argv[0]; in that case retain their app CWD. */
        return 1;
    }
    length = strlen(executable_path);
    if (length >= sizeof(app_path)) return 0;
    memcpy(app_path, executable_path, length + 1);

    slash = strrchr(app_path, '/');
    if (slash == NULL) slash = strrchr(app_path, '\\');
    if (slash == NULL) {
        /* Relative argv[0] implies the loader's CWD is already the app dir. */
        return 1;
    }
    /* Keep the separating slash, including for a device root such as ms0:/. */
    slash[1] = '\0';
    return sceIoChdir(app_path) >= 0;
}

typedef struct LbxMemberRange {
    uint32_t offset;
    uint32_t size;
    int found;
} LbxMemberRange;

static const char *asset_error_title = "DATA OP LBX MISSING";
static const char *asset_error_detail = "NEED TITLE LEFT RIGHT";

static uint16_t read_u16le(const uint8_t *p) {
    return (uint16_t)((uint16_t)p[0] | ((uint16_t)p[1] << 8));
}

static uint32_t read_u32le(const uint8_t *p) {
    return (uint32_t)p[0] | ((uint32_t)p[1] << 8) |
           ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}

static void write_u32le(uint8_t *p, uint32_t value) {
    p[0] = (uint8_t)value;
    p[1] = (uint8_t)(value >> 8);
    p[2] = (uint8_t)(value >> 16);
    p[3] = (uint8_t)(value >> 24);
}

static int io_read_exact(SceUID fd, void *buffer, unsigned int size) {
    unsigned int done = 0;
    while (done < size) {
        int got = sceIoRead(fd, (uint8_t *)buffer + done, (SceSize)(size - done));
        if (got <= 0) return 0;
        done += (unsigned int)got;
    }
    return 1;
}

static int io_read_at(SceUID fd, uint32_t offset, void *buffer, unsigned int size) {
    if (sceIoLseek(fd, (SceOff)offset, SEEK_SET) < 0) return 0;
    return io_read_exact(fd, buffer, size);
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

static int lbx_name_equals(const uint8_t *raw_name, const char *wanted) {
    unsigned int i;
    size_t wanted_len = strlen(wanted);
    if (wanted_len > 12) return 0;
    for (i = 0; i < (unsigned int)wanted_len; ++i) {
        unsigned char a = raw_name[i];
        unsigned char b = (unsigned char)wanted[i];
        if (a >= 'a' && a <= 'z') a = (unsigned char)(a - 'a' + 'A');
        if (b >= 'a' && b <= 'z') b = (unsigned char)(b - 'a' + 'A');
        if (a != b) return 0;
    }
    for (i = (unsigned int)wanted_len; i < 12; ++i)
        if (raw_name[i] != 0 && raw_name[i] != ' ') return 0;
    return 1;
}

/*
 * Read the two title members from the supplied English OP.LBX archive.
 * The archive layout is the PM2 FLIB layout documented by LBXUnpack.c:
 * the final six bytes are member count + TOC offset, followed by 20-byte
 * entries (12-byte name, uint32 offset, uint32 size).
 */
static int load_title_members(uint8_t **left_data, unsigned int *left_size,
                              uint8_t **right_data, unsigned int *right_size,
                              uint32_t *source_crc) {
    SceUID fd = -1;
    SceOff file_size;
    uint8_t footer[LBX_FOOTER_SIZE];
    uint8_t *toc = NULL;
    uint16_t count;
    uint32_t toc_offset;
    uint32_t expected_toc;
    unsigned int toc_size;
    unsigned int i;
    LbxMemberRange left = {0, 0, 0};
    LbxMemberRange right = {0, 0, 0};
    int ok = 0;

    *left_data = NULL;
    *right_data = NULL;
    *left_size = 0;
    *right_size = 0;

    fd = sceIoOpen(SOURCE_LBX_PATH, PSP_O_RDONLY, 0);
    if (fd < 0) return 0;
    file_size = sceIoLseek(fd, 0, SEEK_END);
    if (file_size < (SceOff)LBX_FOOTER_SIZE) goto done;
    if (sceIoLseek(fd, file_size - (SceOff)LBX_FOOTER_SIZE, SEEK_SET) < 0 ||
        !io_read_exact(fd, footer, sizeof(footer))) goto done;

    count = read_u16le(footer);
    toc_offset = read_u32le(footer + 2);
    if (count == 0 || count > LBX_MAX_ENTRIES) goto done;
    toc_size = (unsigned int)count * LBX_ENTRY_SIZE;
    if (file_size < (SceOff)(LBX_FOOTER_SIZE + toc_size)) goto done;
    expected_toc = (uint32_t)(file_size - (SceOff)LBX_FOOTER_SIZE - (SceOff)toc_size);
    /* Reject an inconsistent footer or TOC before allocating/reading it. */
    if (toc_offset != expected_toc) goto done;

    toc = (uint8_t *)malloc(toc_size);
    if (toc == NULL) goto done;
    if (!io_read_at(fd, toc_offset, toc, toc_size)) goto done;

    for (i = 0; i < (unsigned int)count; ++i) {
        const uint8_t *entry = toc + i * LBX_ENTRY_SIZE;
        uint32_t offset = read_u32le(entry + 12);
        uint32_t size = read_u32le(entry + 16);
        uint32_t end = offset + size;
        if (end < offset || end > toc_offset) goto done;
        if (lbx_name_equals(entry, "TITLE3L.PT1")) {
            left.offset = offset;
            left.size = size;
            left.found = 1;
        } else if (lbx_name_equals(entry, "TITLE3R.PT1")) {
            right.offset = offset;
            right.size = size;
            right.found = 1;
        }
    }
    if (!left.found || !right.found || left.size == 0 || right.size == 0) goto done;
    /* These two title resources are small; reject implausible sizes before malloc. */
    if (left.size > 1024u * 1024u || right.size > 1024u * 1024u) goto done;

    *left_data = (uint8_t *)malloc(left.size);
    *right_data = (uint8_t *)malloc(right.size);
    if (*left_data == NULL || *right_data == NULL) goto done;
    if (!io_read_at(fd, left.offset, *left_data, left.size) ||
        !io_read_at(fd, right.offset, *right_data, right.size)) goto done;
    {
        uint32_t crc = crc32_update(0xFFFFFFFFu, *left_data, left.size);
        crc = crc32_update(crc, *right_data, right.size);
        *source_crc = crc ^ 0xFFFFFFFFu;
    }
    *left_size = left.size;
    *right_size = right.size;
    ok = 1;

done:
    if (toc != NULL) free(toc);
    if (fd >= 0) sceIoClose(fd);
    if (!ok) {
        if (*left_data != NULL) free(*left_data);
        if (*right_data != NULL) free(*right_data);
        *left_data = NULL;
        *right_data = NULL;
        *left_size = 0;
        *right_size = 0;
    }
    return ok;
}

/* Decode PM2's little-endian word/byte-run stream with bounded backreferences. */
static int pt1_unpack(const uint8_t *src, unsigned int src_size,
                      uint8_t *dst, unsigned int dst_capacity,
                      unsigned int *decoded_size) {
    unsigned int in_pos = 0;
    unsigned int out_pos = 0;
    while (in_pos + 2 <= src_size) {
        uint16_t command = read_u16le(src + in_pos);
        unsigned int count = (unsigned int)(command & 0x7FFFu) * 2u;
        in_pos += 2;
        if (count == 0) {
            if (in_pos != src_size) return 0;
            *decoded_size = out_pos;
            return 1;
        }
        if (count > dst_capacity - out_pos) return 0;
        if (command & 0x8000u) {
            uint16_t distance;
            unsigned int j;
            if (in_pos + 2 > src_size) return 0;
            distance = read_u16le(src + in_pos);
            in_pos += 2;
            if (distance == 0 || distance > out_pos) return 0;
            for (j = 0; j < count; ++j)
                dst[out_pos + j] = dst[out_pos + j - distance];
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

/* The first PT1 record in each title member is a 320x400 type-2 image. */
static int decode_title_half(const uint8_t *data, unsigned int size,
                             uint16_t expected_x_byte) {
    uint16_t kind, x_byte, y, width_bytes, height, compressed_size;
    uint8_t *planes;
    unsigned int decoded_size = 0;
    unsigned int plane_bytes;
    unsigned int x, row, bit;
    static const uint16_t palette565[16] = {
        0x0000, 0xDF7F, 0xBE7F, 0x84DD, 0x5295, 0x2130, 0x000A, 0x632C,
        0xCE59, 0xD9A0, 0x001F, 0xACDF, 0x0640, 0xEE68, 0x077F, 0xFFFF
    };

    if (size < 12u) return 0;
    kind = read_u16le(data + 0);
    x_byte = read_u16le(data + 2);
    y = read_u16le(data + 4);
    width_bytes = read_u16le(data + 6);
    height = read_u16le(data + 8);
    compressed_size = read_u16le(data + 10);
    if (kind != 2 || x_byte != expected_x_byte || y != 0 ||
        width_bytes != TITLE_HALF_W_BYTES || height != TITLE_H ||
        (unsigned int)compressed_size + 12u != size) return 0;

    plane_bytes = (unsigned int)width_bytes * height;
    planes = (uint8_t *)malloc(TITLE_DECODED_BYTES);
    if (planes == NULL) return 0;
    if (!pt1_unpack(data + 12, compressed_size, planes, TITLE_DECODED_BYTES, &decoded_size) ||
        decoded_size != TITLE_DECODED_BYTES) {
        free(planes);
        return 0;
    }

    for (row = 0; row < height; ++row) {
        for (x = 0; x < width_bytes; ++x) {
            uint8_t p0 = planes[x * height + row];
            uint8_t p1 = planes[plane_bytes + x * height + row];
            uint8_t p2 = planes[plane_bytes * 2u + x * height + row];
            uint8_t p3 = planes[plane_bytes * 3u + x * height + row];
            unsigned int pixel_x = (unsigned int)x_byte * 8u + x * 8u;
            for (bit = 0; bit < 8; ++bit) {
                unsigned int shift = 7u - bit;
                unsigned int index = ((p0 >> shift) & 1u) |
                                     (((p1 >> shift) & 1u) << 1) |
                                     (((p2 >> shift) & 1u) << 2) |
                                     (((p3 >> shift) & 1u) << 3);
                titleCanvas[row * TITLE_W + pixel_x + bit] = palette565[index];
            }
        }
    }
    free(planes);
    return 1;
}

static int read_exact_file(const char *path, void *buffer, unsigned int size) {
    SceUID fd = sceIoOpen(path, PSP_O_RDONLY, 0);
    int valid = 0;
    unsigned char extra;
    if (fd < 0) return 0;
    if (io_read_exact(fd, buffer, size) && sceIoRead(fd, &extra, 1) == 0) valid = 1;
    sceIoClose(fd);
    return valid;
}

static int load_cached_texture(uint32_t source_crc) {
    uint8_t meta[16];
    uint32_t texture_crc;
    if (!read_exact_file(CACHE_META_PATH, meta, sizeof(meta))) return 0;
    if (memcmp(meta, "PM2C", 4) != 0 || read_u32le(meta + 4) != CACHE_VERSION ||
        read_u32le(meta + 8) != source_crc) return 0;
    if (!read_exact_file(CACHE_PATH, baseTexture, TEX_BYTES)) return 0;
    texture_crc = crc32_bytes((const uint8_t *)baseTexture, TEX_BYTES);
    return texture_crc == read_u32le(meta + 12);
}

static int write_file_exact(const char *path, const void *buffer, unsigned int size) {
    SceUID fd = sceIoOpen(path, PSP_O_WRONLY | PSP_O_CREAT | PSP_O_TRUNC, 0777);
    unsigned int written = 0;
    int ok = 0;
    if (fd < 0) return 0;
    while (written < size) {
        int got = sceIoWrite(fd, (const uint8_t *)buffer + written, (SceSize)(size - written));
        if (got <= 0) goto done;
        written += (unsigned int)got;
    }
    ok = 1;
done:
    sceIoClose(fd);
    return ok;
}

static void save_cached_texture(uint32_t source_crc) {
    uint8_t meta[16];
    uint32_t texture_crc = crc32_bytes((const uint8_t *)baseTexture, TEX_BYTES);
    sceIoMkdir(CACHE_DIR, 0777); /* Existing directory is fine; write checks below decide usability. */
    memcpy(meta, "PM2C", 4);
    write_u32le(meta + 4, CACHE_VERSION);
    write_u32le(meta + 8, source_crc);
    write_u32le(meta + 12, texture_crc);

    if (!write_file_exact(CACHE_TEMP_PATH, baseTexture, TEX_BYTES) ||
        !write_file_exact(CACHE_META_TEMP_PATH, meta, sizeof(meta))) {
        sceIoRemove(CACHE_TEMP_PATH);
        sceIoRemove(CACHE_META_TEMP_PATH);
        return;
    }
    /* Replace texture first, then metadata. A torn update will be rejected next launch. */
    sceIoRemove(CACHE_PATH);
    if (sceIoRename(CACHE_TEMP_PATH, CACHE_PATH) < 0) {
        sceIoRemove(CACHE_TEMP_PATH);
        sceIoRemove(CACHE_META_TEMP_PATH);
        return;
    }
    sceIoRemove(CACHE_META_PATH);
    if (sceIoRename(CACHE_META_TEMP_PATH, CACHE_META_PATH) < 0) {
        sceIoRemove(CACHE_META_TEMP_PATH);
        sceIoRemove(CACHE_PATH);
    }
}

static void make_title_texture(void) {
    unsigned int fit_w = (TITLE_W * SCREEN_H + TITLE_H / 2) / TITLE_H;
    unsigned int fit_h = SCREEN_H;
    unsigned int dest_x = (SCREEN_W - fit_w) / 2;
    unsigned int dest_y = (SCREEN_H - fit_h) / 2;
    unsigned int x, y;
    memset(baseTexture, 0, sizeof(baseTexture));
    for (y = 0; y < fit_h; ++y) {
        unsigned int src_y = ((2u * y + 1u) * TITLE_H) / (2u * fit_h);
        if (src_y >= TITLE_H) src_y = TITLE_H - 1;
        for (x = 0; x < fit_w; ++x) {
            unsigned int src_x = ((2u * x + 1u) * TITLE_W) / (2u * fit_w);
            if (src_x >= TITLE_W) src_x = TITLE_W - 1;
            baseTexture[(dest_y + y) * TEX_W + dest_x + x] =
                titleCanvas[src_y * TITLE_W + src_x];
        }
    }
}

static int load_or_build_title_texture(void) {
    uint8_t *left_data = NULL;
    uint8_t *right_data = NULL;
    unsigned int left_size = 0, right_size = 0;
    uint32_t source_crc = 0;
    int loaded = 0;

    asset_error_title = "DATA OP LBX MISSING";
    asset_error_detail = "NEED TITLE LEFT RIGHT";
    if (!load_title_members(&left_data, &left_size, &right_data, &right_size, &source_crc))
        return 0;

    if (load_cached_texture(source_crc)) {
        free(left_data);
        free(right_data);
        return 1;
    }

    asset_error_title = "TITLE IMAGE INVALID";
    asset_error_detail = "CHECK OP LBX DATA";
    memset(titleCanvas, 0, sizeof(titleCanvas));
    if (!decode_title_half(left_data, left_size, 0) ||
        !decode_title_half(right_data, right_size, TITLE_HALF_W_BYTES)) {
        free(left_data);
        free(right_data);
        return 0;
    }
    free(left_data);
    free(right_data);

    make_title_texture();
    save_cached_texture(source_crc);
    loaded = 1;
    asset_error_title = "TITLE CACHE READY";
    asset_error_detail = "DATA PSP IS REUSABLE";
    return loaded;
}

static void initialize_gu(void) {
    sceGuInit();
    sceGuStart(GU_DIRECT, guList);
    sceGuDrawBuffer(GU_PSM_5650, (void *)0, 512);
    sceGuDispBuffer(SCREEN_W, SCREEN_H, (void *)0x88000, 512);
    sceGuDepthBuffer((void *)0x110000, 512);
    sceGuOffset(2048 - (SCREEN_W / 2), 2048 - (SCREEN_H / 2));
    sceGuViewport(2048, 2048, SCREEN_W, SCREEN_H);
    sceGuDepthRange(65535, 0);
    sceGuScissor(0, 0, SCREEN_W, SCREEN_H);
    sceGuEnable(GU_SCISSOR_TEST);
    sceGuDisable(GU_DEPTH_TEST);
    sceGuDisable(GU_BLEND);
    sceGuDisable(GU_CULL_FACE);
    sceGuDisable(GU_LIGHTING);
    sceGuDisable(GU_FOG);
    sceGuFinish();
    sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
    sceDisplayWaitVblankStart();
    sceGuDisplay(GU_TRUE);
}

static void present_frame_texture(void) {
    sceKernelDcacheWritebackRange(frameTexture, sizeof(frameTexture));
    sceGuStart(GU_DIRECT, guList);
    sceGuTexMode(GU_PSM_5650, 0, 0, 0);
    sceGuTexImage(0, TEX_W, TEX_H, TEX_W, frameTexture);
    sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGB);
    sceGuTexFilter(GU_NEAREST, GU_NEAREST);
    sceGuEnable(GU_TEXTURE_2D);
    sceGuColor(0xffffffff);
    sceGuDrawArray(GU_SPRITES,
                   GU_TEXTURE_32BITF | GU_COLOR_8888 | GU_VERTEX_32BITF | GU_TRANSFORM_2D,
                   2, NULL, quad);
    sceGuFinish();
    sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
    sceDisplayWaitVblankStart();
    sceGuSwapBuffers();
}

static void render_frame(int selected, const char *status, int asset_ok, int app_dir_ok) {
    const uint16_t whiteblue = rgb565(223, 239, 255);
    const uint16_t palegray = rgb565(203, 203, 203);
    memcpy(frameTexture, baseTexture, sizeof(frameTexture));

    if (asset_ok) {
        static const char *items[3] = { "NEW GAME", "CONTINUE", "EXIT" };
        static const int ys[3] = { 204, 222, 240 };
        int i;
        for (i = 0; i < 3; ++i) {
            int text_width = (int)strlen(items[i]) * 6 - 1;
            if (i == selected) draw_rect_outline((SCREEN_W - 70) / 2, ys[i] - 2, 71, 12, whiteblue);
            draw_text((SCREEN_W - text_width) / 2, ys[i], items[i], whiteblue);
        }
        if (status[0]) draw_centered(260, status, palegray);
        else draw_centered(260, "X: SELECT  O: QUIT", palegray);
    } else if (!app_dir_ok) {
        draw_centered(120, "APP DIRECTORY FAILED", whiteblue);
        draw_centered(136, "CHECK EBOOT PATH", palegray);
    } else {
        draw_centered(120, asset_error_title, whiteblue);
        draw_centered(136, asset_error_detail, palegray);
    }

    present_frame_texture();
}

static void fill_rect(int x, int y, int w, int h, uint16_t color) {
    int row, col;
    if (w <= 0 || h <= 0) return;
    for (row = 0; row < h; ++row)
        for (col = 0; col < w; ++col)
            put_pixel(x + col, y + row, color);
}

static void clear_game_frame(uint16_t color) {
    int y, x;
    for (y = 0; y < SCREEN_H; ++y)
        for (x = 0; x < SCREEN_W; ++x)
            frameTexture[y * TEX_W + x] = color;
}

enum AppScreen {
    APP_TITLE = 0,
    APP_SCHEDULE,
    APP_WORK_MENU,
    APP_ACTIVITY_RESULT
};

static void render_game_screen(enum AppScreen screen, int selected,
                               const PM2GameState *game, const char *message) {
    const uint16_t background = rgb565(14, 23, 44);
    const uint16_t header = rgb565(32, 56, 88);
    const uint16_t panel = rgb565(25, 39, 63);
    const uint16_t panel_alt = rgb565(31, 48, 73);
    const uint16_t white = rgb565(230, 238, 247);
    const uint16_t muted = rgb565(165, 185, 207);
    const uint16_t accent = rgb565(250, 218, 137);
    char text[48];
    PM2Date period_start, period_end;
    int i;

    clear_game_frame(background);
    fill_rect(0, 0, SCREEN_W, 24, header);
    draw_centered(8, "PRINCESS MAKER 2", white);

    if (game == NULL) {
        draw_centered(120, "GAME STATE ERROR", white);
        present_frame_texture();
        return;
    }

    fill_rect(8, 31, 464, 43, panel);
    snprintf(text, sizeof(text), "DATE %04u/%02u/%02u",
             game->current_date.year, game->current_date.month, game->current_date.day);
    draw_text(18, 39, text, white);
    snprintf(text, sizeof(text), "AGE %u", game->age);
    draw_text(18, 55, text, muted);
    snprintf(text, sizeof(text), "GOLD %d", game->gold);
    draw_text(122, 55, text, accent);
    snprintf(text, sizeof(text), "STRESS %d", game->stress);
    draw_text(242, 55, text, muted);

    fill_rect(8, 81, 464, 55, panel_alt);
    draw_text(18, 88, "STAMINA", muted);
    snprintf(text, sizeof(text), "%d", game->stamina);
    draw_text(18, 101, text, white);
    draw_text(85, 88, "STRENGTH", muted);
    snprintf(text, sizeof(text), "%d", game->strength);
    draw_text(85, 101, text, white);
    draw_text(160, 88, "INTELLIGENCE", muted);
    snprintf(text, sizeof(text), "%d", game->intelligence);
    draw_text(160, 101, text, white);
    draw_text(278, 88, "SENSITIVITY", muted);
    snprintf(text, sizeof(text), "%d", game->sensitivity);
    draw_text(278, 101, text, white);
    draw_text(365, 88, "TEMPER", muted);
    snprintf(text, sizeof(text), "%d", game->temperament);
    draw_text(365, 101, text, white);
    draw_text(18, 117, "COOK", muted);
    snprintf(text, sizeof(text), "%d", game->cooking);
    draw_text(55, 117, text, white);
    draw_text(104, 117, "CLEAN", muted);
    snprintf(text, sizeof(text), "%d", game->cleaning);
    draw_text(152, 117, text, white);
    draw_text(210, 117, "FATHER", muted);
    snprintf(text, sizeof(text), "%d", game->father_relation);
    draw_text(258, 117, text, white);

    if (!pm2_game_get_period(game, &period_start, &period_end)) {
        draw_centered(155, "NO SCHEDULE PERIOD", white);
        present_frame_texture();
        return;
    }

    if (screen == APP_SCHEDULE) {
        static const char *options[4] = { "TRAINING", "WORK", "ADVENTURE", "REST" };
        snprintf(text, sizeof(text), "NEXT PERIOD %02u-%02u",
                 period_start.day, period_end.day);
        draw_centered(145, text, accent);
        draw_centered(157, "CHOOSE AN ACTIVITY", muted);
        for (i = 0; i < 4; ++i) {
            int y = 171 + i * 18;
            if (i == selected) draw_rect_outline(132, y - 2, 216, 12, accent);
            draw_centered(y, options[i], white);
        }
        if (message != NULL && message[0]) draw_centered(245, message, accent);
        else draw_centered(245, "WORK IS IMPLEMENTED: HOUSEWORK", muted);
        draw_centered(259, "X SELECT  O QUIT", muted);
    } else if (screen == APP_WORK_MENU) {
        draw_centered(148, "WORK SCHEDULE", accent);
        draw_centered(163, "SELECT A JOB", muted);
        if (selected == 0) draw_rect_outline(112, 183, 256, 13, accent);
        draw_centered(186, "HELP AT HOME", white);
        if (selected == 1) draw_rect_outline(112, 207, 256, 13, accent);
        draw_centered(210, "BACK", white);
        draw_centered(246, "X SELECT  O QUIT", muted);
    } else if (screen == APP_ACTIVITY_RESULT) {
        snprintf(text, sizeof(text), "PERIOD %02u-%02u",
                 game->last_period_start.day, game->last_period_end.day);
        draw_centered(145, "HOUSEWORK RESULTS", accent);
        draw_centered(160, text, white);
        snprintf(text, sizeof(text), "WORK DAYS %u", game->last_work_days);
        draw_text(68, 181, text, white);
        snprintf(text, sizeof(text), "SUCCESS DAYS %u", game->last_success_days);
        draw_text(250, 181, text, white);
        snprintf(text, sizeof(text), "STRESS %d", game->stress);
        draw_text(68, 198, text, muted);
        snprintf(text, sizeof(text), "SENSITIVITY %d", game->sensitivity);
        draw_text(250, 198, text, muted);
        snprintf(text, sizeof(text), "GOLD %d", game->gold);
        draw_centered(216, text, accent);
        snprintf(text, sizeof(text), "NEXT %04u/%02u/%02u", game->current_date.year,
                 game->current_date.month, game->current_date.day);
        draw_centered(231, text, white);
        draw_centered(258, "X NEXT PERIOD  O QUIT", muted);
    }

    present_frame_texture();
}

int main(int argc, char *argv[]) {
    setup_callbacks();
    memset(baseTexture, 0, sizeof(baseTexture));
    int app_dir_ok = enter_app_directory((argc > 0 && argv != NULL) ? argv[0] : NULL);
    int asset_ok = app_dir_ok && load_or_build_title_texture();
    sceKernelDcacheWritebackRange((void *)quad, sizeof(quad));
    initialize_gu();
    sceCtrlSetSamplingCycle(0);
    sceCtrlSetSamplingMode(PSP_CTRL_MODE_DIGITAL);

    enum AppScreen screen = APP_TITLE;
    PM2GameState game;
    int title_selected = 0;
    int schedule_selected = 1; /* Work is the first implemented schedule category. */
    int work_selected = 0;
    unsigned int previous_buttons = 0;
    char status[48] = "";

    for (;;) {
        SceCtrlData pad;
        sceCtrlPeekBufferPositive(&pad, 1);
        unsigned int pressed = pad.Buttons & ~previous_buttons;
        previous_buttons = pad.Buttons;

        if (pressed & PSP_CTRL_CIRCLE) sceKernelExitGame();
        if (asset_ok) {
            if (screen == APP_TITLE) {
                if (pressed & PSP_CTRL_UP) {
                    title_selected = (title_selected + 2) % 3;
                    status[0] = '\0';
                }
                if (pressed & PSP_CTRL_DOWN) {
                    title_selected = (title_selected + 1) % 3;
                    status[0] = '\0';
                }
                if (pressed & PSP_CTRL_CROSS) {
                    if (title_selected == 0) {
                        pm2_game_new(&game, (uint32_t)sceKernelGetSystemTimeLow());
                        screen = APP_SCHEDULE;
                        schedule_selected = 1;
                        status[0] = '\0';
                    } else if (title_selected == 1) {
                        strncpy(status, "SAVE/LOAD NOT IMPLEMENTED", sizeof(status) - 1);
                        status[sizeof(status) - 1] = '\0';
                    } else {
                        sceKernelExitGame();
                    }
                }
                render_frame(title_selected, status, asset_ok, app_dir_ok);
            } else if (screen == APP_SCHEDULE) {
                if (pressed & PSP_CTRL_UP) {
                    schedule_selected = (schedule_selected + 3) % 4;
                    status[0] = '\0';
                }
                if (pressed & PSP_CTRL_DOWN) {
                    schedule_selected = (schedule_selected + 1) % 4;
                    status[0] = '\0';
                }
                if (pressed & PSP_CTRL_CROSS) {
                    if (schedule_selected == 1) {
                        screen = APP_WORK_MENU;
                        work_selected = 0;
                        status[0] = '\0';
                    } else {
                        strncpy(status, "ACTIVITY NOT IMPLEMENTED", sizeof(status) - 1);
                        status[sizeof(status) - 1] = '\0';
                    }
                }
                render_game_screen(screen, schedule_selected, &game, status);
            } else if (screen == APP_WORK_MENU) {
                if (pressed & PSP_CTRL_UP) work_selected = (work_selected + 1) % 2;
                if (pressed & PSP_CTRL_DOWN) work_selected = (work_selected + 1) % 2;
                if (pressed & PSP_CTRL_CROSS) {
                    if (work_selected == 0) {
                        if (pm2_game_run_housework_period(&game)) {
                            screen = APP_ACTIVITY_RESULT;
                            status[0] = '\0';
                        } else {
                            strncpy(status, "SCHEDULE ERROR", sizeof(status) - 1);
                            status[sizeof(status) - 1] = '\0';
                        }
                    } else {
                        screen = APP_SCHEDULE;
                        status[0] = '\0';
                    }
                }
                render_game_screen(screen, work_selected, &game, status);
            } else if (screen == APP_ACTIVITY_RESULT) {
                if (pressed & PSP_CTRL_CROSS) {
                    screen = APP_SCHEDULE;
                    status[0] = '\0';
                }
                render_game_screen(screen, 0, &game, status);
            }
        } else {
            render_frame(title_selected, status, asset_ok, app_dir_ok);
        }
    }
    return 0;
}
