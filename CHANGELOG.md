# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Link to the live website in the documentation

### Changed
- Architecture diagrams redrawn in Mermaid (`docs/diagrams/*.mmd`) to match the current pages, styles and deployment
- `make diagrams`, `make docker-diagrams` and `build.yml` use the Mermaid CLI instead of PlantUML and Graphviz
- PDFs are rebuilt when a diagram changes
- Compressed the five photos from 3.9 MB to 0.8 MB in total, with the same size in pixels

### Fixed
- Installation steps and project structure in `docs/index.adoc`
- References to the deleted release branch
- Broken README link in the responsive guide and check marks that were missing in the PDFs

### Removed
- PlantUML sources

## [0.5.2] - 2026-12-19

### Added
- Photo header on the homepage with links to the projects and the contact page
- Captions on the gallery prints
- Paper sheet with photo print and previous/next links on the project pages
- Photo prints on the About and Contact pages
- Copper accent colors (`--color-accent`, `--color-accent-light`), also for all alternative themes
- Variables `--content-width`, `--text-width`, `--nav-height`, `--radius` and `--font-heading`
- Skip link to the main content
- New brand logo: `logo.png` (128x128px, transparent) generated from the 2048px master `logo_01.png`
- `favicon.ico` with 16x16, 32x32 and 48x48px sizes, generated from the same master
- Descriptive alt text for the gallery images on the homepage
- Dummy text sections on the homepage and on project pages 2 and 4

### Changed
- Redesigned layout with centered content, fluid typography and system fonts
- Page titles are now the `<h1>` of each page
- Navigation is sticky, right-aligned and has 44px high menu items
- Body text stays at 16px on phones, gallery prints use the full width
- Gallery images load lazily
- `--logo-size` now controls the logo in the navigation bar
- Replaced the SVG layout mock-ups in the docs with screenshots
- Replaced the gallery and project page watermark images with `metal_01.jpeg` to `metal_05.jpeg`
- All pages now use the new logo and favicon
- Smoother hover animations for the navigation, Projects dropdown and gallery images
- Hover animations are disabled when the user prefers reduced motion
- Corrected the "Changing Logo" instructions in `docs/index.adoc`
- Updated documentation, diagrams and PDFs to version 0.5.2

### Fixed
- Projects dropdown jumped to a horizontal layout while fading out
- Dropdown entries were hard to read on hover (white text on light gray)
- Gallery images could flicker when the pointer was near a corner
- W3C badges in the footer did not work: `noreferrer` hid the page address from the validators, and the HTML link used an unsupported address

### Removed
- Variable `--logo-position-left` and class `.sr-only` (no longer used)
- Release notes of version 0.5.1
- Workflow `static.yml`, which published the whole repository in addition to `deploy.yml`
- Old images `metal1.jpg` to `metal5.jpg`, `gear.png` and `gear.ico`

## [0.5.1] - 2025-11-13

### Added
- GitHub Actions workflows for automated deployment and CI
- `.github/workflows/deploy.yml` - Automated GitHub Pages deployment
- `.github/workflows/build.yml` - Documentation build and validation
- `.github/README.md` - Workflows documentation
- GitHub Actions & Deployment section in README.md

### Fixed
- Removed incorrect `makefile.yml` workflow causing `./configure` error
- Fixed Ruby gem permissions issue with `--user-install` flag
- Image gallery spacing - added equal bottom margin to match top margin

### Changed
- Simplified GitHub Pages deployment workflow using peaceiris/actions-gh-pages
- Updated deployment.adoc with new workflow instructions
- Updated all documentation to version 0.5.1

## [0.5.0] - 2025-11-06

### Added
- Fixed top navigation bar that stays visible while scrolling
- Button-style navigation menu with modern hover effects and borders
- Dropdown menu for Projects with links to all 5 project detail pages
- Active page indicator in navigation (highlights current page)
- Responsive design with tablet (≤768px) and mobile (≤480px) breakpoints
- Scaled navigation, typography, and images for smaller screens
- Navigation logo resized to 32px in nav bar (28px tablet, 24px mobile)
- Smooth transitions for dropdown menu (opacity, visibility)
- Triple-layer dropdown hiding (display, visibility, opacity)
- ARIA attributes for dropdown accessibility (aria-haspopup, aria-expanded)
- Focus-within support for keyboard navigation of dropdown
- Responsive header margins that match navigation height at each breakpoint
- Responsive gallery images (250px → 180px → 140px)
- Comprehensive responsive design documentation with visual screenshots
- SVG screenshots showing desktop, tablet, and mobile layouts
- `docs/responsive-design.adoc` - Complete responsive design guide
- `docs/screenshots/` directory with layout visualizations
- 2-column auto-fit gallery grid for tablet devices
- Single-column centered gallery for mobile devices
- Mobile-specific optimizations (no rotation, right-aligned dropdown)
- W3C validator badges in footer (HTML5 and CSS3)
- Architecture diagrams (7 PlantUML diagrams)
- Build automation via Makefile
- Learning guide with curated HTML5/CSS resources
- Comprehensive documentation in AsciiDoc format

### Changed
- Moved logo from header to navigation bar (left side)
- Simplified header to centered title only (no logo or navigation)
- Changed footer from fixed to scrolling naturally with content
- Navigation now uses flexbox for logo and menu alignment
- Menu items styled as buttons instead of plain links
- Header margin-top adjusts per breakpoint (48px → 40px → 32px)
- Image boxes scale down on tablet and mobile with reduced padding
- Gallery gap reduces on smaller screens (40px → 30px → 20px)
- Typography scales down at mobile and tablet sizes
- Validator badges stack vertically on mobile, wrap on tablet
- Navigation gaps optimize per device (15px → 8px → 4px)
- Button padding scales responsively (8/16px → 6/12px → 5/8px)
- Content padding optimized for mobile (reduced to 10px)
- List padding-left reduced to 20px on mobile
- Dropdown menu right-aligned on mobile to prevent overflow
- Gallery uses CSS Grid with auto-fit for flexible columns
- Rotation effects disabled on mobile for cleaner appearance
- Hover effects simplified to scale(1.02) on mobile
- Semantic HTML improvement: Changed gallery from article to figure/figcaption

### Fixed
- Dropdown menu properly hidden when not hovered (multiple CSS properties)
- No gap between navigation and header on tablet/mobile sizes
- Proper keyboard navigation and focus management for dropdown
- Menu items no longer wrap or overflow on small screens
- Dropdown positioning stays within viewport bounds
- Image gallery properly centers on all screen sizes
- HTML5 validation errors (article without heading → figure)

## [0.1.0] - 2025-11-06

### Added
- Initial release of WebUp Industrial Engineering website
- Homepage with 5-project gallery featuring paper shadows and rotation effects
- About, Contact, and Impressum pages
- Individual project detail pages with watermarked backgrounds
- Dark sepia theme for professional industrial aesthetics
- Responsive design for all devices
- Custom gear logo and favicon
- Full accessibility features with ARIA labels
- SEO optimization with meta tags and keywords
- Privacy-compliant pages excluded from search engines
- robots.txt for crawler management
- Comprehensive README.md documentation
- Organized and commented CSS structure
- Semantic HTML5 with proper accessibility attributes

### Notes
- Placeholder images must be replaced with properly licensed images before commercial use
- All HTML pages include proper meta tags for SEO and accessibility
- Three pages (about.html, contact.html, impressum.html) excluded from search engines

[0.5.2]: https://github.com/iosan/webup/releases/tag/v0.5.2
[0.5.1]: https://github.com/iosan/webup/releases/tag/v0.5.1
[0.5.0]: https://github.com/iosan/webup/releases/tag/v0.5.0
[0.1.0]: https://github.com/iosan/webup/releases/tag/v0.1.0
