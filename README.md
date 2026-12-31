# DARKLANE

**OWN THE STREETS.**

DARKLANE is an open-world, Gulf-inspired driving game in development for **Unreal Engine 5**, targeting **Android and iOS**.

## Current repository status

The repository now contains an initial Unreal project descriptor, a minimal C++ runtime module, a native lobby navigation UI shell, baseline Android/iOS configuration, Git LFS rules for Unreal binaries, production documentation, and a GitHub Actions scaffold-validation workflow.

**Important:** this is a source scaffold, not yet a verified playable build. It does not contain a completed lobby map, vehicle assets, final UI, packaged Android/iOS builds, or genuine in-engine screenshots. The C++ project has not yet been compiled in Unreal Editor. GitHub Actions currently validates the descriptor and required source/config files; it is not an Unreal build runner.

## Creative direction

- A believable Gulf-inspired open world with a distinctive sense of place.
- Realistic-feeling cars, handling, drifting, street races, and vehicle customization.
- Premium, deliberately art-directed presentation rather than generic AI-looking environments.
- Mobile-first controls and performance budgets for Android and iOS.
- A polished, unusual main lobby as the first production milestone.

## Production principles

1. Use properly licensed, high-quality assets and record their source and license before integration.
2. Validate every asset in Unreal Engine 5 and test mobile performance before expanding its use.
3. Keep source files, configuration, and documentation versioned. Do not commit generated build output or derived caches.
4. Report only verified progress. Screenshots must come from the actual editor or running game.
5. Protect unrelated repositories. DARKLANE is developed independently.

## First milestone: lobby foundation

1. Verify the UE 5.8 build environment and mobile rendering baseline.
2. Select and validate lobby environment and hero-vehicle assets.
3. Establish the project structure, input/UI framework, lighting, and mobile scalability settings.
4. Build and test the first real lobby scene on target devices.

## Documentation

- [Production roadmap](Docs/PROJECT_PLAN.md)
- [Build setup](Docs/BUILD_SETUP.md)
- [Linux cloud build path](Docs/LINUX_BUILD_PATH.md)
- [Project structure](Docs/PROJECT_STRUCTURE.md)
- [Lobby direction](Docs/LOBBY_DIRECTION.md)
- [Asset sourcing policy](Docs/ASSET_POLICY.md)
- [Asset register](Docs/ASSET_REGISTER.md)
- [Researched asset candidates](Docs/ASSET_CANDIDATES.md)
- [Screenshot evidence standard](Docs/SCREENSHOT_EVIDENCE.md)

## Engine compatibility

The project targets Unreal Engine 5.8. The target files pin BuildSettingsVersion.V7 and EngineIncludeOrderVersion.Unreal5_8; keep the installed editor and build tools on this version unless the project is deliberately upgraded.
