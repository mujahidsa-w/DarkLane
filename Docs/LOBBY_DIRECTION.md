# DARKLANE Lobby Vertical Slice

## Experience goal

The first screen should feel like arriving at a premium Gulf automotive meet, not opening a generic mobile game menu. The menu UI is only the navigation layer; the final lobby must be a real 3D Unreal scene.

## Art direction

- Setting: fictional Gulf coastal city at late golden hour transitioning into blue hour.
- Hero composition: one licensed, high-quality vehicle as the visual anchor, parked on a designed forecourt with a clear silhouette and readable reflections.
- Background: restrained skyline, palm silhouettes, road lighting, subtle signage, and distant traffic. Avoid clutter and repeated low-quality props.
- Materials: physically based paint, glass, rubber, asphalt, concrete, and brushed metal. Reflections must be validated on mobile hardware, not assumed from desktop screenshots.
- Palette: deep charcoal, warm orange accents, muted concrete, and controlled warm lighting.
- Camera: low three-quarter hero angle with a slow, optional camera drift. Keep UI safe areas clear on landscape phones.

## Navigation hierarchy

1. PLAY: enter the driving experience when a playable driving mode exists.
2. GARAGE: vehicle ownership and customization.
3. WORLD: open-world activities and locations.
4. SETTINGS: controls, graphics, audio, and accessibility.

The current C++ widget is a functional navigation shell only. Its buttons intentionally report that their underlying systems are not connected yet.

## Mobile constraints

- Landscape-first composition with touch targets designed for thumbs.
- Profile GPU, CPU, memory, and thermal behavior on representative Android and iOS devices.
- Use scalable lighting and reflection methods. Do not assume desktop Lumen/Nanite settings are suitable for mobile.
- Keep texture sizes, material complexity, transparency, and draw calls within measured budgets.

## Acceptance criteria

- The scene opens in Unreal Editor without missing assets.
- The hero vehicle and environment use documented, legally usable assets.
- UI remains legible across supported landscape aspect ratios and safe areas.
- All navigation buttons have real destinations before being represented as complete features.
- Genuine editor and running-game screenshots are captured and labeled with engine/device details.
- A packaged mobile build is tested on real devices before the milestone is marked complete.
