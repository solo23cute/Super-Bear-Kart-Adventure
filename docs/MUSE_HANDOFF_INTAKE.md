# Muse handoff — Super Bear Kart Adventure

## Handoff status
This handoff contains the uploaded Godot prototype source and an intake audit. It is not a finished game and is not a recovered copy of any missing production project.

## Product direction stated in the source README
Preserve an original, standalone, single-player racing universe spanning:
- kart / arcade racing
- adventure
- stunt
- street / high-speed
- circuit / time trial
- rally
- off-road

Support a broad age range through presentation and difficulty choices. Do not add online, split-screen or local multiplayer.

## Included project
Open `Super_Bear_Kart_Adventure_Prototype/project.godot` in Godot 4.2 or later. Run `main.tscn` (F6/F5).

Controls described by the source README:
- W / Up: accelerate
- S / Down: reverse
- A / Left and D / Right: steer
- Space: brake
- Shift: drift; release to trigger mini-turbo

## First actions requested of Muse
1. Import the project in Godot 4 and resolve parser/import issues.
2. Test player start alignment, AI waypoint acquisition, countdown lock, checkpoint ordering and lap counting. See `INTAKE_AUDIT.md`.
3. Tune handling, braking, steering, drifting and boost using repeatable test runs.
4. Replace primitive kart geometry with original, licensed vehicle models and create vehicle classes.
5. Develop original track themes, shortcuts, hazards, weather, lighting and polished visual effects.
6. Add AI difficulty, championship progression, garage/customization, unlocks and save data.
7. Implement distinct single-player street, rally, circuit, stunt and off-road disciplines.
8. Optimize for Android and Windows; build and test platform releases.
9. Only merge any later-provided Muse archive after checking its project history, licenses, file collisions and asset provenance.

## Important constraints
- Keep this project single-player only.
- Do not represent procedural placeholder geometry as final art.
- Do not claim Android/Windows builds or engine tests have passed until they are actually run.
- The source archive contains no production art/audio/model assets.
- The original README explicitly says this is a first playable graybox and has not been engine-run/build-verified.

## Package contents
- `Super_Bear_Kart_Adventure_Prototype/` — original project source, unchanged, plus intake audit.
- `MUSE_HANDOFF.md` — this document.

## Expanded Muse portfolio-wide review (important)
Before building new systems or assets, perform a **portfolio-wide discovery pass** across every Muse project, workspace, prior deliverable, asset collection, and reusable component that is actually accessible in the current Muse environment—not only the files in this handoff.

Treat accessible Muse work as a potential source library for this game:
1. Inventory all accessible projects and deliverables. Record each project's name, purpose, engine/toolchain, status, and where its files/assets live.
2. Inspect the contents, not just project titles. Identify reusable gameplay systems, vehicle/controller code, camera systems, AI, racing logic, UI, menus, progression/save systems, shaders, VFX, audio, 3D models, textures, animations, track/environment pieces, tools, and documentation.
3. Build a reuse matrix showing each candidate, its source project, what it does, compatibility, license/ownership/provenance if known, dependencies, and whether it is recommended for Super Bear Kart Adventure.
4. Reuse and adapt **all relevant, compatible, permitted work** that improves this game. Do not limit the review to racing projects if another Muse project contains a useful general-purpose system or asset.
5. Do not blindly dump or merge every file from every project. Exclude unrelated, duplicate, broken, obsolete, incompatible, or rights-unclear material. Keep unrelated projects intact.
6. Resolve naming collisions and dependency/version conflicts deliberately. Preserve source attribution and a manifest mapping every imported item to its original project and path. Never overwrite the prototype or another source project without a backup.
7. If Muse cannot access a project or asset, list it as inaccessible and request that it be attached or connected. Never claim to have reviewed projects that were not actually accessible.
8. Present the inventory and reuse plan first, then implement the highest-value compatible pieces in staged, testable increments. Keep a changelog and report what was reused, adapted, rejected, or still needs permission.
9. Check licenses and provenance before importing or redistributing any code, art, audio, fonts, models, or other assets. If rights are unknown, quarantine the item pending confirmation rather than treating it as cleared.
10. Preserve the game's stated direction and constraints: original IP, standalone single-player experience, broad age range through presentation/difficulty options, and no online, split-screen, or local multiplayer.

**Expected deliverables from this review:** a Muse portfolio inventory, a reuse/compatibility matrix, an imported-assets manifest with provenance, a conflict/permission report, and an implementation plan. If Muse's environment does not expose a global project library or prior-project history, explicitly say so and identify the supported way to provide those projects.
