# Asset Sourcing and Quality Policy

DARKLANE will use high-quality, production-ready assets where practical. No asset is approved merely because its thumbnail looks good.

## Required checks before integration

1. **Provenance:** record the exact marketplace/product page and creator.
2. **License:** record the license type, permitted platforms, redistribution limits, attribution requirements, and purchase/receipt reference where applicable.
3. **Engine compatibility:** verify the supported Unreal Engine version and required plugins.
4. **Technical quality:** inspect geometry, UVs, texture resolution, material graphs, collision, scale, and animation/rigger quality where relevant.
5. **Mobile suitability:** measure texture memory, shader complexity, draw calls, polygon count, transparency, and runtime cost on target devices.
6. **Visual consistency:** check that the asset fits the game's grounded Gulf-inspired art direction and does not look stylistically mismatched.

## Asset register

Maintain one entry per third-party asset with:

- Asset name and category
- Creator and source URL
- License and acquisition status
- Supported UE version
- Included formats and dependencies
- Mobile optimization notes
- Approval status and reviewer notes

## Rules

- Do not commit marketplace content unless its license permits storage in this repository and access is appropriately restricted.
- Never upload paid assets, source packages, credentials, or private keys to a public repository.
- Prefer optimized source assets and documented import settings.
- Keep placeholder assets clearly labeled and never describe them as final-quality content.
- Re-check license terms before release or distribution.
