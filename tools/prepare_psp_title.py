#!/usr/bin/env python3
"""Convert a reconstructed PM2 title image to the RGB565 background consumed by PSP shell.

The RGB565 texture is raw little-endian 512x512 pixels. The visible 480x272 area
contains a nearest-neighbor aspect-fit of the source image; remaining texture space
is black. This tool does not ship or locate proprietary game assets automatically.
"""
from __future__ import annotations
import argparse
from pathlib import Path
from PIL import Image, ImageDraw

TEX_W = 512
TEX_H = 512
SCREEN_W = 480
SCREEN_H = 272

FONT = {
'A':(14,17,17,31,17,17,17),'B':(30,17,17,30,17,17,30),'C':(14,17,16,16,16,17,14),
'D':(30,17,17,17,17,17,30),'E':(31,16,16,30,16,16,31),'F':(31,16,16,30,16,16,16),
'G':(14,17,16,23,17,17,15),'H':(17,17,17,31,17,17,17),'I':(14,4,4,4,4,4,14),
'J':(7,2,2,2,18,18,12),'K':(17,18,20,24,20,18,17),'L':(16,16,16,16,16,16,31),
'M':(17,27,21,21,17,17,17),'N':(17,25,21,19,17,17,17),'O':(14,17,17,17,17,17,14),
'P':(30,17,17,30,16,16,16),'Q':(14,17,17,17,21,18,13),'R':(30,17,17,30,20,18,17),
'S':(15,16,16,14,1,1,30),'T':(31,4,4,4,4,4,4),'U':(17,17,17,17,17,17,14),
'V':(17,17,17,17,17,10,4),'W':(17,17,17,21,21,21,10),'X':(17,17,10,4,10,17,17),
'Y':(17,17,10,4,4,4,4),'Z':(31,1,2,4,8,16,31),
':':(0,4,4,0,4,4,0),'/':(1,1,2,4,8,16,16),'-':(0,0,0,31,0,0,0),
' ': (0,0,0,0,0,0,0),
}


def draw_text(draw: ImageDraw.ImageDraw, xy: tuple[int, int], text: str, color: tuple[int,int,int], scale: int = 1) -> None:
    x0, y0 = xy
    for i, ch in enumerate(text.upper()):
        rows = FONT.get(ch, FONT[' '])
        x = x0 + i * 6 * scale
        for y, bits in enumerate(rows):
            for xbit in range(5):
                if bits & (1 << (4 - xbit)):
                    draw.rectangle((x + xbit*scale, y0+y*scale, x+(xbit+1)*scale-1, y0+(y+1)*scale-1), fill=color)


def rgb_to_565(r: int, g: int, b: int) -> int:
    return ((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', type=Path, help='stitched PNG (e.g. TITLE3L/R output from pt1_to_png.py)')
    parser.add_argument('--output', type=Path, required=True, help='raw 512x512 little-endian RGB565 texture')
    parser.add_argument('--preview', type=Path, help='optional 480x272 PNG preview with static menu overlay')
    args = parser.parse_args()

    source = Image.open(args.source).convert('RGB')
    ratio = min(SCREEN_W / source.width, SCREEN_H / source.height)
    image_w = max(1, round(source.width * ratio))
    image_h = max(1, round(source.height * ratio))
    fitted = source.resize((image_w, image_h), Image.Resampling.NEAREST)
    x = (SCREEN_W - image_w) // 2
    y = (SCREEN_H - image_h) // 2

    texture = Image.new('RGB', (TEX_W, TEX_H), (0,0,0))
    texture.paste(fitted, (x,y))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    rgb565 = bytearray(TEX_W * TEX_H * 2)
    pos = 0
    rgb = texture.tobytes()
    for source_pos in range(0, len(rgb), 3):
        r, g, b = rgb[source_pos:source_pos + 3]
        pixel = rgb_to_565(r,g,b)
        rgb565[pos] = pixel & 0xFF
        rgb565[pos+1] = (pixel >> 8) & 0xFF
        pos += 2
    args.output.write_bytes(rgb565)

    if args.preview:
        screen = texture.crop((0,0,SCREEN_W,SCREEN_H))
        draw = ImageDraw.Draw(screen)
        labels = ['NEW GAME','CONTINUE','EXIT']
        ys = [204,222,240]
        selected = 0
        for idx,(label, yy) in enumerate(zip(labels,ys)):
            if idx == selected:
                draw.rectangle((205, yy-2, 275, yy+9), outline=(223,239,255), width=1)
            text_width = len(label) * 6 - 1
            xtext = (SCREEN_W-text_width)//2
            draw_text(draw, (xtext, yy), label, (223,239,255))
        help_text = 'X: SELECT  O: QUIT'
        draw_text(draw, ((SCREEN_W-(len(help_text)*6-1))//2, 260), help_text, (203,203,203))
        args.preview.parent.mkdir(parents=True, exist_ok=True)
        screen.save(args.preview)

    print(f"wrote RGB565 texture: {args.output} ({TEX_W}x{TEX_H}, {len(rgb565)} bytes)")
    if args.preview:
        print(f"wrote host preview: {args.preview} ({SCREEN_W}x{SCREEN_H})")
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
