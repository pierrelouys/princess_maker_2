# PSPLINK workflow (Princess Maker 2, PSP target only)

PSPLINK/USB-host workflow adapted from a working implementation in another project. The Windows PowerShell USB/IP helper
(`attach-psp-wsl.ps1`) and the Linux/WSL scripts are kept alongside the runner.

## Requirements
- A PSP running PSPLINK, connected by USB Type-B.
- PSPDEV/PSPSDK with `psp-gcc`, `psp-config`, `psp-prxgen`, `psp-fixup-imports`, `usbhostfs_pc`, `pspsh`.
- WSL2: `usbipd-win` on Windows. The PowerShell helper does the one-time privileged `usbipd bind` (one UAC prompt)
  and attaches the PSP to WSL.
- Linux/WSL: `usbhostfs_pc` runs without sudo when the PSP USB node is accessible, otherwise sudo is requested.
  `bash tools/psplink/install-udev-rule.sh` installs the udev rule once.

## Run
From the project root (original DOS files in `data/`):

```sh
bash tools/psplink/run.sh --build-only
bash tools/psplink/run.sh
```

What it does: compiles the PSP objects once (`make -C psp -j$(nproc) objs`), links them twice (PRX with the PSPSDK PRX
linker script for PSPLINK; plain ELF packed into `EBOOT.PBP`; only the link step differs), stages
`PM2_PSP/` (`PM2PORT.prx`, unstripped `PM2PORT.elf`, `EBOOT.PBP`, `README.md`, `data/`), starts `usbhostfs_pc` with
`PM2_PSP/` as `host0:/`, runs `cd host0:/` and `ldstart host0:/PM2PORT.prx` through `pspsh`, and tails `pm2_log.txt`.
Only the PSP target is built; nothing of the generic (SDL) target is touched.
