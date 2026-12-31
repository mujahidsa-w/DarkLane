# DARKLANE Linux Build Path

## Why Linux

A Windows installation is not mandatory for Unreal project development. Unreal Engine supports Linux editor and C++ workflows. DARKLANE can use a Linux x64 cloud machine for editor compilation and Android development.

## Required cloud environment

- Linux x64, preferably Ubuntu 22.04 or a distribution supported by the selected UE 5.8 release.
- Unreal Engine 5.8 Linux installed build, or a source build if an installed build is unavailable.
- Git and Git LFS.
- Adequate disk space for the engine, project, shader/Derived Data Cache, and build outputs.
- A compatible Vulkan-capable GPU for interactive editor use and trustworthy rendered screenshots. Headless compilation alone does not prove visual quality.
- For a GitHub self-hosted runner, the machine must remain online and be registered with this repository. GitHub's hosted Ubuntu runners do not include Unreal Engine 5.8 by default.

## Build verification sequence

1. Confirm the engine version is exactly 5.8.
2. Clone the repository and fetch all Git LFS objects.
3. Compile the `DarkLaneEditor` target with the engine's Linux build tooling.
4. Run the editor or commandlet against `DarkLane.uproject`.
5. Verify the startup map, GameMode, and native lobby widget.
6. Save logs and genuine screenshots as workflow artifacts.
7. Only after these steps pass, mark the project as compiled or visually verified.

## Android

Android packaging can be performed from a correctly configured Linux Unreal environment. Install the SDK, NDK, and JDK versions required by UE 5.8, then validate Turnkey and package a Development build before optimizing or signing a release build.

## iOS

A signed iOS build still requires macOS, Xcode, Apple signing credentials, and provisioning. A Linux runner cannot replace that final Apple toolchain. Keep iOS packaging as a separate Mac-based pipeline.

## Important access boundary

GitHub Actions does not provide a persistent Unreal Engine installation simply because a repository is connected. A self-hosted runner requires an actual machine that the repository owner can access and register. Do not claim that a build, editor launch, mobile package, or screenshot exists until the relevant runner has completed it.