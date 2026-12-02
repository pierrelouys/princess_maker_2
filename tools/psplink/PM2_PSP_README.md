# PM2_PSP - Princess Maker 2 (PSP) for PSPLINK

Staged by `tools/psplink/run.sh`. This folder is `host0:/` for PSPLINK.

| file | what |
|---|---|
| `PM2PORT.prx` | the module PSPLINK loads (`ldstart host0:/PM2PORT.prx`) |
| `PM2PORT.elf` | same PRX link, unstripped: symbols for PSPLINK / GDB |
| `EBOOT.PBP` | same objects, plain (non-PRX) link, for a memory stick (`ms0:/PSP/GAME/PM2/`; copy `data/` next to it) |
| `data/` | the original English DOS files the port reads (`LIBINDEX.DIR`, `*.LBX`, `*.GNX`, `PM2.EXE`, `PM2.CNF`, `PM2GM.PHD`, `PM2GM.PBD`, ...) |
| `pm2_log.txt` | written by the game when it runs (also followed by `run.sh`) |

## Run
1. Start PSPLINK on the PSP and connect it by USB (Type-B).
2. From the project root: `bash tools/psplink/run.sh` (`--build-only` to build and stage without launching).
   By hand, with `usbhostfs_pc` started inside this folder: `pspsh -e "cd host0:/"` then `pspsh -e "ldstart host0:/PM2PORT.prx"`.
3. The game finds `data/` through the current directory, so `cd host0:/` must be in effect (`run.sh` does it).

WSL2: the PowerShell helper `tools/psplink/attach-psp-wsl.ps1` attaches the PSP through usbipd-win; `run.sh` calls it.
Linux without sudo: `bash tools/psplink/install-udev-rule.sh` once.
Overrides: `PSPDEV=... JOBS=... PSPLINK_PORT=10000 USBHOSTFS_SUDO=auto`. `JOBS` defaults to `nproc`.
