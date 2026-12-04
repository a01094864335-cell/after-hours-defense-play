# Mobile touch and import optimization — 2026-12-04

Revision `mobile-input-size-20261204`, based on main `7e36643`.

- Board input previously discarded every ScreenTouch/ScreenDrag whose index was not zero. Track the active finger ID instead. Ignore extra fingers and clear on release/cancel; synthetic mouse copies remain ignored.
- Item-shop scroll body now passes touch input to its ScrollContainer. The decorative Control previously stopped swipes.
- Export-only limits: story art 1024 px, portraits/rank-5/bosses 512 px, combat art 768 px, UI 1536 px. Story compression quality 0.82. Original source images and animation-sheet dimensions are preserved.
- Game PCK: 88,313,100 → 68,589,872 bytes (22.3% reduction). Engine WASM remains unchanged. This is file size, not a measured network latency improvement.

## Checks

Nonzero-touch regression reproduced before fix. After fix: mouse and touch IDs 0, 7, 41 pass tap/drag merges. Shop swipe previously moved 0 px; now moves 120 px, with IDs 0 and 7. Roster/archive swipes remain functional. First-shift suite passed. All previous pack entries retained; every packed file MD5 validated.

WebKit mobile rendering checked at 390×844 and 390×690, device pixel ratio 3; timed touch identifier 7 swipes moved the item list. Physical iPhone Safari was not directly tested. Separate browser contexts and in-memory test saves preserve user progress.

`optimize-web-imports.py` is applied to a staging copy of the previously optimized web project. Run Godot headless editor `--import` before export; the script invalidates changed texture cache entries. Do not delete original source art or resize animation sheets.
