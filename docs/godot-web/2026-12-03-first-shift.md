# Godot public build: first shift
- Reconciles the Mac first-shift implementation with the prior public QC build 7a590959. The source delta is relative to that Godot web project and does not change the legacy game.
- The four-page prologue leads to five starter summons, automated attacks and SP, merge success/failure and replacement summon, equipment (wave 4), Leon (5), a rank-5 skill (6), a practice merge ticket (7), waking the king (8), and graduation after wave 10.
- Current runs keep their save path. An incomplete older snapshot can continue at its saved wave; a profile that already finished onboarding continues normal play without a forced replay. Practice items do not debit account inventory.
- Godot QA: 81 passing checks, including v1 save fixtures against the prior published schema, practice inventory, checkpoints and duplicate settlement prevention. The standard comic regression also passed. Chromium touch smoke (320×568) reached combat after reloading with four summons saved; physical iOS was not checked.
- The PCK remains ~88.3 MB before HTTP compression. The WebAssembly binary is unchanged. GitHub Pages publishes at /godot-play/ after CI.
