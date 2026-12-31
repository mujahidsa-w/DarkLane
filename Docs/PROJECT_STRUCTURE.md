# Unreal Project Structure

The repository now includes a source-first Unreal Engine project descriptor and a minimal C++ game module.

- `DarkLane.uproject`: Unreal project descriptor.
- `Source/DarkLane/`: runtime module and initial game mode.
- `Config/`: baseline project settings.
- `Docs/`: production plan, asset policy, and technical notes.

## Important compatibility note

The project descriptor intentionally leaves `EngineAssociation` empty so it can be associated with the Unreal Engine 5 installation available to the developer. The target files currently use UnrealBuildTool's UE 5.4 build/include-order settings. If the chosen installed engine is older or newer, regenerate project files and align the target settings with that exact engine version before compiling.

## Current limitations

This is a minimal C++ foundation, not a finished game. It has no authored lobby map, vehicle, UI, art assets, mobile package, or online services. Those require Unreal Editor validation and real device profiling.
