# DARKLANE Production Plan

## Product definition

- Genre: open-world driving and lifestyle simulation.
- Setting: fictional Gulf-inspired city with urban districts, highways, desert roads, and coastline.
- Engine: Godot 4.4.1.
- Targets: Android and iOS.
- Initial milestone: responsive premium main-menu shell, followed by a real 3D garage/lobby scene and a drivable hero vehicle.

## Verified current status

- [x] Independent public GitHub repository established.
- [x] Godot 4.4.1 project descriptor created.
- [x] Main menu scene and GDScript UI shell created.
- [x] Compatibility renderer selected as the initial mobile baseline.
- [x] GitHub Actions migrated to Godot validation on Ubuntu.
- [x] CI successfully downloaded Godot, imported the project, parsed scripts, and completed a headless startup smoke test (run 47).
- [ ] Visual review of the main menu in the Godot editor.
- [ ] Real 3D garage/lobby environment and hero vehicle.
- [ ] Vehicle controller, suspension, wheel physics, and drift handling.
- [ ] City blockout, traffic, pedestrians, and world streaming.
- [ ] Android Development APK and physical-device performance test.
- [ ] iOS export and signing through macOS/Xcode.

## Milestone 1: lobby foundation

1. Review the current menu visually at phone and tablet aspect ratios.
2. Build the 3D lobby/garage as a separate scene with a controlled camera and lighting.
3. Integrate one properly licensed, high-quality hero vehicle.
4. Add functional navigation between Lobby, Garage, World, and Settings.
5. Establish touch input and mobile-safe UI scaling.

## Milestone 2: driving prototype

1. Implement a vehicle controller with acceleration, braking, steering, handbrake, and reverse.
2. Tune suspension, tire grip, traction loss, and drift recovery.
3. Add a small test track and measurable handling/debug overlays.
4. Profile on a representative Android phone before expanding the map.

## Milestone 3: first world district

1. Build one polished, compact Gulf-inspired district.
2. Add road layout, collision, signs, street props, and environmental audio.
3. Add traffic and pedestrian systems with strict mobile performance budgets.
4. Expand only after stable frame time and memory use are measured.

## Asset policy

Do not import Unreal-only marketplace packages into Godot as if they were directly compatible. Prefer licensed glTF/GLB, FBX, or source assets that can be legally exported and converted. Review topology, materials, textures, scale, collisions, animation, and mobile cost before accepting any asset.

## Evidence rules

A passing headless CI run confirms project parsing and startup only. Do not claim editor visual review, 3D scene completion, device performance, or a mobile package until each has been tested and documented.
