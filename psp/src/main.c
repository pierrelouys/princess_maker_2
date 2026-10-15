/*
 * Princess Maker 2 PSP-native port prototype.
 *
 * At launch, every member in each data/*.LBX archive is converted once into a
 * PSP-side cache under data_psp/. The title renderer reads the decompressed PT1
 * records from that cache, not compressed members from the original LBX files.
 * The gameplay loop is still a prototype; the resource conversion layer is
 * designed to preserve original records for a faithful native engine.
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
#include "assets.h"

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

/*
 * Read the converted P2IM representation, never the compressed source PT1.
 * P2IM is produced by assets.c from every PT1 member in every LBX.
 */
static int load_converted_pt1(const char *member_name, uint8_t **data_out,
                              unsigned int *size_out, uint32_t *source_crc_out) {
    char path[512];
    SceUID fd;
    SceOff file_size;
    uint8_t *data = NULL;
    int ok = 0;

    *data_out = NULL;
    *size_out = 0;
    if (!pm2_asset_converted_path("OP", member_name, path, sizeof(path))) return 0;
    fd = sceIoOpen(path, PSP_O_RDONLY, 0);
    if (fd < 0) return 0;
    file_size = sceIoLseek(fd, 0, SEEK_END);
    if (file_size < 20 || file_size > (SceOff)(16u * 1024u * 1024u)) goto done;
    data = (uint8_t *)malloc((size_t)file_size);
    if (data == NULL || sceIoLseek(fd, 0, SEEK_SET) < 0 ||
        !io_read_exact(fd, data, (unsigned int)file_size)) goto done;
    if (memcmp(data, "P2IM", 4) != 0 || read_u16le(data + 4) != 1u ||
        read_u32le(data + 16) != (uint32_t)file_size) goto done;
    *data_out = data;
    *size_out = (unsigned int)file_size;
    *source_crc_out = read_u32le(data + 12);
    data = NULL;
    ok = 1;
done:
    free(data);
    sceIoClose(fd);
    return ok;
}

/* Render decoded plane records from the cached P2IM asset into the title canvas. */
static int decode_title_half(const uint8_t *data, unsigned int size,
                             uint16_t expected_x_byte) {
    uint16_t record_count;
    unsigned int offset = 20u, rec;
    int rendered = 0;
    static const uint16_t palette565[16] = {
        0x0000, 0xDF7F, 0xBE7F, 0x84DD, 0x5295, 0x2130, 0x000A, 0x632C,
        0xCE59, 0xD9A0, 0x001F, 0xACDF, 0x0640, 0xEE68, 0x077F, 0xFFFF
    };

    if (size < 20u || memcmp(data, "P2IM", 4) != 0 || read_u16le(data + 4) != 1u)
        return 0;
    record_count = read_u16le(data + 6);
    for (rec = 0; rec < record_count; ++rec) {
        uint16_t kind, flags, x_byte, y, width_bytes, height;
        uint32_t payload_size;
        const uint8_t *planes;
        unsigned int plane_bytes, expected_size, x, row, bit;
        if (offset + 20u > size) return 0;
        kind = read_u16le(data + offset + 0);
        flags = read_u16le(data + offset + 2);
        x_byte = read_u16le(data + offset + 4);
        y = read_u16le(data + offset + 6);
        width_bytes = read_u16le(data + offset + 8);
        height = read_u16le(data + offset + 10);
        payload_size = read_u32le(data + offset + 12);
        offset += 20u;
        if (payload_size > size - offset) return 0;
        planes = data + offset;
        if (kind == 2u && flags == 1u && x_byte == expected_x_byte &&
            width_bytes == TITLE_HALF_W_BYTES && height == TITLE_H && y == 0u) {
            plane_bytes = (unsigned int)width_bytes * height;
            expected_size = plane_bytes * 4u;
            if (payload_size != expected_size) return 0;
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
            rendered = 1;
        }
        offset += payload_size;
    }
    return rendered && offset == size;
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
    uint8_t *left_data = NULL, *right_data = NULL;
    unsigned int left_size = 0, right_size = 0;
    uint32_t left_source_crc = 0, right_source_crc = 0, source_crc;
    uint32_t crc = 0xFFFFFFFFu;

    asset_error_title = "CONVERTED ASSETS MISSING";
    asset_error_detail = "CHECK DATA AND DATA PSP";
    if (!load_converted_pt1("TITLE3L.PT1", &left_data, &left_size, &left_source_crc) ||
        !load_converted_pt1("TITLE3R.PT1", &right_data, &right_size, &right_source_crc)) {
        free(left_data);
        free(right_data);
        return 0;
    }
    /* Cache key reflects the original-member CRCs embedded by the converter. */
    crc = crc32_update(crc, (const uint8_t *)&left_source_crc, sizeof(left_source_crc));
    crc = crc32_update(crc, (const uint8_t *)&right_source_crc, sizeof(right_source_crc));
    source_crc = crc ^ 0xFFFFFFFFu;
    if (load_cached_texture(source_crc)) {
        free(left_data);
        free(right_data);
        return 1;
    }

    asset_error_title = "CONVERTED IMAGE INVALID";
    asset_error_detail = "CHECK PT1 RECORD CACHE";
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
    asset_error_title = "RESOURCE CACHE READY";
    asset_error_detail = "DATA PSP IS REUSABLE";
    return 1;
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


static void asset_conversion_progress(const char *archive, const char *member) {
    static unsigned int updates;
    const uint16_t white = 0xFFFF;
    const uint16_t muted = 0xAD55;
    ++updates;
    /* Keep the first-launch conversion visible without slowing every member down. */
    if (updates != 1u && (updates % 8u) != 0u) return;
    memset(frameTexture, 0, sizeof(frameTexture));
    draw_centered(92, "CONVERTING ORIGINAL ASSETS", white);
    draw_centered(114, archive, muted);
    draw_centered(130, member, white);
    draw_centered(248, "FIRST LAUNCH ONLY", muted);
    present_frame_texture();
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
    memset(frameTexture, 0, sizeof(frameTexture));
    int app_dir_ok = enter_app_directory((argc > 0 && argv != NULL) ? argv[0] : NULL);
    sceKernelDcacheWritebackRange((void *)quad, sizeof(quad));
    initialize_gu();
    if (app_dir_ok) {
        draw_centered(112, "CHECKING ORIGINAL ASSETS", 0xFFFF);
        present_frame_texture();
    }
    int asset_cache_ok = app_dir_ok && pm2_assets_prepare(asset_conversion_progress);
    int asset_ok = asset_cache_ok && load_or_build_title_texture();
    if (app_dir_ok && !asset_cache_ok) {
        asset_error_title = "ASSET CONVERSION FAILED";
        asset_error_detail = "CHECK DATA LBX ARCHIVES";
    }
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
