# Unreal Project Structure

The repository contains an initial source-first Unreal Engine project descriptor, a minimal C++ runtime module, and a native C++ lobby navigation shell.

- `DarkLane.uproject`: Unreal project descriptor.
- `Source/DarkLane/`: runtime module, initial game mode, local player controller, and native lobby widget.
- `Config/`: baseline engine, game, input, Android, and iOS settings.
- `Docs/`: production roadmap, lobby direction, asset sourcing policy, and evidence standards.
- `.github/workflows/`: repository scaffold validation.

## Current lobby implementation

The local player controller creates a native UMG menu at runtime. The current menu has PLAY, GARAGE, WORLD, and SETTINGS buttons. These are navigation placeholders; each reports that its gameplay system is not implemented. The widget is not yet visually validated in Unreal Editor.

## Engine compatibility

The project descriptor intentionally leaves `EngineAssociation` empty so it can be associated with the Unreal Engine 5 installation available to the developer. The target files currently use UnrealBuildTool's UE 5.4 build/include-order settings. If the chosen installed engine is older or newer, regenerate project files and align the target settings with that exact engine version before compiling.

## Current limitations

There is no authored 3D lobby map, final vehicle, final UI art, traffic system, driving physics, multiplayer, mobile package, or verified in-engine screenshot. The source has not yet been compiled in an Unreal Engine environment. The GitHub validation workflow checks repository structure and project descriptor validity; it does not compile Unreal C++.
