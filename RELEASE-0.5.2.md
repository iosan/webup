# WebUp v0.5.2 Release Notes

**Release Date:** December 19, 2026  
**Release Type:** Patch Release  
**Previous Version:** 0.5.1

## What's New

- **Redesigned layout**: photo header, captioned paper prints, paper-sheet project pages, fluid typography and copper accents from the logo
- **New photos**: the homepage gallery and the project page watermarks use `metal_01.jpeg` to `metal_05.jpeg`
- **New logo**: `logo.png` (128x128px, transparent) in the navigation bar on every page
- **New favicon**: `favicon.ico` with 16x16, 32x32 and 48x48px sizes
- **Accessibility**: skip link, 44px menu items, 16px text on phones and descriptive alt text
- **Smoother hover effects**: navigation, Projects dropdown and gallery images, with support for `prefers-reduced-motion`
- **Dummy text**: placeholder text sections on the homepage and on project pages 2 and 4

## Upgrade Notes

The old files `metal1.jpg` to `metal5.jpg`, `gear.png` and `gear.ico` were removed. If you customized any pages, update those references:

| Old | New |
|-----|-----|
| `metal1.jpg` to `metal5.jpg` | `metal_01.jpeg` to `metal_05.jpeg` |
| `gear.png` | `logo.png` |
| `gear.ico` | `favicon.ico` |

The HTML structure of all pages changed. If you have your own pages, copy the structure of `about.html`. Custom themes should also set `--color-accent` and `--color-accent-light`. The variable `--logo-position-left` was removed.

`logo_01.png` is the 2048px master for the logo and favicon. No page loads it.

See [CHANGELOG.md](CHANGELOG.md) for the full list of changes.
