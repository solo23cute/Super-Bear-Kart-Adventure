# Super Bear Kart Adventure (starter project)

Standalone single-player kart racing/adventure game (no multiplayer). 
This package was assembled from the verified Muse prototype plus a starter project structure, UI/art placeholders, and a handoff summary.

## Confirmed scope (from Muse/user context)
- Separate game/repo (NOT part of Super Bear Rush).
- Single-player only; AI opponents allowed.
- Kart racing + adventure racing + street racing + off-road + stunts + circuit racing.
- No multiplayer/online/split-screen.
- Preserve original project decisions/assets; do not invent replacement lore.

## What's included
- `prototype/` - original 5-file Godot prototype (verified source).
- `scenes/` and `scripts/` - starter Godot 4 project files expanded from prototype.
- `assets/ui/` - realistic-style UI/pause/menu assets (SVG/PNG).
- `assets/cars/` - realistic-style kart concept art (SVG/PNG) for Muse handoff.
- `docs/MUSE_HANDOFF_SUMMARY.md` - what was done / what remains.

## Run (prototype/starter)
1. Open in Godot 4.2+.
2. Run `scenes/main.tscn` (or `prototype/main.tscn`).
3. Controls: Arrow keys/WASD drive, Space drift/boost.

## Next dev steps
- Create GitHub repo `solo23cute/Super-Bear-Kart-Adventure` and push this package.
- Replace concept art with final in-game 3D models/textures.
- Add tracks (street/off-road/stunt/circuit), AI tuning, adventure hub/checkpoints.
- Add menus/settings/save, Android/Windows exports, Bear Den Store listing.
