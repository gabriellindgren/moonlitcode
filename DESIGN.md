# Moonlit Code

An independent developer’s portfolio. Visitors should immediately understand what each app does and find its website or App Store listing.

## Visual direction

Keep the user’s night theme: ink blue-green `#101619`, off-white `#e7e9e3`, secondary text `#a7b0b1`, sage accent `#c1ceb0`. App screenshots provide the stronger colours. Source Sans 3 is self-hosted; use its weight and scale for hierarchy, without decorative italic emphasis.

Project sections sit directly on the page, separated by thin rules. Screenshots have distinct, solid-colour stages. Preserve the apps’ real interfaces. Avoid fabricated devices, orbital illustrations, random stars, gradients, badge clusters, rounded marketing cards, decorative eyebrows, and numbered sections.

Use direct, personal copy. App names, platform details and release status must match the existing product sources. Keep coming-soon labels until a verified App Store link is available. App imagery must have descriptive alternative text; links must retain visible keyboard focus. Respect reduced motion. The faint photographic moon sits behind the page with capped scroll parallax; keep its opacity low and disable movement for Reduce Motion.

On small screens, keep each description immediately before its image. At larger sizes CurioStack and Kcalculus reverse the visual columns to vary the reading rhythm. All paths remain relative for GitHub Pages project hosting.

## Reference

Design reference: [Impeccable](https://github.com/pbakaus/impeccable), especially its distill and craft guidance.

Device previews use official Apple PNG bezels with separately masked screenshot layers. Preserve the hardware silhouette and its side buttons; never apply border-radius or clip-path to the whole device. Screen masks are derived from the transparent display opening using `tools/device-mask.swift`.
