# TODO

The open work list of the project. Agents **read this file at the start of every session** and pick work from it (together with the
priorities in `docs/WORKFLOW.md`), and **maintain it**: add a task when you find one (a bug seen, a deviation you had to
leave, something you noticed and did not fix), update a task when you learn more, and move it to "Done" (with the date and what
changed) when it is finished. Do not mark a task done that was only written and not verified: say "written, not tested" instead.
Keep entries short. Newest findings go in the task they belong to, not in a new one.

Format: `- [ ] **Title** (area; targets) - what is wrong / what to do. Reference: where the original does it.`

## Open

- [ ] **SAS sound** (audio; PSP only) - sounds nothing like the original. Needs a careful review of `src/sas.c` against the PSP
  SDK documents and headers (`pspsascore.h`, the sascore sample) and the PHD/PBD bank made by `tools/sf2_to_phd.py`: voice
  setup, pitch, ADSR, volume and fade, loop flags, sample rate, ADPCM encoding, how `mmd.c` drives it. The SAS is poorly
  documented, so use the SDK sources and samples in `pspsdk.zip` and do not guess: where something cannot be established,
  write down what was measured. Compare with a recording of the original (user-supplied WAVs) when available. The reference
  for what the music should sound like is the original game (DOS FM / `PMDL.COM`, MMD for General MIDI).
- [ ] **FM audio** (audio; all targets) - differs too much from the original in place (`src/pmd.c`: PMD / OPL emulation). Compare
  with recordings of the real game and with `PMDL.COM` (`disasm/PMDL.COM.asm`) and the PC-98 driver source: operator
  levels, envelope and key scaling, vibrato / LFO depth, tempo, fade, drum / effect parts. Earlier findings (see the work log of
  `docs/WORKFLOW.md`): upper partials 4 to 8 dB weak before `MOD_CYCLES` was set to 4, the recording runs about 3 % slower than
  the port, the original vibrato looks deeper, the low bands are 2 to 3 dB quiet.
- [ ] **FM opening song, remaining** (audio) - 2026-11-27: fades lengthened to the original 42 ticks and gain +2.4 dB (written, not tested). Still open: 100 to 126 Hz band 6 dB low and the 3 % slower tempo of the recording; if the user still hears a missing channel, name the bar / instrument so the part can be traced. Real game still fades about 1.7 s later (load time?).
- [ ] **EXE data tables and string buffers read by scripts** (scripts; all targets) - the port keeps no image of the EXE data
  segment, so a script that reads a table the EXE initialises gets 0 (a blank label, a missing word). Found and fixed so far:
  `DEF_STR_BROOD`, `DEF_STR_SIKYU` (profile), `DEF_STR_STAR` (guardian star name label), `NAME_FIRST` / `NAME_FAMILY`,
  `S_HEALTH_CARE`. Audit every one: (1) list all symbols of the EXE symbol table that have initial data in `PM2.EXE` or are
  pointers to buffers (`DEF_STR_LEVEL` is known to be unfilled); (2) grep the scripts of all `*.LBX` for each one; (3) fix those
  that scripts read, reading the values from `PM2.EXE` like `strtabs_init()` in `src/wingrp.c` (no new text); (4) look for the
  same class of bug in text pointers that scripts `STRCOPY` into. Then play through the places that show labels (status,
  profile, schedule, guardian star, tournament, ending) and compare with DOS screenshots.

- [ ] **Debug menu** (scripts; all targets) - 2026-11-27: now opened in game by SELECT (PSP) / F1 (SDL), title row removed; written, not tested. Earlier note, written, not tested: check that `TEST` / `TEST02` run from the title
  without a started game (state set by PARAINIT) and that each function of them works (`TEST` has "Show faces", "Show ages",
  "Daughter faces", "Show paintings", "Marriage", "Harvest Festival", "Set ending..."; `TEST02` has the event flag / parameter
  windows `URAURA_*`). Fix what is silent or wrong against the scripts' own primitives. The two chooser labels are the port's own text.

## Done

- [x] 2026-11-27 `@1..@9` text window switch (guard talk, `SCNCASTL`): `host_direct()` now selects the window (`prims.c`). Written, not tested in the game.
- [x] 2026-11-27 `DEF_STR_STAR[]` read from `PM2.EXE` (`wingrp.c` `strtabs_init()`): the "Saturn:" label of the guardian star window. Written, not tested in the game.
