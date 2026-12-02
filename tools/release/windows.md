# Princess Maker 2 engine - Windows

`pm2.exe` runs the English DOS release of Princess Maker 2. The game files are not included.

1. Keep `pm2.exe` and `SDL2.dll` together.
2. Drop the original game files into the `data/` folder next to `pm2.exe` (the folder that holds `LIBINDEX.DIR`; the sound banks `PM2GM*.PHD/.PBD` are already in it), or set the `PM2_DATA`
   environment variable to that folder.
3. Run `pm2.exe` from this folder.

Controls: arrows = D-pad, Enter / Z / Space = confirm, X / Esc / Backspace = cancel, Tab = skip (Start), C / V / Q / E =
Triangle / Square / L / R, F11 or Alt+Enter = full screen. A game controller works too. Settings are in the title menu and are saved
to `PM2PORT.CFG` next to the exe.

Project: see the repository README. Licence: `LICENSE`; third-party notices: `THIRD_PARTY_NOTICES.md`.
