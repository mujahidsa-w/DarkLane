# Godot Project Structure

DARKLANE is a Godot 4.4.1 project using GDScript and the Compatibility renderer as the initial mobile baseline.

- `project.godot`: Godot project descriptor and renderer/display settings.
- `Scenes/`: Godot scenes, beginning with `MainMenu.tscn`.
- `Scripts/`: GDScript logic, beginning with `MainMenu.gd`.
- `Assets/`: imported models, textures, materials, audio, and other game assets.
- `Docs/`: production roadmap, lobby direction, asset sourcing policy, and evidence standards.
- `.github/workflows/`: Linux-based Godot import and startup validation.
- `.gitattributes`: Git LFS rules for large binary art and media sources.

## Current implementation

The main scene loads a responsive menu shell built in GDScript. The ENTER WORLD and GARAGE buttons currently display a notice because their gameplay systems are not implemented. The interface has passed a Godot 4.4.1 headless import and startup smoke test in GitHub Actions.

## Current limitations

There is no authored 3D lobby, final vehicle, traffic system, driving physics, multiplayer, mobile package, or verified in-engine screenshot. Headless CI validates project parsing and startup only; it does not prove visual quality or device performance.
