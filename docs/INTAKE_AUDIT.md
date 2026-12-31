# Super Bear Kart Adventure — intake audit

## Source received
`Super_Bear_Kart_Adventure_Prototype_for_Muse.zip`

## Inventory
- `project.godot` — Godot 4.2+ project configuration; GL Compatibility renderer.
- `main.tscn` — main Node3D scene running `scripts/main.gd`.
- `scripts/main.gd` — procedural oval track, scenery, five racers, camera, HUD, countdown and lap/finish logic.
- `scripts/kart.gd` — CharacterBody3D kart controller, procedural kart visuals, player input, AI waypoint steering, drift and mini-turbo.
- `README.md` — prototype scope, run instructions, limitations and proposed Muse roadmap.

## Scope and limitations confirmed from the uploaded README/source
This is a fresh playable-prototype foundation, not recovered production project files. It is described as a standalone, single-player prototype. It does not contain production vehicle models, final artwork, audio, menus, save progression, multiple disciplines or polished animations. The README says the source has not been run or build-verified in Godot because the engine was not available in its original build environment.

## Static review observations (not engine-verified)
1. The kart controller is declared with `class_name SBKAKart` in `scripts/kart.gd`; the main script instantiates `SBKAKart.new()`. Confirm Godot's global class scan resolves this cleanly on a fresh import. If not, add an explicit preload.
2. The player and AI starting positions are placed near the south side of the oval, but the initial yaw is `0` (forward is -Z). The track tangent at the south point is approximately +X. Playtest start alignment and correct the start pose if karts drive off the road.
3. The AI waypoint list begins at the +X side of the oval while AI karts spawn near the south side. Test waypoint acquisition, steering and race direction.
4. Lap counting is based on changes in angular checkpoint index, with a lap increment only on checkpoint 11 -> 0. Verify the actual direction of travel and ensure a complete circuit increments exactly once.
5. `race_started` gates the race timer/checkpoints, but the kart controllers themselves are not gated by the countdown. Verify whether racers can move before GO and add a start lock if needed.
6. Track collision is assembled from many oriented box bodies. Test for gaps, snagging and stable handling at speed.

These are review flags, not confirmed runtime failures. No source code was modified in this intake package.

## Asset review
The uploaded ZIP contains no image, audio, model, font or texture assets. Kart bodies, wheels, track and trees are generated procedurally in GDScript. Do not add unrelated artwork from other projects.

## Verification status
- ZIP opened and all 5 entries extracted successfully.
- Source files reviewed as text.
- Godot editor/runtime build and gameplay tests: NOT RUN in this environment.
- No APK or Windows executable produced.
