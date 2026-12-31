# DARKLANE Build Setup

## 1. Confirm the engine version

The project is pinned to Unreal Engine 5.8. Both C++ targets use BuildSettingsVersion.V7 and EngineIncludeOrderVersion.Unreal5_8. Install UE 5.8 for the first compile; if upgrading later, update the project association and both target files together.

## 2. Linux-first editor build path

Windows is not a project requirement. Unreal Engine supports Linux development, so the preferred route for this project is a Linux cloud machine or a Linux self-hosted GitHub Actions runner with the matching UE 5.8 Linux installation.

1. Provision a Linux x64 machine with UE 5.8 installed, the engine's bundled toolchain/dependencies, Git, and Git LFS.
2. Clone this repository with Git LFS enabled.
3. Generate project files if needed, then compile the editor target using the engine's Linux build scripts (the exact command must match the installed UE 5.8 build).
4. Launch the project with `Engine/Binaries/Linux/UnrealEditor` and verify the entry map and native lobby UI.
5. Capture screenshots from the real editor or running build and record compiler output.

Epic's Linux documentation describes both precompiled installed builds and source builds. A source build is substantially heavier and should not be the first choice for a cloud CI machine.

Do not treat the source scaffold as compiled until this has succeeded in the actual Unreal toolchain. See [Linux build path](LINUX_BUILD_PATH.md) for runner requirements and limitations.

## 3. Android

Android packaging requires the SDK, NDK, and JDK versions compatible with the selected Unreal Engine release. Prefer Unreal's Turnkey setup where supported, then verify the SDK status from the editor's Android SDK management page.

Official references:
- [Automated Android SDK, NDK, and JDK Setup](https://dev.epicgames.com/documentation/unreal-engine/automated-android-sdk-ndk-and-jdk-setup-in-unreal-engine)
- [Manual Android SDK Setup](https://dev.epicgames.com/documentation/unreal-engine/manual-android-sdk-setup-with-android-studio-for-unreal-engine)

## 4. iOS

A signed C++ iOS build requires a Mac with Xcode, an Apple development identity, and valid signing/provisioning configuration. A Windows-only GitHub runner is not sufficient for this part of the pipeline. Plan a Mac build environment before promising an installable iOS build.

Official references:
- [iOS Quick Start Guide](https://dev.epicgames.com/documentation/unreal-engine/ios-ipados-tvos-quick-start-guide-for-unreal-engine)
- [iOS Development Requirements](https://dev.epicgames.com/documentation/unreal-engine/ios-ipados-and-tvos-development-requirements-for-unreal-engine)

## 5. Mobile validation

- Test on real Android and iOS devices, not only desktop preview.
- Record device model, OS version, engine version, renderer, resolution, frame rate, memory use, and thermal behavior.
- Verify touch input, safe areas, aspect ratios, suspend/resume, and low-memory behavior.
- Do not enable desktop-only rendering features without confirming mobile support and measured performance.

## 6. Current blocker

No Unreal Editor or compiler has been run against this repository in this session. No Android or iOS package has been produced. The GitHub Actions workflow validates repository files and settings only; it does not build Unreal Engine.
