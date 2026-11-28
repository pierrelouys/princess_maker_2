# Third-party notices and provenance

## Public script-format reference

`https://github.com/gitendo/pm2txtu` was consulted as a reference for understanding the wrapper used by Princess Maker 2 DOS script members. It is distributed under GPL-3.0 according to its repository metadata. No source files from that project are bundled here. `tools/unwrap_script.py` is a compact, bounds-checked implementation written for this milestone from observed format behavior and independent verification against the supplied script members. This note does not relicense the reference project.

If later work copies or adapts its implementation rather than only using it as a format reference, perform a license review and add the required GPL source/notice compliance before distribution.

## Supplied PC-9801 source

The PC-9801 source repository states an MIT license (copyright notice in that repository: © 2025 ritsuro). This applies to code under that license and does not grant rights to Princess Maker 2 game artwork, script/dialogue, music, sound effects, trademarks, or other content.

## Game data

This toolkit intentionally excludes original game executables, resource payloads, decoded text/dialogue, images, music, and sound. Asset extraction is for the user's local development environment. Before distributing a public source tree or binary containing converted game assets/content, confirm rights and comply with the relevant rights holder's terms. The source-code license is not a blanket game-content license.

## This milestone's new tooling

The original audit/parser/test files in this toolkit may be reused and modified under the MIT License. This is a license for the newly authored tools only; it does not apply to supplied inputs or any content extracted from them.

## PT1 graphics-format research

The public `arc_conv` source file `https://github.com/amayra/arc_conv/blob/master/arc_conv/arc_pm2lbx.asm` was consulted only as a format clue for the planar `.PT1` image records. No code from it has been copied into this toolkit; `tools/pt1_to_png.py` and its tests are independently written. This notice does not make any claim about the reference project's license, and does not relicense that project. The PT1 converter depends on Pillow for PNG I/O (Pillow's own license applies to that dependency; Pillow is not bundled).

## SDL2 (generic target)

The generic target builds against SDL2 (zlib license, https://libsdl.org). It is linked, not bundled; `SDL2.dll` is copied by `build.sh` from the local SDL2 installation.

## TimGM6mb SoundFont (PSP General MIDI music option)

`data/PM2GM.PHD` and `data/PM2GM.PBD` are converted from `TimGM6mb.sf2`, Copyright 2004 Tim Brechbill and 2010 David Bolton, licensed under the GNU General Public License version 2 (upstream: https://github.com/musescore/musescore-old, also packaged by Debian as timgm6mb-soundfont). The upstream notes say some samples were made by the author and the others are public domain or GPL. The bank files are a derived work of that SoundFont and is distributed under the GPL-2; the full license text is at https://www.gnu.org/licenses/old-licenses/gpl-2.0.html. `tools/sf2_to_phd.py` is the converter that produced it (written for this project, MIT like the other new tools; it was run once and is not needed to build or play).
