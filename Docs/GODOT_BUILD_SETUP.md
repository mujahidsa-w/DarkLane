# DARKLANE Godot Build Setup

## Engine

Use Godot 4.4.1 Standard for the initial project. The project uses GDScript and the Compatibility renderer as a conservative mobile starting point.

## Linux development and CI

No Windows installation is required. Use Godot's official Linux editor/export templates or a Linux cloud runner.

The GitHub Actions workflow downloads the Godot 4.4.1 Linux headless executable, imports the project, parses scripts, and runs a short startup smoke test. This is a project validation step, not a visual QA pass.

## Android

For Android exports, install the export templates matching the exact Godot version, Android SDK, build-tools, platform-tools, and a compatible JDK. Configure the Android SDK paths in Godot Editor export settings. First produce a Development APK and test it on a physical Android device before optimizing.

## iOS

Godot iOS export requires the export templates and an Xcode/macOS environment for the final build and signing. Keep iOS export separate from the Linux Android pipeline.

## Performance direction

- Begin with Compatibility renderer and conservative texture sizes.
- Use LODs, occlusion, baked lighting where appropriate, and mobile-friendly materials.
- Avoid assuming desktop rendering features are available or performant on phones.
- Profile frame time, memory, thermal behavior, and loading on real target devices.

## Verification boundary

A passing headless CI run proves that the project can be imported and started in headless mode. It does not prove the 3D world looks correct, the UI has been visually reviewed, or an Android/iOS package has been tested.
