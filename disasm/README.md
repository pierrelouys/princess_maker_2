# DOS executable disassembly

Static, local disassemblies of every `.EXE` file in `data/`. The two DOS `.COM` programs are included as well because they are executable companions in the same original DOS release.

Disassembler: `GNU objdump (GNU Binutils for Debian) 2.44` using GNU objdump 16-bit x86 mode (`-m i386 -M i8086,intel,addr16,data16`).
All disassemblies use `-D -z`: bytes are decoded linearly and zero-filled regions are not elided. Addresses are file-image-relative, segment-relative, or COM runtime offsets as stated in each file header.

## Files

| Input | Disassembly | Image | Notes |
|---|---|---:|---|
| `DOSINST.EXE` | `disasm/DOSINST.EXE.asm` | 46,748 B | MZ load module, 31,648 B; on-disk relocation fixups not applied. |
| `PM2.EXE` | `disasm/PM2.EXE.asm` | 157,308 B | MZ load module, 152,172 B; on-disk relocation fixups not applied. |
| `PM2WINST.EXE` | `disasm/PM2WINST.EXE.asm` | 146,227 B | MZ DOS stub plus 12 file-backed NE code segments; data segments summarized only. |
| `README.EXE` | `disasm/README.EXE.asm` | 38,702 B | MZ load module, 37,166 B; on-disk relocation fixups not applied. |
| `MMD.COM` | `disasm/MMD.COM.asm` | 4,761 B | COM image decoded at runtime origin 0x0100. |
| `PMDL.COM` | `disasm/PMDL.COM.asm` | 7,715 B | COM image decoded at runtime origin 0x0100. |

## Interpretation notes

- MZ load modules are decoded from the first byte after the MZ header through the declared image end. MZ relocations remain unapplied; their target locations are in [`mz-relocations.csv`](mz-relocations.csv).
- `PM2WINST.EXE` is a Windows NE executable, not a flat DOS program. Its MZ compatibility stub is listed first, followed by each file-backed NE code segment. Uninitialized/data segments are identified in the file but intentionally not misrepresented as instruction streams.
- `DOSINST.EXE` has bytes after its MZ-declared image end. The extra 12,028-byte overlay is preserved in the original `data/DOSINST.EXE` and is not treated as executable load-module code.
- A linear disassembly is byte-complete, but it does not infer code/data boundaries or recover higher-level control flow. Embedded tables, fonts, strings, and resource bytes may therefore appear as nonsensical instructions. The original binaries in `data/` are unchanged.
- No game code, game portion, or test target was compiled; no game binary was executed; no test scripts were run.

