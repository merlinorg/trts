# Tertis

![The !Tertis game](tertis.png)

**[Play it in your browser](https://merlinorg.github.io/trts/)**

`!Tertis` v2.05 is an Acorn Archimedes game, © 1993 SICK ("the Slightly
Intelligent Crazy Rosebi"): Merlin Hughes, Conrad Hughes and Andrew
Block of Dublin, Ireland, the crew behind
[Bananaland](https://github.com/merlinorg/ba).  Originally released
under a Rhubarbware [TM] license.

BBC BASIC V with inline ARM2 assembler, written around 1991–1993. The
game code and its compressed assets are built by the Obey scripts in
`Code/` and `Compress/`. Recovered in 2026 from backups of a 1990s
SCSI drive; this is the final working tree, last touched 1 Dec 1993.

- `tertis.adf` — 800K ADFS floppy image of the game. Mount in
  Arculator or RPCEmu and double-click `!Tertis`.
- `adfs/` — the working tree, byte-exact: the built `!Tertis`
  application with its source and build scripts beside it. RISC OS
  metadata is kept as `,xxx` filetype suffixes; `,lxa` marks files
  whose load/exec addresses were not preserved.
- `src/` — the same sources in readable form: BASIC detokenised to
  `.bas`, Obey scripts to `.obey`, text to UTF-8 `.txt`.

GPL-3.0-or-later — see [LICENSE](LICENSE).
