# Princess Maker 2 engine - browser

Static files (`index.html`, `pm2.js`, `pm2.wasm`) that run the English DOS release of Princess Maker 2 in a browser. The game files are
not included and nothing is uploaded.

1. Put this folder on any static web host, or try it locally: `python3 -m http.server` in this folder.
2. Open the page. On the first visit it asks for the original game files (pick the folder, pick the files, or drop them); they are kept
   in your browser's IndexedDB together with the saves and settings.

Controls: keyboard (arrows, Z / Space / Enter = confirm, X = cancel, `;` or Esc = skip), mouse, touch (an on-screen pad appears on touch
devices) and gamepad.

Project: see the repository README. Licence: `LICENSE`; third-party notices: `THIRD_PARTY_NOTICES.md`.
