# pm2 - native PSP port of Princess Maker 2 (DOS, English)

WORK IN PROGRESS. Source for slices 1 and 2 (interpreter, primitives, calendar rules, start-up through `PARAINIT`, `OPENING` and `MAINEVNT`)
is written but has not been compiled yet. `docs/recompile-indicator.md` shows how much of the whole game has been recompiled so far.
See `docs/wip-status.md` for exactly what exists, what was verified, and what is next.

Approach: port the engine, run the original Princess BASIC scripts unmodified, read all data
straight from the original DOS files (`data/` next to the EBOOT: `*.LBX`, `LIBINDEX.DIR`, `PM2.EXE`).
Target is PSP only.

Build: `make` in `psp/` produces `EBOOT.PBP` and copies it to the project root, next to `data/`.
