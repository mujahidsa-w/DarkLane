# DARKLANE Linux Build Path

DARKLANE uses Godot 4.4.1. Windows is not required for project development or the current GitHub Actions validation workflow.

The current workflow runs on GitHub-hosted Ubuntu, downloads the Godot 4.4.1 Linux headless executable, imports the project, parses GDScript, and performs a startup smoke test.

See [GODOT_BUILD_SETUP.md](GODOT_BUILD_SETUP.md) for Android export requirements and the separate macOS/Xcode requirement for final iOS signing.

A successful headless run does not prove visual quality or device performance. Genuine visual verification still requires running the project with a display and reviewing it on target devices.
