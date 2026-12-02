# Source map: PC-9801 repository

The supplied source is 8086/PC-9801-oriented assembly and associated script/tool files. Treat it as a behavioral reference, not portable source. The source archive contains 445 files, about 7.78 MB extracted.

**How this repository uses it.** The port is a native C engine that runs the original scripts; this source is the specification for what each primitive does (behaviour, rules, timing, quirks), not code to translate. Do not port planes, segments, VRAM offsets, BIOS or port I/O; port the observable behaviour and name the routine you followed in a comment. The English build is the DOS/V one: where the tree has a pair (`V98*.ASM` for the PC-98, `VPC*.ASM` for DOS/V), follow the `VPC*` one (for example `KOSO2/VPCTIMER.ASM` ticks at 60 Hz, the PC-98 timer at 56.4 Hz).

| Directory | Files in supplied tree | Primary role indicated by README / source layout | Porting use |
|---|---:|---|---|
| `PM2/KOSO` | 35 direct files, plus `misc/` | core program, script/runtime and compiler-related modules (`BB*`), build/control files | trace high-level state and command dispatch; don't port DOS/BIOS I/O |
| `PM2/KOSO2` | 67 | graphics, display, keyboard/mouse, hardware ports | infer drawing flow and input semantics only |
| `PM2/KOSO3` | 14 | file access and EMS/memory management | reference resource lifecycle; replace with the port's resource layer (`src/fs.c`) |
| `PM2/KOSO4` | 26 | windows and UI modules | map UI state/transitions; replace renderer |
| `PM2/KOSO5` | 8 | icons and palette | useful for palette/UI concepts; directory is smaller than README describes |
| `PM2/KOSO6` | 11 | parameters and stat logic | likely high-value source for deterministic game rules; trace dependencies |
| `PM2/KOSO7` | 9 | RPG/adventure map | reference adventure behavior and map logic |
| `PM2/KOSO8` | 1 | sound/music integration | only a small Makefile is present; driver/source is absent |
| `PM2/KOSO9` | 15 | name entry | reference name-entry UI and constraints |
| `PM2/KOSO10` | 11 | ending logic | reference end-state evaluation but verify missing data separately |
| `PM2/KOSO11` | 17 | additional subsystem (inspect individual module names before assigning exact game semantics) | use file-by-file tracing; avoid guessing solely from directory number |
| `PM2/KOSO12` | 18 | additional subsystem (inspect individual module names before assigning exact game semantics) | use file-by-file tracing; avoid guessing solely from directory number |
| `PM2/KOSOIPL` | 2 | IPL / startup material | historical context only; not PSP boot code |
| `PM2/KOSOTEXT` | 165 | script/text resources, mostly `.TXT` | document command language and behavioral sequence, subject to completeness/licensing |
| `PM2/KOSOTXT2` | 28 | ending-related scripts/text in supplied tree | compare with README's advertised inventory; gaps remain |
| `PM2/KOSO/misc` | 12 | batch files and auxiliary tooling | only consult to understand original build process; never run generated DOS artifacts as the port |

## Completeness warnings

- `KOSO8` has one file (a 224-byte Makefile); a complete sound driver is not provided.
- `KOSOTXT2` contains 28 text files while the source README describes 104 files for that collection. Treat ending coverage as incomplete until reconciled.
- `KOSO5` contains eight files, fewer than the README's described ten.
- The source README identifies intentionally withheld content, including dialogue and key ending expressions. Do not fill gaps by inventing strings or claiming compatibility based only on source labels.
- `KOSO11` and `KOSO12` are documented conservatively here pending a line-by-line review of module filenames/comments.

For individual filenames and sizes, see `../analysis/source_file_inventory.csv`; aggregate direct-directory counts are in `../analysis/source_directory_inventory.csv`.
