# DARKLANE Lobby Vertical Slice

## Experience goal

The first screen should feel like arriving at a premium Gulf automotive meet, not opening a generic mobile game menu. The menu UI is only the navigation layer; the final lobby must be a real-time 3D Godot scene.

## Art direction

- Setting: fictional Gulf coastal city at late golden hour transitioning into blue hour.
- Hero composition: one licensed, high-quality vehicle as the visual anchor, parked on a designed forecourt with a clear silhouette and readable reflections.
- Background: restrained skyline, palm silhouettes, road lighting, subtle signage, and distant traffic. Avoid clutter and repeated low-quality props.
- Materials: physically based paint, glass, rubber, asphalt, concrete, and brushed metal. Validate reflections and material cost on mobile hardware.
- Palette: deep charcoal, warm orange accents, muted concrete, and controlled warm lighting.
- Camera: low three-quarter hero angle with a slow, optional camera drift. Keep UI safe areas clear on landscape phones.

## Navigation hierarchy

1. PLAY: enter the driving experience when a playable driving mode exists.
2. GARAGE: vehicle ownership and customization.
3. WORLD: open-world activities and locations.
4. SETTINGS: controls, graphics, audio, and accessibility.

The current GDScript menu is an early navigation shell. Its buttons show a message because the underlying gameplay systems are not implemented yet.

## Godot and mobile constraints

- Use Godot 4.4.1 and start with the Compatibility renderer.
- Landscape-first composition with touch targets designed for thumbs.
- Profile GPU, CPU, memory, and thermal behavior on representative Android devices.
- Use texture compression, LODs, occlusion, sensible material counts, and baked lighting where appropriate.
- Do not promise desktop-grade reflections or post-processing on phones without measured proof.

## Milestone acceptance

The lobby milestone is complete only when a real 3D scene, hero vehicle, lighting, camera, functional navigation, and mobile performance evidence exist. A menu mockup alone does not satisfy this milestone.
