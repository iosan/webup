# Responsive Design Summary

Short overview of the three layouts. The full guide with screenshots is [responsive-design.adoc](responsive-design.adoc).

| Element | Desktop | Tablet (≤768px) | Mobile (≤480px) |
|---|---|---|---|
| Navigation height | 64px | 56px | 56px |
| Logo | 40px with name | 34px with name | 34px without name |
| Gallery images | 280px | 240px | Full width, up to 340px |
| Gallery gap | 48px | 36px | 28px |
| Print rotation | 2° and 4° | 2° and 4° | None |
| Menu item height | 44px | 44px | 44px |
| Homepage title | Up to 84px | About 64px | About 42px |
| Body text | 16px | 16px | 16px |

## How it works

- Two breakpoints that mainly change CSS variables
- Fluid headings and spacing with `clamp()`
- Flexbox for the navigation and gallery, CSS Grid for two-column areas
- No JavaScript and no external fonts

## Accessibility

- Menu items are 44px high on all devices
- Body text stays at 16px
- Visible focus outlines and a skip link to the content
- No animations when `prefers-reduced-motion` is set

## Possible next steps

1. Several image sizes with `srcset`
2. Dark mode with `prefers-color-scheme`
3. Print stylesheet
