# DARKLANE

**OWN THE STREETS.**

DARKLANE is a Gulf-inspired open-world driving game in development for **Android and iOS**, built with **Godot 4**.

## Current status

The repository is being migrated from an Unreal Engine scaffold to Godot 4. The first Godot milestone is a responsive main-menu shell and a Linux-based automated project validation workflow.

This is not yet a playable driving game. There is no completed 3D world, vehicle physics, multiplayer, or mobile release build. GitHub Actions validates and launches the Godot project headlessly; it does not prove visual quality on a real phone.

## Creative direction

- A distinctive, believable Gulf-inspired open world.
- Convincing vehicle handling, drifting, street races, and customization.
- Premium art direction, not generic low-poly placeholder visuals.
- Mobile-first controls and performance budgets.
- A polished lobby and garage before expanding the world.

## Development principles

1. Prioritize quality and coherent art direction over rushing content.
2. Use licensed assets and record their source and license.
3. Profile on representative Android devices early.
4. Keep the renderer and feature set compatible with mobile targets.
5. Report only verified builds and genuine screenshots.

## Project structure

- `Scenes/` - Godot scenes.
- `Scripts/` - GDScript gameplay and UI logic.
- `Assets/` - imported art, audio, and environment assets.
- `Docs/` - roadmap, setup, and production notes.

## Documentation

- [Godot build setup](Docs/GODOT_BUILD_SETUP.md)
- [Production roadmap](Docs/PROJECT_PLAN.md)
- [Asset sourcing policy](Docs/ASSET_POLICY.md)
- [Asset register](Docs/ASSET_REGISTER.md)

## Engine

The project targets Godot 4.4.1 and starts with the Compatibility renderer to establish a mobile-friendly baseline. Renderer decisions may change only after profiling the actual target devices.
