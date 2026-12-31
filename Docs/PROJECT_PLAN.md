# DARKLANE Production Plan

## Product definition

- Genre: open-world driving and lifestyle simulation.
- Setting: fictional Gulf-inspired city and surrounding roads/desert/coast.
- Engine: Unreal Engine 5.
- Targets: Android and iOS.
- First playable milestone: premium main lobby with a hero vehicle and working navigation.

## Milestone 0: project foundation

- [ ] Confirm engine minor version and source-control workflow.
- [ ] Create and open a valid Unreal project on a supported UE5 installation.
- [ ] Set Android/iOS target platforms and baseline mobile renderer.
- [ ] Establish naming conventions, folder layout, and asset register.
- [ ] Add automated checks for repository hygiene and configuration.

## Milestone 1: lobby vertical slice

- [ ] Define lobby art direction, camera composition, lighting, and visual hierarchy.
- [ ] Shortlist licensed environment, vehicle, and prop assets.
- [ ] Verify asset quality, license, UE compatibility, material setup, and mobile cost.
- [ ] Build the lobby scene and vehicle presentation in Unreal Editor.
- [ ] Implement first-pass UI navigation and touch interaction.
- [ ] Capture genuine editor and in-game screenshots.
- [ ] Profile on representative Android and iOS hardware.

## Milestone 2: driving prototype

- [ ] Implement vehicle movement and camera.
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
