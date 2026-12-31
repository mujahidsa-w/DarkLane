# Asset Sourcing and Quality Policy

DARKLANE will use high-quality, production-ready assets where practical. No asset is approved merely because its thumbnail looks good.

## Required checks before integration

1. **Provenance:** record the exact marketplace/product page and creator.
2. **License:** record the license type, permitted platforms, redistribution limits, attribution requirements, and acquisition status.
3. **Godot compatibility:** prefer glTF/GLB for 3D scenes and materials. FBX or source formats may be considered when conversion is reliable.
4. **Technical quality:** inspect geometry, UVs, texture resolution, PBR materials, collision, scale, pivots, and animation/rig quality.
5. **Mobile suitability:** measure texture memory, shader complexity, draw calls, polygon count, transparency, and runtime cost on target devices.
6. **Visual consistency:** check that the asset fits the grounded Gulf-inspired art direction and does not look stylistically mismatched.

## Asset register

Maintain one entry per third-party asset with:

- Asset name and category
- Creator and source URL
- License and acquisition status
- Original and imported formats
- Dependencies and conversion notes
- Mobile optimization notes
- Approval status and reviewer notes

## Rules

- Do not commit marketplace content unless its license permits storage in this repository and access is appropriately restricted.
- Never upload paid assets, source packages, credentials, or private keys to a public repository.
- Prefer optimized source assets and documented import settings.
- Do not assume Unreal marketplace packages are directly compatible with Godot.
- Paid assets require explicit purchase approval.
