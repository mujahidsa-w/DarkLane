# DARKLANE Production Plan

## Product definition

- Genre: open-world driving and lifestyle simulation.
- Setting: fictional Gulf-inspired city and surrounding roads/desert/coast.
- Engine: Unreal Engine 5 (minor version still to be confirmed against the actual build environment).
- Targets: Android and iOS.
- First playable milestone: premium main lobby with a hero vehicle and working navigation.

## Current verified status

- [x] Public Git repository initialized independently.
- [x] Unreal project descriptor and C++ runtime module added.
- [x] Initial GameMode and local PlayerController source added.
- [x] Native UMG lobby navigation shell added with PLAY, GARAGE, WORLD, and SETTINGS placeholders.
- [x] Initial Android/iOS package configuration added. These settings still require validation in the selected UE5 version and on real devices.
- [x] Git LFS rules added for Unreal and common binary art assets.
- [x] Asset register, sourcing policy, and screenshot evidence policy added.
- [x] GitHub Actions scaffold validation completed successfully for the source/UI scaffold. This checks repository structure and descriptor validity, not Unreal C++ compilation.

**Not yet verified:** opening the project in Unreal Editor, compiling C++, rendering the widget, packaging for Android/iOS, or capturing real editor/game screenshots.

## Milestone 0: project foundation

- [ ] Confirm exact installed UE5 minor version and source-control workflow.
- [ ] Open the project in that UE5 installation and compile the C++ module.
- [x] Add initial Android/iOS identifiers and baseline platform settings.
- [x] Establish naming conventions, folder layout, and asset register.
- [x] Add automated repository and project-descriptor checks.

## Milestone 1: lobby vertical slice

- [x] Define initial lobby art direction, camera composition, and visual hierarchy.
- [x] Research a shortlist of potential environment and vehicle assets. No asset is approved or acquired yet.
- [ ] Verify selected assets' license, UE compatibility, material setup, and mobile cost.
- [ ] Build the real 3D lobby scene and hero-vehicle presentation in Unreal Editor.
- [x] Add first-pass native UI navigation source and touch-sized controls. Editor validation is pending.
- [ ] Capture genuine editor and in-game screenshots.
- [ ] Profile on representative Android and iOS hardware.

## Milestone 2: driving prototype

- [ ] Implement vehicle movement and camera using a validated vehicle asset and Chaos Vehicles setup.
- [ ] Tune steering, braking, handbrake, traction, and drift response.
- [ ] Add mobile control layout and accessibility options.
- [ ] Create a compact test road and measurable handling tests.

## Milestone 3: world prototype

- [ ] Block out a distinctive Gulf-inspired district.
- [ ] Add traffic, pedestrians, collision, and navigation tests.
- [ ] Establish streaming, LOD, lighting, and memory budgets.

## Milestone 4: progression and online foundations

- [ ] Define garage, vehicle ownership, customization, and progression data.
- [ ] Evaluate online architecture only after the offline driving loop is stable.
- [ ] Threat-model accounts, persistence, and player-generated content.

## Definition of done for every milestone

A milestone is complete only when its source changes are committed, the relevant project opens/builds in the intended environment, tests are recorded, known limitations are listed, and screenshots are captured from the actual editor or running game. Concept art and mockups must never be presented as gameplay evidence.
