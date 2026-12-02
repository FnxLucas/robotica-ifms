---
name: Portal da Robótica — IFMS Campus Campo Grande
description: Mineral-botanical engineering drafting sheet and specification ledger for the IFMS Campo Grande Robotics Laboratory.
colors:
  ifms-forest: "#0B5D3B"
  ifms-forest-deep: "#074229"
  ifms-forest-tint: "#E2EFE8"
  ifms-forest-border: "#A8CBB8"
  ifms-crimson: "#B91C1C"
  ifms-crimson-deep: "#8F1515"
  ifms-crimson-tint: "#FBEAEA"
  ifms-crimson-border: "#E5B4B4"
  drafting-paper: "#EFF3F0"
  spec-sheet: "#FAFCFB"
  bench-muted: "#E4ECE7"
  ledger-hover: "#E7EFEA"
  hairline-rule: "#C5D2CA"
  graphite-rule: "#8B9E93"
  carbon-ink: "#121916"
  slate-ink: "#3A4540"
  ash-ink: "#505C56"
  chalk-inverse: "#FFFFFF"
  sage-inverse: "#DCF2E7"
  status-active-bg: "#DEF0E6"
  status-planned-bg: "#F6E9CE"
  status-planned-ink: "#723409"
  status-done-bg: "#DDEAF2"
  status-done-ink: "#0C4366"
  award-ochre-bg: "#F5E6C8"
  award-ochre-ink: "#6D3208"
typography:
  display:
    fontFamily: "Archivo, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
    fontSize: "clamp(2rem, 1.45rem + 2.3vw, 3.25rem)"
    fontWeight: 800
    lineHeight: 1.08
    letterSpacing: "-0.03em"
  headline:
    fontFamily: "Archivo, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
    fontSize: "clamp(1.75rem, 1.35rem + 1.5vw, 2.5rem)"
    fontWeight: 800
    lineHeight: 1.15
    letterSpacing: "-0.02em"
  section-heading:
    fontFamily: "Archivo, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
    fontSize: "clamp(1.375rem, 1.15rem + 0.8vw, 1.85rem)"
    fontWeight: 800
    lineHeight: 1.15
    letterSpacing: "-0.02em"
  title:
    fontFamily: "Archivo, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
    fontSize: "1.1875rem"
    fontWeight: 700
    lineHeight: 1.25
    letterSpacing: "-0.02em"
  body:
    fontFamily: "'Source Sans 3', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: 1.6
    letterSpacing: "0em"
  body-small:
    fontFamily: "'Source Sans 3', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
    fontSize: "0.875rem"
    fontWeight: 600
    lineHeight: 1.5
    letterSpacing: "0em"
  label:
    fontFamily: "'JetBrains Mono', ui-monospace, SFMono-Regular, Menlo, monospace"
    fontSize: "0.75rem"
    fontWeight: 700
    lineHeight: 1.35
    letterSpacing: "0.04em"
rounded:
  none: "0px"
  xs: "2px"
  sm: "4px"
  md: "6px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "16px"
  lg: "24px"
  xl: "40px"
  section: "clamp(2.75rem, 2rem + 2.5vw, 4.5rem)"
components:
  button-primary:
    backgroundColor: "{colors.ifms-forest}"
    textColor: "{colors.chalk-inverse}"
    rounded: "{rounded.sm}"
    padding: "10px 20px"
    height: "44px"
  button-primary-hover:
    backgroundColor: "{colors.ifms-forest-deep}"
    textColor: "{colors.chalk-inverse}"
  button-crimson:
    backgroundColor: "{colors.ifms-crimson}"
    textColor: "{colors.chalk-inverse}"
    rounded: "{rounded.sm}"
    padding: "10px 20px"
    height: "44px"
  button-crimson-hover:
    backgroundColor: "{colors.ifms-crimson-deep}"
    textColor: "{colors.chalk-inverse}"
  button-outline:
    backgroundColor: "transparent"
    textColor: "{colors.carbon-ink}"
    rounded: "{rounded.sm}"
    padding: "10px 20px"
    height: "44px"
  button-outline-hover:
    backgroundColor: "{colors.carbon-ink}"
    textColor: "{colors.chalk-inverse}"
  button-outline-inverse:
    backgroundColor: "transparent"
    textColor: "{colors.chalk-inverse}"
    rounded: "{rounded.sm}"
    padding: "10px 20px"
    height: "44px"
  stamp-type:
    backgroundColor: "{colors.ifms-forest-tint}"
    textColor: "{colors.ifms-forest-deep}"
    typography: "{typography.label}"
    rounded: "{rounded.xs}"
    padding: "3px 9px"
  stamp-period:
    backgroundColor: "{colors.bench-muted}"
    textColor: "{colors.carbon-ink}"
    typography: "{typography.label}"
    rounded: "{rounded.xs}"
    padding: "3px 9px"
  filter-pill:
    backgroundColor: "{colors.spec-sheet}"
    textColor: "{colors.slate-ink}"
    rounded: "{rounded.sm}"
    padding: "8px 16px"
    height: "44px"
  filter-pill-active:
    backgroundColor: "{colors.carbon-ink}"
    textColor: "{colors.chalk-inverse}"
  input-field:
    backgroundColor: "{colors.spec-sheet}"
    textColor: "{colors.carbon-ink}"
    typography: "{typography.body}"
    rounded: "{rounded.sm}"
    padding: "10px 14px"
    height: "44px"
  ledger-row:
    backgroundColor: "{colors.spec-sheet}"
    textColor: "{colors.carbon-ink}"
    rounded: "{rounded.none}"
    padding: "22px 24px"
  ledger-row-hover:
    backgroundColor: "{colors.ledger-hover}"
  editorial-plate:
    backgroundColor: "{colors.spec-sheet}"
    textColor: "{colors.carbon-ink}"
    rounded: "{rounded.none}"
    padding: "24px"
  dossier-plate:
    backgroundColor: "{colors.spec-sheet}"
    textColor: "{colors.carbon-ink}"
    rounded: "{rounded.sm}"
    padding: "24px"
  header-nav:
    backgroundColor: "{colors.spec-sheet}"
    textColor: "{colors.slate-ink}"
    height: "68px"
    padding: "8px 0"
---

# Design System: Portal da Robótica — IFMS Campus Campo Grande

## Overview

**Creative North Star: "The Technical Bench Ledger"**

The Portal da Robótica visual system translates the working atmosphere of a public Brazilian engineering laboratory into a calm, high-contrast digital drafting desk. Rather than suspending content inside floating cards or decorative gradients, every page anchors structural bands in committed institutional green and arranges live laboratory records—projects, semesters, students, and competition awards—inside crisp, hairline-ruled sheets and tabular ledgers.

Information density is deliberate and scannable under bright classroom lights and mobile screens alike. A mineral-botanical neutral palette tinted subtly toward IFMS green keeps long reading surfaces quiet and glare-free, while deep carbon ink, tight geometric display headings, and monospace technical stamps create immediate visual separation between narrative descriptions and verifiable metadata. Motion stays functional and crisp, easing along a fast exponential curve (`cubic-bezier(0.16, 1, 0.3, 1)`) and degrading cleanly to 100ms color and border shifts whenever reduced motion is requested.

**Key Characteristics:**
- Mineral-botanical paper and sheet surfaces (`#EFF3F0` and `#FAFCFB`) harmonized to IFMS Forest Green rather than sterile white or cool gray.
- Full-bleed IFMS Forest structural bands framing the opening header and footer, paired with strict crimson scarcity for primary actions and management entry points.
- Flat, hairline-ruled architecture built on 1px borders and 2px section-opener rules instead of elevated card shadows.
- Three-voice self-hosted typography pairing `Archivo` display authority, `Source Sans 3` reading clarity, and tabular `JetBrains Mono` metadata.
- WCAG 2.1 AA/AAA verified ink and status stamp contrast with generous 44px minimum interactive touch targets.

## Colors

A disciplined institutional palette anchored by IFMS Forest Green and Crimson, supported by green-tinted mineral drafting neutrals and high-contrast semantic status fills. *(Note: during implementation, the neutral surface ramp shifted from warm stone paper to green-tinted mineral paper `#EFF3F0` so rules and sheets harmonize optically with the institutional green bands.)*

### Primary
- **IFMS Forest** (`#0B5D3B`): Dominant institutional identity color used for full-bleed hero and internal page header bands, the footer canvas, the brand emblem chip, primary confirmation buttons, inline links, active navigation indicators, and focused form borders.
- **IFMS Forest Deep** (`#074229`): Darkened institutional anchor used for primary button hover states, bottom band divider rules, active navigation link text, deep footer emblem fills, and high-contrast ink on green-tinted stamps and alerts.
- **IFMS Forest Tint** (`#E2EFE8`): Pale botanical wash used for text selection highlights, activity type stamps, active language dropdown items, student initial avatars, success banners, and mobile active navigation rows.
- **IFMS Forest Border** (`#A8CBB8`): Mid-tone botanical rule framing activity type stamps, campus identity tags, ruled award plates, initial avatars, and success alerts.

### Secondary
- **IFMS Crimson** (`#B91C1C`): High-energy action and governance accent reserved for the main exploratory CTA, coordinator management buttons, login submit buttons, live-record status dots, and light-surface keyboard focus rings.
- **IFMS Crimson Deep** (`#8F1515`): Darkened crimson used for hover states on crimson buttons, destructive outline button text, logout menu emphasis, and danger alert copy.
- **IFMS Crimson Tint** (`#FBEAEA`): Soft alert background strictly for authentication and form error banners.
- **IFMS Crimson Border** (`#E5B4B4`): Hairline border framing danger alerts and destructive outline buttons.

### Tertiary
- **Active Status Mint** (`#DEF0E6`): Background wash paired with IFMS Forest Deep (`#074229`) ink on in-progress activity status stamps.
- **Planned Status Sand** (`#F6E9CE`) and **Planned Ochre Ink** (`#723409`): Warm amber stamp pairing indicating planned upcoming activities at >= 7:1 contrast.
- **Completed Status Ice** (`#DDEAF2`) and **Completed Slate-Blue Ink** (`#0C4366`): Cool technical blue stamp pairing marking concluded activities.
- **Award Ochre Wash** (`#F5E6C8`) and **Award Ochre Ink** (`#6D3208`): Ceremonial ochre stamp pairing reserved for competition and OBR recognition records.

### Neutral
- **Drafting Paper** (`#EFF3F0`): Primary page canvas background and nested fieldset fill across all public and authenticated views.
- **Spec Sheet** (`#FAFCFB`): Bright elevated sheet surface for the sticky header, register strip, project ledger, editorial plates, data tables, form inputs, and tinted alternating bands.
- **Bench Muted** (`#E4ECE7`): Subtle tonal fill for table headers, semester period stamps, and avatar fallbacks.
- **Ledger Hover** (`#E7EFEA`): Quiet interactive surface shift applied to hovered ledger rows, table rows, filter pills, dropdown items, and navigation links.
- **Hairline Rule** (`#C5D2CA`): Default 1px structural divider across headers, register cells, ledger rows, tables, and specification plates.
- **Graphite Rule** (`#8B9E93`): Emphasized 1px–1.5px structural border used on interactive controls (outline buttons, filter pills, inputs, ledger action buttons, table header bottoms, and empty-state dashed frames).
- **Carbon Ink** (`#121916`): Primary text, display headings, 2px section-opener rules, hero dossier borders, active filter pills, and the high-contrast social callout strip.
- **Slate Ink** (`#3A4540`): Secondary copy for lead descriptions, ledger summaries, navigation links at rest, and register labels.
- **Ash Ink** (`#505C56`): Muted metadata ink for ledger row indices, table field labels, and secondary dates while maintaining WCAG AA legibility.
- **Chalk Inverse** (`#FFFFFF`): Crisp primary ink on IFMS Forest and Carbon Ink surfaces, active input focus fill, and inverse keyboard focus rings on dark bands.
- **Sage Inverse** (`#DCF2E7`): Softened readable inverse copy for hero leads, page band subtitles, and footer text over IFMS Forest backgrounds.

### Named Rules
**The Botanical Paper Rule.** Every neutral surface carries a faint green-mineral undertone (`#EFF3F0` paper, `#FAFCFB` sheet, `#C5D2CA` rules) harmonized to IFMS Forest Green (`#0B5D3B`); never drop raw cool grays or pure `#FFFFFF` page canvases behind drafting sheets.

**The Scarcity of Crimson Rule.** IFMS Crimson (`#B91C1C`) is reserved strictly for primary calls to action, coordinator management controls, live-record markers, destructive actions, and light-surface keyboard focus rings—never for section backgrounds or body copy.

## Typography

**Display Font:** `Archivo` (with `-apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif` fallback), self-hosted variable weight `400–800`.
**Body Font:** `Source Sans 3` (with `-apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif` fallback), self-hosted variable weight `400–700`.
**Label/Mono Font:** `JetBrains Mono` (with `ui-monospace, SFMono-Regular, Menlo, monospace` fallback), self-hosted variable weight `400–700`.

**Character:** Compact, square-shouldered neo-grotesque headlines in `Archivo` establish engineering authority, balanced by the open counters and effortless legibility of `Source Sans 3` in running descriptions and the precision of `JetBrains Mono` for structured identifiers and numeric registers.

### Hierarchy
- **Display** (`800`, `clamp(2rem, 1.45rem + 2.3vw, 3.25rem)`, `1.08` line-height, `-0.03em` tracking): Reserved exclusively for the home hero headline over the institutional green band.
- **Headline** (`800`, `clamp(1.75rem, 1.35rem + 1.5vw, 2.5rem)`, `1.15` line-height, `-0.02em` tracking): Internal page band `<h1>` titles and login sheet headings (`1.625rem` on compact auth sheets).
- **Section Heading** (`800`, `clamp(1.375rem, 1.15rem + 0.8vw, 1.85rem)`, `1.15` line-height, `-0.02em` tracking): Major section `<h2>` anchors placed directly beneath a 2px Carbon Ink top rule.
- **Title** (`700`, `1.1875rem`, `1.25` line-height, `-0.02em` tracking): Project ledger row titles, chronicle milestone titles, and award plate titles (`1.375rem` bold `800` inside the hero dossier plate).
- **Body** (`400`, `1rem`, `1.6` line-height): Default reading text across narratives, project descriptions (`0.9375rem`–`0.95rem` in dense plates), and form inputs, constrained to `56ch`–`68ch` measure (`68ch` standard prose cap).
- **Body Small** (`600`, `0.875rem`, `1.5` line-height): Register labels, form labels, secondary button text, compact metadata, and footer links.
- **Label** (`700`, `0.75rem`, `1.35` line-height, `0.04em`–`0.05em` tracking): `JetBrains Mono` stamps, uppercase table headers, specification definition terms, footer column headers, and indexed row counters (`0.8125rem`).

### Named Rules
**The Tabular Mono Rule.** Reserve `JetBrains Mono` with `font-variant-numeric: tabular-nums` for structured institutional metadata—semester stamps (`2026/1`), ledger indices (`01`), table headers, language codes, and dates—never for prose paragraphs.

**The Zero-Kicker Rule.** Section headings open directly beneath a 2px Carbon Ink top rule without decorative eyebrow labels or uppercase kickers stacked above the heading.

## Layout

The layout pairs Bootstrap 5's responsive centered container and 12-column grid for broad page bands with purpose-built CSS Grid structures for technical data patterns. Full-bleed structural bands (sticky header, institutional hero or page header band, flush specification register strip, alternating spec-sheet sections, and institutional footer) establish clear horizontal chapters separated by 1px mineral rules.

Vertical rhythm follows a fluid section padding token (`clamp(2.75rem, 2rem + 2.5vw, 4.5rem)`), while internal component spacing steps cleanly through `4px`, `8px`, `16px`, `24px`, and `40px` (`clamp(1.5rem, 1.2rem + 1.5vw, 2.5rem)` on specification and authentication sheets). Every major data container maps to a dedicated multi-column drafting grid:
- **Hero Institutional Band:** Asymmetric 7-column / 5-column split pairing the primary display thesis and action group with a live database specification plate.
- **Specification Register Strip:** Flush 3-column equal grid (`repeat(3, 1fr)`) separated by 1px vertical rules, displaying live database counts in tabular numerals.
- **Project Specification Ledger:** 4-column desktop grid (`72px minmax(0, 1.35fr) minmax(0, 1.45fr) auto`) aligning monospace index numbers, stamps and title, description and semester tags, and the right-hand detail trigger.
- **Chronicle Timeline:** 2-column ruled grid (`200px minmax(0, 1fr)`) pairing monospace dates on the left with milestone narratives on the right.
- **Specification Definition List:** 3-column equal grid (`repeat(3, minmax(0, 1fr))`) inside detail sheets with top/bottom and vertical hairline dividers.

**Responsive Behavior:**
- **Below `991.98px` (Tablet & Mobile):** Primary header links collapse into a vertical menu with a `3px` left active rail and tinted background; 4-column project ledger rows stack cleanly into a single column with `12px` gaps and `20px` padding.
- **Below `767.98px` (Mobile):** The 3-column specification register strip, 2-column chronicle rows, and 3-column specification definition lists collapse to single-column vertical lists, trading vertical dividers for horizontal 1px bottom rules.

## Elevation & Depth

This system is flat by default and communicates hierarchy through **tonal paper-to-sheet layering** and **crisp structural borders** rather than drop shadows. Resting surfaces alternate between Drafting Paper (`#EFF3F0`) and brighter Spec Sheet (`#FAFCFB`) bounded by 1px Hairline Rules (`#C5D2CA`) or Graphite Rules (`#8B9E93`). Depth cues for major sections come from high-contrast institutional color blocks (IFMS Forest bands and Carbon Ink strips) and 2px Carbon Ink section top rules.

### Shadow Vocabulary
- **Popover Float** (`box-shadow: 0 8px 24px rgba(18, 25, 22, 0.1)`): The sole shadow permitted in the system, applied strictly to floating language switcher and coordinator dropdown menus so transient overlays separate cleanly from underlying drafting rules.

### Named Rules
**The Hairline-First Rule.** Structural surfaces, ledger rows, award plates, and specification sheets sit flat on the canvas, separated exclusively by 1px mineral rules (`#C5D2CA` / `#8B9E93`) and paper-to-sheet tonal shifts—drop shadows are forbidden on resting layout blocks and permitted solely on floating dropdown menus (`0 8px 24px rgba(18, 25, 22, 0.1)`).

## Shapes

Geometry follows orthogonal engineering drafting conventions with restrained, machined corners and zero pill-shaped chrome:
- **Sharp Orthogonal (`0px` radius):** Editorial award plates, project specification ledgers, data tables, the dark social callout strip, and the authentication sheet sit with square 90-degree corners to reinforce their sheet-of-paper nature.
- **Micro Stamp (`2px` radius):** Monospace technical stamps, campus tags, and dropdown menu items use barely softened corners.
- **Interactive Control (`4px` radius):** Buttons, filter pills, text inputs, select menus, chip links, student avatars, brand emblem chip, dropdown panels, empty-state frames, alerts, and the hero dossier plate share a tight `4px` machined corner.
- **Ceiling (`6px` radius):** Defined in the scale (`--radius-md`) as the hard upper limit; never exceed `6px` on containers or controls. Only the `8px` live status indicator dot uses a circular (`50%`) shape.
- **Border Weight Language:** `1px` rules divide passive layout structures; `1.5px` strokes frame interactive buttons and form inputs; `2px` rules anchor section headers, active desktop navigation underlines, and `:focus-visible` outlines (`#B91C1C` on light surfaces, `#FFFFFF` on dark bands, `2px` offset); `3px` left rails indicate active mobile navigation rows.

### Named Rules
**The Tight-Machined Radius Rule.** Interactive controls and dossier plates cap at a `4px` radius (`2px` for micro stamps, `0px` for editorial plates, ledgers, and strips); pill shapes (`9999px`) and soft `12px`+ SaaS cards break the laboratory drafting geometry.

## Components

Every component is tactile, restrained, and legible, combining crisp borders, immediate hover color shifts, and `44px` minimum interactive heights (or `40px` for compact secondary controls).

### Buttons
Decisive, medium-weight `Archivo` (`700`, `0.9375rem`) triggers with `1.5px` structural borders and `180ms` exponential color transitions (`cubic-bezier(0.16, 1, 0.3, 1)`).
- **Shape:** Machined corner (`4px` radius), `44px` minimum height (`40px` for compact `sm` variants), `10px 20px` padding (`7px 14px` compact), `8px` icon-label gap.
- **Crimson Action:** IFMS Crimson (`#B91C1C`) fill with Chalk Inverse (`#FFFFFF`) text; hovers to IFMS Crimson Deep (`#8F1515`). Used for hero primary exploration, coordinator management entry, and login submission. Supports split-button geometry (`0px` inner seam with translucent `1px` divider) when a coordinator session exposes quick admin links.
- **Forest Primary:** IFMS Forest (`#0B5D3B`) fill with Chalk Inverse (`#FFFFFF`) text; hovers to IFMS Forest Deep (`#074229`). Used for featured dossier actions and primary admin confirmations.
- **Outline & Inverse Outline:** Transparent fill with Graphite Rule (`#8B9E93`) border and Carbon Ink (`#121916`) text on light sheets (inverts to Carbon Ink fill on hover); translucent white border (`rgba(255, 255, 255, 0.55)`) and Chalk Inverse text on dark forest bands (hovers to `rgba(255, 255, 255, 0.14)` fill with solid white border).
- **Surface & Danger Outline:** Spec Sheet (`#FAFCFB`) fill with Carbon Ink text for CTAs over the Carbon Ink social strip; Spec Sheet fill with IFMS Crimson Border (`#E5B4B4`) and IFMS Crimson Deep (`#8F1515`) text for destructive table actions (inverts to solid IFMS Crimson on hover).
- **Focus:** `2px` solid IFMS Crimson outline with `2px` offset on light surfaces; `2px` solid Chalk Inverse outline on dark forest or carbon surfaces.

### Chips & Stamps
Compact technical labels that encode database taxonomy without visual clutter.
- **Technical Stamps:** Monospace (`JetBrains Mono`, `700`, `0.75rem`, `2px` radius, `3px 9px` padding) with distinct semantic treatments: activity type (`#E2EFE8` fill / `#074229` ink / `#A8CBB8` border), semester period (`#E4ECE7` fill / `#121916` ink / `#C5D2CA` border), status fills (active mint, planned sand, concluded ice), and competition award ochre (`#F5E6C8` / `#6D3208`).
- **Filter Pills:** `Archivo` (`700`, `0.875rem`), `44px` minimum height, `8px 16px` padding, `4px` radius, Spec Sheet fill with Graphite Rule border. Hover shifts to Ledger Hover (`#E7EFEA`) with Carbon Ink border; active state inverts to solid Carbon Ink (`#121916`) with Chalk Inverse text.
- **Chip Links:** Interactive student-to-activity links (`36px` minimum height, `6px 11px` padding, `4px` radius) resting on Drafting Paper with Hairline Rule border, shifting to IFMS Forest Tint and IFMS Forest border on hover.

### Cards / Containers
Flat, ruled paper containers—never nested cards or drop-shadowed tiles.
- **Hero Dossier Plate:** Spec Sheet (`#FAFCFB`) panel framed by a `1px` Carbon Ink border (`4px` radius, `24px` padding) sitting inside the IFMS Forest hero band, divided internally by 1px horizontal hairline rules into header (crimson live dot + semester stamp), body (stamps, title, summary), and footer (coordinator + Forest Primary button).
- **Editorial & Award Plates:** Sharp-cornered (`0px` radius) Spec Sheet panels (`24px` padding) framed by `1px` Hairline Rule (or IFMS Forest Border for highlighted recognition plates) with a top-ruled internal relation footer.
- **Specification & Auth Sheets:** Generously padded (`24px`–`40px`) Spec Sheet surfaces holding activity details (`4px` radius, `1px` Hairline Rule) or the centered `460px`-max login form (`0px` radius, `1px` Graphite Rule).
- **Data Tables & Empty States:** Full-width collapsed-border Spec Sheet tables with Bench Muted (`#E4ECE7`) uppercase monospace headers (`1px` Graphite Rule bottom) and Ledger Hover row feedback; honest empty states use a `1px` dashed Graphite Rule border (`4px` radius, `48px 24px` padding).

### Inputs / Fields
Crisp, high-legibility form controls designed for rapid administrative CRUD and public filtering.
- **Style:** Full-width `Source Sans 3` (`1rem`), `44px` minimum height, `10px 14px` padding, Spec Sheet (`#FAFCFB`) background, `1.5px` solid Graphite Rule (`#8B9E93`) border, `4px` radius, paired above with bold `Archivo` (`0.875rem`) labels.
- **Focus:** Border shifts to IFMS Forest (`#0B5D3B`) and surface brightens to `#FFFFFF`, accompanied by the system `2px` `:focus-visible` outline and IFMS Forest caret.
- **Fieldsets & Alerts:** Grouped checkboxes sit in Drafting Paper (`#EFF3F0`) fieldsets with `1px` Hairline Rule borders (`4px` radius); inline validation and status feedback use `1px`-bordered Forest Tint (success) or Crimson Tint (danger) banners (`4px` radius, `14px 18px` padding).

### Navigation
Single-row sticky drafting bar (`68px` minimum height) pinned to the top edge over Spec Sheet (`#FAFCFB`) with a `1px` Hairline Rule bottom border.
- **Brand Block:** `38px` square IFMS Forest emblem (`4px` radius) housing a geometric microcontroller inline SVG, paired with `Archivo` `800` title (`1.0625rem`) and a `2px`-radius monospace `IFMS CG` campus tag.
- **Links & States:** `Archivo` (`600`, `0.9375rem`), `44px` minimum height, resting in Slate Ink (`#3A4540`) with a transparent `2px` bottom rule. Hover fills Ledger Hover (`#E7EFEA`) with Carbon Ink; active route turns IFMS Forest Deep (`#074229`, weight `700`) with a solid `2px` IFMS Forest underline.
- **Utilities:** Monospace `44px` language switcher (`PT` / `EN` / `ES` / `FR`) opening a `Popover Float` dropdown panel with `40px` rows, paired beside the compact Crimson `Gestão` action button.
- **Mobile (`<= 991.98px`):** Collapses behind a `44px` bordered toggle button into a vertical stack where active links switch from bottom underlines to a `3px` IFMS Forest left rail over IFMS Forest Tint.

### Project Specification Ledger
The signature public showcase component replacing generic project card grids.
- **Structure:** A continuous Spec Sheet (`#FAFCFB`) block enclosed by `1px` Hairline Rules (`0px` radius), divided into horizontal 4-column rows (`72px` monospace index, taxonomy stamps + `Archivo` linked title, description + semester period stamps, and a bordered `44px` detail button).
- **Signature Interaction:** Hovering any row washes the entire row in Ledger Hover (`#E7EFEA`), fills the right-hand detail button with solid IFMS Forest (`#0B5D3B`) and Chalk Inverse text, and slides its directional arrow `3px` to the right along `cubic-bezier(0.16, 1, 0.3, 1)`. Under `prefers-reduced-motion: reduce`, the arrow shift is disabled while keeping crisp `100ms` color and border feedback.

## Do's and Don'ts

### Do:
- **Do** build every page canvas on Drafting Paper (`#EFF3F0`) and place structured data blocks on Spec Sheet (`#FAFCFB`) separated by `1px` Hairline Rules (`#C5D2CA`) or Graphite Rules (`#8B9E93`).
- **Do** enforce a `44px` minimum interactive height on primary buttons, navigation links, language controls, filter pills, and form inputs (`40px` minimum on compact secondary controls).
- **Do** use `JetBrains Mono` with `font-variant-numeric: tabular-nums` for semester codes, indices, dates, language codes, and uppercase table headers.
- **Do** pair every dark IFMS Forest (`#0B5D3B`) or Carbon Ink (`#121916`) section with Chalk Inverse (`#FFFFFF`) or Sage Inverse (`#DCF2E7`) text and white (`#FFFFFF`) `:focus-visible` outlines.
- **Do** preserve instant `100ms` color and border transitions inside `@media (prefers-reduced-motion: reduce)` while removing spatial transforms (`translateX`).
- **Do** render crisp inline SVGs for UI and emblem iconography rather than relying on external icon fonts in new component primitives.

### Don't:
- **Don't** place drop shadows on cards, ledger rows, award plates, inputs, or section containers—shadows are permitted solely on floating dropdown menus (`0 8px 24px rgba(18, 25, 22, 0.1)`).
- **Don't** round buttons, containers, or badges into pill shapes (`9999px`) or soft `12px`+ radii; stay within the `0px` / `2px` / `4px` / `6px` machined radius scale.
- **Don't** use IFMS Crimson (`#B91C1C`) for large section backgrounds, passive borders, or decorative accents—keep it scarce for primary actions, management entry, live dots, errors, and light-surface focus rings.
- **Don't** stack decorative eyebrows or uppercase kickers above section `<h2>` headings; anchor section headers directly to the `2px` Carbon Ink top rule.
- **Don't** nest bordered cards inside other bordered cards; use horizontal hairline dividers and specification definition lists inside a single sheet.
- **Don't** replace green-tinted mineral neutrals (`#EFF3F0`, `#C5D2CA`) with generic cool gray (`#F3F4F6`) or pure white (`#FFFFFF`) page backgrounds.
