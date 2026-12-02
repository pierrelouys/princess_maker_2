# Princess Maker 2 engine - PSP

`EBOOT.PBP` runs the English DOS release of Princess Maker 2 on a PSP (tested on a PSP-1000). The game files are not included.

1. Copy this folder to `ms0:/PSP/GAME/<any name>/`.
2. Drop the original game files into the `data/` folder next to `EBOOT.PBP` (the folder that holds `LIBINDEX.DIR`). The sound banks (`PM2GM*.PHD/.PBD`) are already in it.
3. Start it from the Game menu. A custom firmware is required.

The analog stick moves the mouse cursor used by some windows. Settings are in the title menu and are saved to `PM2PORT.CFG` next to
the EBOOT.

## Screen filtering

The game draws a 640 x 400 picture and the PSP screen shows it at about 0.68 of that size. The art is dithered, so a plain downscale turns
the dithering into moiré, and the filters that remove the moiré blur the text. Every option picks a different point between the two. The
filter is chosen under Settings in the title menu and is saved as `filter=` in `PM2PORT.CFG`.

| `filter=` | What it does | Cost | Drawbacks |
|---|---|---|---|
| `nearest` | Takes the nearest source pixel. | Free. | Text is unreadable, and the dithering turns into moiré. |
| `linear` (default) | One bilinear pass. | Almost free. | Blurs everything, text and art alike. |
| `box` | Averages the picture 2 x 2 down to half size, then scales that to the screen. | An extra pass. | Too blurry. It will probably be removed soon. |
| `blend` | The sharp bilinear picture with the `box` picture laid over it. `soften=0..100` sets how much of the `box` picture is used (default 35). | An extra pass. | Adjustable: a low `soften` keeps the text sharp but lets the moiré back in, a high one is as blurry as `box`. |
| `catmull` | A Catmull-Rom low-pass that removes the one-pixel dither checker and keeps edges and text sharp. | Slows everything to a crawl. | Best quality, but the picture comes out too dark. |

The Windows and browser versions only have `nearest` and `linear`; the other three count as `linear` there.

Project: see the repository README. Licence: `LICENSE`; third-party notices: `THIRD_PARTY_NOTICES.md`.
