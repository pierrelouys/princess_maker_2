/*
 * Princess Maker 2 PSP-native port prototype: title/menu shell only.
 *
 * It does not execute or link the original DOS/PC-9801 game. It loads a texture
 * produced by tools/prepare_psp_title.py, shows a selectable menu, and exposes
 * the integration point for the future native game runtime.
 */
#include <pspkernel.h>
#include <pspdisplay.h>
#include <pspctrl.h>
#include <pspgu.h>
#include <pspgum.h>
#include <pspiofilemgr.h>
#include <psputils.h>
#include <stdint.h>
#include <string.h>

PSP_MODULE_INFO("PM2 Native Port", 0, 1, 0);
PSP_MAIN_THREAD_ATTR(THREAD_ATTR_USER | THREAD_ATTR_VFPU);
PSP_HEAP_SIZE_KB(-1);
PSP_HEAP_THRESHOLD_SIZE_KB(1024);

#define SCREEN_W 480
#define SCREEN_H 272
#define TEX_W 512
#define TEX_H 512
#define TEX_PIXELS (TEX_W * TEX_H)
#define TEXTURE_PATH "ms0:/PSP/GAME/PM2PORT/title_screen.rgb565"

static unsigned int __attribute__((aligned(16))) guList[16384];
static uint16_t __attribute__((aligned(16))) baseTexture[TEX_PIXELS];
static uint16_t __attribute__((aligned(16))) frameTexture[TEX_PIXELS];

struct Vertex {
    float u, v;
    unsigned int color;
    float x, y, z;
} __attribute__((aligned(16)));

static const struct Vertex quad[2] __attribute__((aligned(16))) = {
    { 0.0f, 0.0f, 0xffffffff, 0.0f, 0.0f, 0.0f },
    { (float)SCREEN_W, (float)SCREEN_H, 0xffffffff,
      (float)SCREEN_W, (float)SCREEN_H, 0.0f }
};

/* 5x7 uppercase bitmap font. Each row uses the low five bits, MSB first. */
static const unsigned char font_rows[30][7] = {
    {14,17,17,31,17,17,17}, {30,17,17,30,17,17,30}, {14,17,16,16,16,17,14},
    {30,17,17,17,17,17,30}, {31,16,16,30,16,16,31}, {31,16,16,30,16,16,16},
    {14,17,16,23,17,17,15}, {17,17,17,31,17,17,17}, {14,4,4,4,4,4,14},
    {7,2,2,2,18,18,12}, {17,18,20,24,20,18,17}, {16,16,16,16,16,16,31},
    {17,27,21,21,17,17,17}, {17,25,21,19,17,17,17}, {14,17,17,17,17,17,14},
    {30,17,17,30,16,16,16}, {14,17,17,17,21,18,13}, {30,17,17,30,20,18,17},
    {15,16,16,14,1,1,30}, {31,4,4,4,4,4,4}, {17,17,17,17,17,17,14},
    {17,17,17,17,17,10,4}, {17,17,17,21,21,21,10}, {17,17,10,4,10,17,17},
    {17,17,10,4,4,4,4}, {31,1,2,4,8,16,31},
    {0,4,4,0,4,4,0}, {1,1,2,4,8,16,16}, {0,0,0,31,0,0,0}, {0,0,0,0,0,0,0}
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

static int load_title_texture(void) {
    SceUID fd = sceIoOpen(TEXTURE_PATH, PSP_O_RDONLY, 0);
    if (fd < 0) return 0;
    int total = 0;
    int expected = (int)sizeof(baseTexture);
    while (total < expected) {
        int got = sceIoRead(fd, ((unsigned char *)baseTexture) + total, expected - total);
        if (got <= 0) break;
        total += got;
    }
    /* Reject trailing/short files to avoid silently displaying malformed RGB565. */
    unsigned char extra;
    int extra_bytes = sceIoRead(fd, &extra, 1);
    sceIoClose(fd);
    if (total != expected || extra_bytes != 0) return 0;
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
    sceGuFinish();
    sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
    sceDisplayWaitVblankStart();
    sceGuDisplay(GU_TRUE);
}

static void render_frame(int selected, const char *status, int asset_ok) {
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
    } else {
        draw_centered(120, "TITLE TEXTURE MISSING", whiteblue);
        draw_centered(136, "BUILD ASSET FIRST", palegray);
    }

    sceKernelDcacheWritebackRange(frameTexture, sizeof(frameTexture));
    sceGuStart(GU_DIRECT, guList);
    sceGuTexMode(GU_PSM_5650, 0, 0, 0);
    sceGuTexImage(0, TEX_W, TEX_H, TEX_W, frameTexture);
    sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGB);
    sceGuTexFilter(GU_NEAREST, GU_NEAREST);
    sceGuEnable(GU_TEXTURE_2D);
    sceGuColor(0xffffffff);
    sceGuDrawArray(GU_SPRITES,
                   GU_TEXTURE_32BITF | GU_COLOR_8888 | GU_VERTEX_32BITF,
                   2, NULL, quad);
    sceGuFinish();
    sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
    sceDisplayWaitVblankStart();
    sceGuSwapBuffers();
}

int main(int argc, char *argv[]) {
    (void)argc; (void)argv;
    setup_callbacks();
    memset(baseTexture, 0, sizeof(baseTexture));
    int asset_ok = load_title_texture();
    initialize_gu();
    sceCtrlSetSamplingCycle(0);
    sceCtrlSetSamplingMode(PSP_CTRL_MODE_DIGITAL);

    int selected = 0;
    unsigned int previous_buttons = 0;
    char status[48] = "";
    for (;;) {
        SceCtrlData pad;
        sceCtrlPeekBufferPositive(&pad, 1);
        unsigned int pressed = pad.Buttons & ~previous_buttons;
        previous_buttons = pad.Buttons;

        if (pressed & PSP_CTRL_CIRCLE) sceKernelExitGame();
        if (asset_ok) {
            if (pressed & PSP_CTRL_UP) { selected = (selected + 2) % 3; status[0] = '\0'; }
            if (pressed & PSP_CTRL_DOWN) { selected = (selected + 1) % 3; status[0] = '\0'; }
            if (pressed & PSP_CTRL_CROSS) {
                if (selected == 0) strncpy(status, "GAMEPLAY NOT IMPLEMENTED YET", sizeof(status) - 1);
                else if (selected == 1) strncpy(status, "SAVE/LOAD NOT IMPLEMENTED", sizeof(status) - 1);
                else sceKernelExitGame();
                status[sizeof(status) - 1] = '\0';
            }
        }
        render_frame(selected, status, asset_ok);
    }
    return 0;
}
