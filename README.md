# pm2 - native PSP port of Princess Maker 2 (DOS, English)

WORK IN PROGRESS. All source files for slice 1 (interpreter, 22 primitives, splash, `OPENING.TXT`) are written
but have not been compiled yet.
See `docs/wip-status.md` for exactly what exists, what was verified, and what is next.

Approach: port the engine, run the original Princess BASIC scripts unmodified, read all data
straight from the original DOS files (`data/` next to the EBOOT: `*.LBX`, `LIBINDEX.DIR`, `PM2.EXE`).
Target is PSP only.
