# Super Bear Kart Adventure - Exact Design (Handoff Spec)

> Status: **Design/spec for implementation**. This is not a claim that the game is finished/built/tested.
> 
> Evidence basis (verified in this session):
> - Preserved prototype ZIP (`Super_Bear_Kart_Adventure_Prototype_for_Muse.zip`, 5 files) inspected locally.
> - Local Muse/EYI package (`EYI Package_12-31-2026_1798727343.zip` / `conversation.txt`) inspected for mentions. The export is noisy and contains many unrelated entries; only explicit Kart/Armyverse mentions below are treated as design evidence.
> - User-confirmed scope constraints (must be preserved): standalone public game, single-player only (AI opponents allowed), no multiplayer/online/split-screen, no fake completion claims, no unverified/uncleared assets.

## 1) Product identity (confirmed)
- **Name:** Super Bear Kart Adventure
- **Repo (intended/public):** `solo23cute/Super-Bear-Kart-Adventure` (not created/pushed from this environment)
- **Type:** Standalone game (NOT part of Super Bear Rush / not Puffle Rush / not Candy Rush)
- **Players:** **Single-player only**. AI opponents allowed.
- **Not allowed:** multiplayer, online races, split-screen, matchmaking, online-required leaderboards/services.
- **Platforms (target):** Windows + Android (Godot export). Web optional later only if scope-safe.

## 2) Confirmed Muse concept details (from EYI conversation export)
These are the clearest Kart-specific details found in the Muse export and should drive the design:
- ?Bears racing with a **puffle riding along**?? (cosmetic/passenger companion vibe; **not** Puffle Rush gameplay, **not** Candy Rush companions).
- ?**Three tracks from your Super Bear Rush worlds** - one on land, one on water, one where your ride changes from **car to boat to plane**??
- ?**drift boosts, honey items, missions, challenge coins**, the **Turbo Paw fast class**, and the **garage where you collect the different cars with honey you earn**.?
- ?The first version would have **eight racers and eight tracks**?? and ?first playable sample would be small - **four racers, three tracks**, one on land, one on water, one that transforms?? (concept/sample target; not built/verified here).
- Standalone game (separate repo/name), while borrowing familiar Bear Den/Super Bear Rush family flavor.

**Not confirmed by Muse export (TBD):** exact bear character names/models, exact track names, exact story, final UI layout, final audio, final stat numbers.

## 3) Core gameplay pillars (exact target)
1. **Kart racing** - circuit/lap races, placement, finish times.
2. **Adventure racing** - route/checkpoint-based races through themed worlds; exploration-lite path choices (single-player).
3. **Street racing** - city-road track variant (single-player only; traffic props/obstacles, no online).
4. **Off-road racing** - dirt/mud/forest traction changes.
5. **Stunt racing** - ramps/airtime/clean landings reward boost/score.
6. **Transform racing** - at least one track where vehicle mode changes **car -> boat -> plane** (scripted/triggered).

All modes are single-player vs AI or solo challenge/time/mission runs.

## 4) Playable roster (design target; assets TBD)
| Slot | Character | Role | Ability (starter target) | Status |
|---|---|---|---|---|
| 1 | Super Bear (name/skin TBD) | Balanced | Balanced speed/handling | TBD - confirm original asset/name |
| 2 | Bear Buddy (name/skin TBD) | Speed/Tech | Better boost or handling | TBD - confirm original asset/name |
| 3-4 (sample+) | TBD bears | Variant | Light stat differences | TBD |
| 5-8 (v1 target) | TBD | Variant | Unlockable roster | TBD concept only |

**Passenger:** optional puffle-riding-along visual slot (cosmetic). Must not copy Candy Rush companion systems; no multiplayer.

## 5) Vehicles / garage (exact starter spec)
Garage concept (Muse-confirmed): collect different cars with **honey earned**.

| Kart | Class | Speed | Handling | Boost | Off-road | Stunt | Unlock |
|---|---|---:|---:|---:|---:|---:|---|
| Bear Racer MK-I Red | Balanced | 78 | 72 | 65 | 60 | 70 | Default |
| Bear Racer MK-I Blue | Turbo Paw (fast class) | 84 | 64 | 72 | 55 | 66 | Honey unlock |
| Bear Racer MK-I Forest | Off-road | 72 | 74 | 62 | 82 | 68 | Honey unlock |
| Transform Kart (TBD) | Adventure/Transform | 76 | 70 | 68 | 70 | 74 | Mission/challenge unlock |

*Numbers are starter tuning targets only; verify in Godot playtests.*

## 6) Tracks / modes (exact starter plan)
### First playable sample (Muse concept, build target)
| # | Track | Mode | Theme | Laps/Type | Key feature | Status |
|---:|---|---|---|---|---|---|
| 1 | Bear Circuit | Circuit (land) | Forest stadium/asphalt | 3 laps | Drift turns, boost pads | Prototype base exists |
| 2 | Splashway Coast | Adventure/transform (water) | Coast/water route | 3 laps/checkpoints | Car/boat section + boost rings | To build |
| 3 | Sky Island Hop | Adventure/transform (air) | Canyon/sky islands | 2-3 laps/checkpoint | Ramp + car/plane transform + stunt boost | To build |

### V1 expansion tracks (target, not built)
| # | Track | Mode | Theme | Laps/Type | Key feature | Status |
|---:|---|---|---|---|---|---|
| 4 | Bear City Street | Street race | City streets | 3 laps | Tight corners, shortcuts, barriers | To build |
| 5 | Muddy Trail Run | Off-road | Forest/mud | 3 laps | Mud slowdown, bumps, logs | To build |
| 6 | Sky Ramp Park | Stunt | Stunt park | Score/2 laps | Big ramps, airtime scoring | To build |
| 7 | Honey Harbor Rally | Adventure race | Harbor/market roads | checkpoint run | Missions/pickups/branching route | To build |
| 8 | Bear Den Grand Prix | Circuit cup final | Mixed Bear Den theme | 3 laps | Cup finale, all mechanics | To build |

*Track names are working names for handoff (except Super Bear Kart Adventure title). Replace/confirm with Muse-original names when available.*

## 7) Race rules / systems (exact)
- **Lap/checkpoint system:** checkpoints must be hit in order; lap counts on valid lap gate crossing.
- **Placement:** rank by lap > checkpoint index > distance-to-next-checkpoint (or spline progress).
- **AI opponents:** 3-7 AI karts (prototype has 2). Single-player only.
- **Drift boost:** hold drift while turning; build meter; release for speed boost.
- **Honey items / pickups:** collectible honey + item pickups on track (single-player). Item effects must be fair/readable (speed boost, shield, honey magnet etc. as implemented/approved).
- **Stunts:** ramps give airtime; clean landing = boost + stunt score.
- **Transform sections:** marked gates switch vehicle mode (car/boat/plane) with tuned handling.
- **Missions/challenges:** per-track goals (finish top 3, collect honey, hit stunt score, time target). Rewards = honey/coins/challenge coins.
- **Collision:** solid barriers/obstacles; off-road slows; water/void resets to last checkpoint.
- **Win/lose/results:** placement, time, best lap, honey earned, mission/challenge completion; Retry/Next/Track Select.

## 8) Controls (Godot Input Map)
- Steer: `ui_left` / `ui_right` (A/D, arrows)
- Accelerate: `ui_up` (W/Up)
- Brake/Reverse: `ui_down` (S/Down)
- Drift/Boost: `ui_accept` (Space) ? hold to drift, release for boost
- Pause: `ui_cancel` (Esc)
- Confirm/UI: `ui_accept` (Enter/Space)
- Mobile (later): on-screen steer/accel/brake/drift/pause buttons.

## 9) UI / screens (exact)
- **Main Menu:** Start Race, Track Select, Garage/Karts, Missions/Challenges, Settings, Quit (desktop). Art ref: `assets/ui/main_menu.png`
- **Track Select:** track cards (name/mode/difficulty/laps/transform icon), preview, Back/Select. Art ref: `assets/ui/track_select.png`
- **Garage:** kart preview, stats bars, paint/skin select, honey balance, unlock/confirm. Art ref: `assets/ui/garage.png`
- **HUD:** lap, place, speed, boost/drift state, honey, mission objective, timer (minimap later). Art ref: `assets/ui/hud_mockup.png`
- **Pause Menu:** Resume, Restart, Settings, Quit to Menu. Art ref: `assets/ui/pause_menu.png`
- **Results:** placement, time, best lap, honey/challenge rewards, mission status, Retry/Next/Back.

## 10) Art/audio direction (handoff)
- **Style:** realistic-style vehicle/material feel (paint, metal, rubber, asphalt/dirt/water), but readable and kid-friendly (no gore). Bear Den/Super Bear family branding.
- **Concept art (generated handoff references, not final 3D/Muse originals):** `assets/cars/bear_kart_red|blue|green.png+jpg`, `assets/ui/main_menu.png`, `assets/ui/track_select.png`, `assets/ui/garage.png`, `assets/ui/pause_menu.png`, `assets/ui/hud_mockup.png`, `assets/ui/title_logo.png`.
- **Audio (TBD):** engine, drift, boost, splash/flight transform, collision, checkpoint, lap, UI, music. Only import with known license/source recorded in `docs/SOURCE_ASSET_MANIFEST.md`.

## 11) Save/progression (starter, local only)
- Local save only: unlocked tracks/karts, selected kart, honey balance, mission/challenge completion, best times/settings.
- No accounts, no cloud requirement, no online services.

## 12) Technical plan (Godot 4.2+)
- Keep prototype as base: `prototype/` + `scripts/kart.gd`, `scripts/main.gd`, `scenes/main.tscn`.
- Add next: `RaceManager` (laps/checkpoints/place), AI path following, track scenes, transform triggers, pickup/mission system, garage/save UI, audio.
- Keep one codebase; no duplicate race systems.

## 13) Build/release rules
- Smoke-test in Godot editor first (race flow, AI, pause, checkpoints, restart).
- Export Windows debug/release, Android debug then signed release.
- **Do not publish to Bear Den Store as official APK** until tested + signed + approved.
- Bear Den Store listing draft remains `official_apk:false` (`docs/bear-den-store-listing.json`).

## 14) Out of scope (explicit)
- Multiplayer/online/split-screen.
- Copying Super Bear Rush gameplay systems into this game.
- Unverified/uncleared assets or invented ?Muse original? claims.
- Fake "complete/built/tested/published" claims.

## 15) Source notes / traceability
- Prototype source: `Super_Bear_Kart_Adventure_Prototype_for_Muse.zip` (local, verified).
- Muse/EYI export inspected: `EYI Package_12-31-2026_1798727343.zip` (local). Useful Kart mentions found around exported lines ~14577-14646 (standalone name/repo intent, puffle passenger, 3 transform tracks, drift boosts/honey items/missions/challenge coins/Turbo Paw/garage, sample 4 racers/3 tracks; v1 concept 8 racers/8 tracks).
- Asset/source tracking: see `docs/SOURCE_ASSET_MANIFEST.md`.
