# Super Bear Kart Adventure — Prototype for Muse

**Standalone game. Single-player only.** This is a fresh playable-prototype foundation, not a replacement for Muse's unrecovered project files.

## Current prototype
- Godot 4 project using the mobile-friendly GL Compatibility renderer.
- 3D oval race course with basic track collision, start/finish arch, scenery, directional light and real-time shadows.
- Controllable kart with acceleration, reverse, steering, braking, drifting and a release-triggered mini-turbo.
- Four AI-controlled rival karts following a waypoint loop.
- Three-lap race timer, speed display and finish state.
- Keyboard controls: W/Up accelerate, S/Down reverse, A/Left and D/Right steer, Space brake, Shift drift.

## Run
Open this folder in Godot 4.2 or later and run `main.tscn` (or press F6/F5).

## Important prototype limitations
This is deliberately a first playable graybox. Cars and track scenery are procedural primitives; there are no production vehicle models, polished animations, audio, menus, save progression, multiple disciplines, or final art yet. The kart collision and lap logic need playtesting and tuning. No Godot executable is installed in the build environment here, so this source has **not** been engine-run or build-verified.

## Direction to preserve
The finished game should combine multiple racing disciplines in one original single-player universe: kart/arcade, adventure, stunt, street/high-speed, circuit/time-trial, rally and off-road. It should support a broad age range through presentation and difficulty choices. It must not add online, split-screen, or local multiplayer.

## Next steps for Muse
1. Import and run the project in Godot 4; fix any parser/runtime issues and tune handling.
2. Replace primitive karts with original detailed vehicle models and add vehicle classes.
3. Build track themes, route shortcuts, hazards, weather, lighting and polished shadows/reflections.
4. Add AI difficulty, championship progression, garage/customization, unlocks and save data.
5. Add separate single-player disciplines (street, rally, circuit, stunt and off-road).
6. Optimize graphics settings for Android and Windows; produce signed APK and Windows build.
7. Merge/reuse any assets from the user's incoming Muse archive only after checking licenses, filenames and existing project history.
