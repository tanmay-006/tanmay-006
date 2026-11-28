---
name: Pixelated Regencycore
colors:
  surface: '#0b1322'
  surface-dim: '#0b1322'
  surface-bright: '#31394a'
  surface-container-lowest: '#060e1d'
  surface-container-low: '#141c2b'
  surface-container: '#18202f'
  surface-container-high: '#222a3a'
  surface-container-highest: '#2d3545'
  on-surface: '#dbe2f8'
  on-surface-variant: '#d0c5b5'
  inverse-surface: '#dbe2f8'
  inverse-on-surface: '#293041'
  outline: '#998f81'
  outline-variant: '#4d463a'
  surface-tint: '#e4c284'
  primary: '#e4c284'
  on-primary: '#412d00'
  primary-container: '#c6a66b'
  on-primary-container: '#513b09'
  inverse-primary: '#745a27'
  secondary: '#cec6b1'
  on-secondary: '#353021'
  secondary-container: '#4c4736'
  on-secondary-container: '#bdb5a0'
  tertiary: '#becbb2'
  on-tertiary: '#293322'
  tertiary-container: '#a2ae96'
  on-tertiary-container: '#37422f'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#ffdea5'
  primary-fixed-dim: '#e4c284'
  on-primary-fixed: '#261900'
  on-primary-fixed-variant: '#5a4311'
  secondary-fixed: '#ebe2cc'
  secondary-fixed-dim: '#cec6b1'
  on-secondary-fixed: '#1f1b0e'
  on-secondary-fixed-variant: '#4c4736'
  tertiary-fixed: '#dae7cd'
  tertiary-fixed-dim: '#becbb2'
  on-tertiary-fixed: '#141e0e'
  on-tertiary-fixed-variant: '#3f4a37'
  background: '#0b1322'
  on-background: '#dbe2f8'
  surface-variant: '#2d3545'
typography:
  headline-xl:
    fontFamily: Playfair Display
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: 0.02em
  headline-xl-mobile:
    fontFamily: Playfair Display
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: 0.02em
  headline-lg:
    fontFamily: Playfair Display
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
    letterSpacing: 0.01em
  headline-lg-mobile:
    fontFamily: Playfair Display
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: 0.01em
  headline-md:
    fontFamily: Playfair Display
    fontSize: 22px
    fontWeight: '600'
    lineHeight: 28px
  title-md:
    fontFamily: Playfair Display
    fontSize: 18px
    fontWeight: '500'
    lineHeight: 24px
  body-lg:
    fontFamily: JetBrains Mono
    fontSize: 15px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: JetBrains Mono
    fontSize: 13px
    fontWeight: '400'
    lineHeight: 20px
  label-md:
    fontFamily: Space Mono
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.08em
  label-sm:
    fontFamily: Space Mono
    fontSize: 10px
    fontWeight: '700'
    lineHeight: 14px
    letterSpacing: 0.12em
spacing:
  gutter: 1rem
  gutter-desktop: 1.5rem
  margin: 1rem
  margin-desktop: 2rem
  space-xs: 0.25rem
  space-sm: 0.5rem
  space-md: 1rem
  space-lg: 1.5rem
  space-xl: 2.5rem
---

## Brand & Style

This design system synthesizes the imperial discipline and romantic grandeur of 19th-century Regency England with strict, 8-bit retro-computing pixel craft, tailored specifically for high-impact GitHub Profile README presentations. It bridges high-born salon society and meticulous software engineering, speaking directly to technical recruiters, open-source collaborators, and connoisseurs of visual software design.

The aesthetic philosophy centers on **Pixelated Neoclassical Grandeur**:
- **Architectural Symmetry:** Balanced classical proportions, stepped mouldings, and Corinthian capitals rendered on an exacting pixel grid.
- **Aristocratic Tactility:** Rich antique parchment tones contrasted against deep naval velvet, framed by dithered gold filigree and geometric ornamental swags.
- **GitHub Markdown Authenticity:** Designed explicitly to thrive within standard GitHub dark and light rendering contexts, using SVGs, markdown blockquotes, nested tables, and monospaced syntax blocks to evoke bespoke manuscript folios.

Users encountering this environment should feel as though they are inspecting the grand salon catalog or patent roll of a master mathematician-aristocrat.

## Colors

The palette reproduces the opulent salon interior: midnight velvet drapes, weathered parchment letters, aged brass instruments, and polished walnut library desks.

### Palette Architecture
- **Primary — Champagne Gold (`#C6A66B`):** Reserved for ornamental borders, crest highlights, stepped capital cornices, and active interactive anchors.
- **Secondary — Antique Ivory (`#E8DFC9`):** Primary display typography, illuminated headers, and primary SVG architectural iconography.
- **Tertiary — Muted Sage (`#75816B`):** Status ribbons, git commit lineage badges, open-source project tags, and balance accents.
- **Neutral — Midnight Navy (`#101827`):** Deep canvas ground; forms the midnight abyss behind parchment surfaces.
- **Neutral Accent — Walnut Brown (`#493323`):** Shadow stepping, secondary borders, code enclosure hulls, and heavy divider bases.
- **Surface Highlight — Marble White (`#F2EEE5`):** Reserved for high-value focal statistics, badge glyphs, and high-contrast text accents.

### Application in Markdown Contexts
For dark-themed GitHub environments, the outer canvas anchors on Midnight Navy (`#101827`). Content cards and banners employ Antique Ivory (`#E8DFC9`) or Marble White (`#F2EEE5`) backgrounds with crisp Walnut Brown (`#493323`) dithered borders when presenting document manuscripts, or inverse Midnight Navy canvases bounded by 1px–2px stepped Champagne Gold pixel borders for technical statistics.

## Typography

The typographic hierarchy juxtaposes the dramatic, high-contrast swashes of Neoclassical transitional serif titling with the strict, terminal-native clarity of developer monospaced fonts.

- **Headline Family (Playfair Display):** Used for README header banners, major folio sections, salon introductions, and repository highlights. Set with elevated tracking on large titles to mimic etched copperplate cartouches.
- **Body Family (JetBrains Mono):** Delivers clean prose descriptions, bio statements, project abstracts, and code examples. Maintains razor-sharp horizontal alignment.
- **Label Family (Space Mono):** Explicitly capitalized and letterspaced for metadata attributes, tech stack tags, repository metrics, and status badges.

## Layout & Spacing

README layouts must respect GitHub's maximum column constraints (~896px width on modern desktop views) while scaling down gracefully to mobile viewport viewports.

### Architectural Grid
- **The Folio Structure:** All profile elements are arranged in balanced, central-aligned or strict 2-to-3 column modular tiers mimicking architectural elevation plates.
- **Columns & Breakpoints:** 
  - **Desktop (>= 768px):** Multi-column split tables or horizontal SVG flex blocks featuring mirrored flank columns (Corinthian pillars) framing core metric grids.
  - **Mobile (< 768px):** Single-column stacked order; architectural pillars collapse into horizontal stepped mouldings acting as section dividers.
- **Rhythm & Metrics:** An 8px base rhythm governs all gaps, padding, and stepped pixel mouldings. Margins between major profile sections use `space-xl` (40px) to give content proper classical presence.

## Elevation & Depth

To preserve authenticity in markdown rendering, elevation rejects soft Gaussian blurs in favor of **isometric pixel dithering, hard-offset drop-cast shadows, and stepped bevel profiles**.

- **Pixel Stepped Moulding:** Surfaces step upward using 1px or 2px concentric borders in contrasting tints: an outer Walnut Brown (`#493323`) edge, a middle Champagne Gold (`#C6A66B`) line, and an inner Antique Ivory (`#E8DFC9`) hairline highlight.
- **Dithered Depth:** Visual depth behind featured repository badges and profile stat cards uses an alternating 50% checkerboard pixel pattern (1px transparent / 1px `#101827`) over darker surfaces.
- **Hard Cast Shadows:** Elements with elevation feature rigid pixel-drop offsets: `2px 2px 0px #493323` or `4px 4px 0px #101827`, completely devoid of soft blur radius.
- **Corinthian Pilaster Flanking:** Cards are framed by 8-bit fluted column headers and bases, creating literal structural pavilions within the document.

## Shapes

The shape system strictly employs **0px roundedness (`roundedness: 0`)**. Curves are antithetical to raw pixel-grid architecture; all organic forms (filigree swags, leaf scrolls, volutes) must be constructed through stepped stair-case pixel art.

- **Cornices & Chamfers:** Instead of border radii, cards and buttons use 45-degree stepped chamfers (notches clipped 2px by 2px or 4px by 4px on corners) to evoke carved plinths and stone tablets.
- **Filigree Cresting:** Terminal SVG elements and decorative breaks feature horizontal symmetry lines built from single-pixel steps culminating in diamond finials.

## Components

### Profile Header Plinth
- **Structure:** Full-width SVG banner framed by upper dentil moulding and lower pixel stepped architrave.
- **Content:** Central title in Playfair Display accompanied by twin pixel-art Corinthian capitals flanking the personal crest, rendered with Antique Ivory and Champagne Gold.
- **Baseline:** Stepped fretwork border separating the masthead from the repository body.

### Repository Folio Cards
- **Enclosure:** Midnight Navy card enclosed by a 2-tier pixel border: 2px Walnut Brown outer, 1px Champagne Gold inner. Stepped notched corners (3px).
- **Header:** Title rendered in Playfair Display (`title-md`), right-aligned with an 8-bit star or laurel sprig icon in Champagne Gold.
- **Body:** JetBrains Mono (`body-md`) with Antique Ivory secondary text.
- **Footer:** Tech stack badges arrayed horizontally with 8px gaps.

### Badges & Language Chips
- **Geometry:** Height 22px, sharp corners (`roundedness: 0`), 1px solid border.
- **Palette Variants:**
  - *Sovereign (Primary):* Champagne Gold border, Midnight Navy fill, Antique Ivory text.
  - *Estate (Muted):* Muted Sage border and text, Walnut Brown base fill.
  - *Imperial (Accent):* Walnut Brown border, Marble White text, Champagne Gold lead glyph.
- **Icons:** 8x8 pixel mono-line icons paired with Space Mono labels.

### GitHub Stats Display Pavilion
- **Layout:** Two-column grid framed within an arcade-like architectural SVG wrapper.
- **Data Rows:** Number counters rendered in bold serif (`headline-md`) highlighted with Marble White; metric descriptions in Muted Sage (`label-sm`) uppercase.
- **Separators:** 1px dashed pixel lines in Walnut Brown (`#493323`).

### Stepped Moulding Dividers (HR)
- Replaces native markdown `<hr>` with custom 8-bit SVG dividers featuring central acanthus rosettes stepping outward into horizontal 2px dentil bars, tapering out into Champagne Gold hairline terminals.

### Monospaced Code & Quote Scrolls
- Styled as royal letters of patent: light antique ivory background (`#E8DFC9`) framed by a 1px Walnut Brown pixel border, containing dark Walnut Brown text (`#493323`) in JetBrains Mono, accented with a 4px Walnut Brown left margin block.