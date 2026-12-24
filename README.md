# Moonlit Code

A restrained, night-themed showcase for independent apps: Lapse, CurioStack, Tenk, Kcalculus, and the browser game The Watchmaker’s Riddle. Plain HTML, CSS, and JavaScript. No build step, dependencies, analytics, or external fonts.

## Preview

From this directory:

```sh
python3 -m http.server 8000
```

Open http://localhost:8000. You can also open `index.html` directly.

## Deployment

Public repository: https://github.com/gabriellindgren/moonlitcode

GitHub Pages publishes every push to `main` through `.github/workflows/pages.yml`. The workflow uploads only the static website files and assets. There is no build step.

The custom domain is `moonlitcode.com`. Its DNS is managed at one.com:

| Type | Hostname | Value |
| --- | --- | --- |
| A | Leave empty | 185.199.108.153 |
| A | Leave empty | 185.199.109.153 |
| A | Leave empty | 185.199.110.153 |
| A | Leave empty | 185.199.111.153 |
| CNAME | www | gabriellindgren.github.io |

Use a TTL of 3600 seconds. Replace conflicting web records for the root and `www`; retain mail records. GitHub’s repository **Settings → Pages** holds the custom domain and HTTPS setting. Enable **Enforce HTTPS** once the DNS check and certificate provisioning finish.

All asset paths are relative, so the site also supports a GitHub Pages project URL. See [GitHub’s custom domain documentation](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site).

## Structure and editing

- `index.html`: all app descriptions, links, project sections, navigation, and developer details. Duplicate a `.project` article inside `.work` to add another app.
- `styles.css`: responsive layout and night palette. Theme colours are in `:root`.
- `site.js`: the current copyright year and a scroll-driven moon background. Parallax is disabled for Reduce Motion. The site’s content and navigation also work without JavaScript.
- `assets/`: existing app artwork and screenshots copied from the neighbouring app websites and projects; original Moonlit Code crescent artwork; a locally hosted Source Sans 3 font with its OFL license.
- `site.webmanifest`: site icon metadata.
- `.github/workflows/pages.yml`: deploys only the public website files to GitHub Pages.
- `.nojekyll`: allows direct static hosting without Jekyll processing.

Lapse, CurioStack, Tenk and Kcalculus show an App Store badge plus a link to their websites. The Watchmaker’s Riddle is a browser game, so it shows its link-preview artwork (the game’s `workshop-card.jpg`) without a device frame and a “Play in your browser” button instead of a badge. To add the badge for a new app, copy the Lapse or Tenk markup in `index.html` and change the app ID and `aria-label`.

The contact address comes from the existing app websites. Edit it in `index.html` if you want different public contact details. The custom domain is configured in GitHub Pages settings.

## Design direction

The presentation follows [Impeccable](https://github.com/pbakaus/impeccable)’s distill and craft guidance: flat project sections, actual app screenshots, direct copy, a single self-hosted type family, and a quiet night palette. `DESIGN.md` records these choices. The site does not require Impeccable to run or deploy.

The faint moon background uses NASA/JPL’s public-domain Galileo photograph, [PIA00405](https://commons.wikimedia.org/wiki/File:Full_moon.png), resized and converted to JPEG. See `assets/CREDITS.md`.

## Share image

`assets/share-card-2.jpg` (1200 × 630) is the picture chat apps and social networks show for a link to the site, set by the `og:image` tags in `index.html`. Without those tags, iMessage picks an image from the page itself and showed an empty iPhone bezel.

Its source is `tools/share-card.html`. To update it, serve this directory as described under Preview, open http://localhost:8000/tools/share-card.html in a 1200 × 630 viewport at 1x scale, and save a screenshot as a JPEG. Give the new file a new name and update `og:image` to match, because apps cache previews by address.

## Device frames

All app previews use official Apple product bezels from [Apple Design Resources](https://developer.apple.com/design/resources/#product-bezels): iPhone 17 Pro Max (Silver and Deep Blue) and Apple Watch Series 11, 46 mm (Aluminum Jet Black with Black Sport Band). The licence is retained in `assets/Apple-Design-Resources-License.rtf`.

Screenshots and bezels are separate layers. SVG masks follow each frame’s actual transparent display opening; no clipping or border radius is applied to the hardware. This prevents square screenshot corners from leaking beyond the glass.

- iPhone frame: 1470 × 3000; display at (75, 66), size 1320 × 2868.
- Watch frame: 560 × 880; display at (72, 192), size 416 × 496.
- `tools/device-mask.swift` reproduces the masks from the original Apple PNGs:

  ```sh
  swift tools/device-mask.swift /path/to/original-iphone-frame.png assets/iphone-screen-mask.svg
  swift tools/device-mask.swift /path/to/original-watch-frame.png assets/watch-screen-mask.svg
  ```

Use the original full-size frames as mask inputs. Web frame PNGs are scaled down for loading speed, with their original aspect ratios preserved in CSS.
