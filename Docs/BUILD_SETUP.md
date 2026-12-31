# DARKLANE Build Setup

## 1. Confirm the engine version

The repository is a UE5 source scaffold. Before compiling, choose one installed Unreal Engine 5 minor version and use it consistently for the editor, project files, plugins, and packaging toolchains.

The C++ target files currently use UE 5.4 build/include-order settings. If using another minor version, regenerate project files and align those target settings with the installed engine before compiling.

## 2. Open and compile the project

1. Install the selected Unreal Engine version and its C++ development components.
2. Clone this repository with Git LFS installed and enabled.
3. Open `DarkLane.uproject` in Unreal Editor.
4. Allow Unreal to associate the project with the installed engine and generate project files if prompted.
5. Build the `DarkLaneEditor` target in the generated IDE solution.
6. Open the project and confirm the default entry map loads and the native lobby UI appears in Play In Editor.
7. Record the exact engine version and any compiler warnings/errors in the project issue tracker.

Do not treat the source scaffold as compiled until this has succeeded in the actual Unreal toolchain.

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
