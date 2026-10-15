# CI build for the native PSP shell

Workflow: `.github/workflows/psp-ci.yml`

The workflow has two independent jobs:

1. **Host-side regression tests** installs Python 3.12 and Pillow, then runs `python -m unittest discover -s tests -v`.
2. **Native PSP build** pulls the versioned `pspdev/pspdev:v20261001` image, runs `make clean && make` in `psp/`, and requires a non-empty `psp/EBOOT.PBP`.

It runs on every push, pull request, and manual `workflow_dispatch`. The EBOOT is uploaded as the `pm2-psp-eboot` workflow artifact for 14 days. No original game executable is used, no emulator is run, and CI does not need the proprietary game assets to compile this prototype shell.

## Using it

1. Commit the repository including `.github/workflows/psp-ci.yml` and push it to GitHub.
2. Open the repository's **Actions** tab. The `PM2 PSP CI` workflow should start automatically. The first run downloads the PSPDEV container image.
3. Require both `Host-side regression tests` and `Build native PSP EBOOT` to pass in branch protection before merging changes.
4. Download `pm2-psp-eboot` from a successful workflow run to get `EBOOT.PBP`.
5. To test the visual shell on actual PSP-1000 hardware, build the texture from the user's local game resources with `tools/prepare_psp_title.py`, then copy `EBOOT.PBP` and `title_screen.rgb565` to `ms0:/PSP/GAME/PM2PORT/`. CI intentionally does not store or redistribute the game artwork.

## PSP import libraries and runtime paths

The PSP Makefile sets `LIBS = -lpspgu`: only the extra GU library is listed. PSPSDK's `build.mak` and GCC specs already link core user imports, including `-lpspuser` and `-lpsputility`. Re-listing those libraries can split their import stubs into separate blocks; the resulting malformed import table can cause loader warnings such as an unknown syscall in `IoFileMgrForUser`. CI treats `could not fixup imports` / `stubs out of order` warnings as build failures.

At launch, the shell uses `argv[0]` to change the current directory to the directory containing the EBOOT. Runtime assets are opened by relative name (currently `title_screen.rgb565`), so the install folder and device name do not need to be hardcoded. If deriving the application directory fails, the renderer displays an on-screen diagnostic.

The main sprite is submitted with `GU_TRANSFORM_2D`, which is required for the pixel-coordinate vertices used here. A missing asset is displayed as a diagnostic instead of a silent black screen.

## Reproducibility / maintenance

The PSPDEV container is pinned to a dated version rather than `latest` so routine image updates cannot silently change the compiler underneath the project. Update `PSPDEV_IMAGE` deliberately after checking the newer PSPDEV release and validating a clean build. For higher supply-chain assurance, pin each GitHub Action to a reviewed full commit SHA as well as reviewing PSPDEV image provenance.

This build artifact proves compilation and packaging only; it does not prove successful boot, correct display on hardware, gameplay parity, or audio support.
