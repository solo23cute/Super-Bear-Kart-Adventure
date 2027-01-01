# Super Bear Kart Adventure

Standalone single-player kart racing/adventure game. AI opponents are allowed. Multiplayer, online races and split-screen are out of scope.

## Current playable prototype

The default Godot project opens the procedural Grand Prix prototype in `scenes/main.tscn`. It builds an oval circuit, player kart, four AI racers, follow camera, countdown, HUD, checkpoints, three-lap finish flow, drift and mini-turbo from source.

## Run locally

1. Install Godot 4.3 or newer (4.x).
2. Import this repository's `project.godot`.
3. Run the project and allow the first asset import to finish.

Controls: W/Up accelerate; S/Down reverse; A/Left and D/Right steer; Space brake; Shift drift (release for mini-turbo); Esc quits the prototype.

## Verification

GitHub Actions performs a clean headless editor import and starts the default scene for a short smoke run. This checks project parsing and startup, not full interactive gameplay or Android/Windows export readiness. Real-device and desktop playtests remain required before a public release.

## Production work remaining

The prototype is a foundation, not a finished commercial game. Next milestones: real kart/character models, multiple track disciplines, garage and track selection, settings, save/progression, audio, mobile controls, optimized Android/Windows exports and hands-on playtesting. Existing concept art and the original prototype are retained.
