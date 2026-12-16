# Web & explainers

Blog posts, docs sites, tutorials, explainers, READMEs and social cards: anything read in a browser. Applies on top of the rules in `SKILL.md`. The reader scrolls, may be on a phone, may use dark mode, and may not see the image at all (screen reader, slow network).

## Size and format

- **Width = the content column.** Measure it in the browser's dev tools and build the figure at that width in CSS px (sizes in `references/specs.md`). Text then sits at about body size: 14–16 px, never under 12 px at displayed size.
- **SVG** for diagrams and plots: crisp at any zoom and small. Check it renders the same in a browser where the figure's fonts are not installed. **PNG at 2×** the CSS width for photos, screenshots and dense data. Keep each image well under 500 kB.
- **Phone.** Check at 375 px wide. A wide left-to-right diagram becomes unreadable; give it a top-to-bottom layout or a second, narrower render. Plots with more than ~4 series need the series split into small multiples stacked vertically.

## Dark mode

A transparent background with dark ink disappears on a dark page. Either:
- give the figure a solid background (`paper` `#FAF9F5` or white) with a small corner radius so it reads as a card, or
- export a light and a dark variant and switch with `<picture>` and `prefers-color-scheme` (GitHub also honors `#gh-dark-mode-only` / `#gh-light-mode-only` on image URLs). The dark variant keeps hue meanings and swaps only neutrals: ink becomes near-white, sand becomes a dark warm gray.

## Explainers

- **Build up in steps.** Explaining a mechanism takes a sequence of figures, each adding one thing to the previous one in the same layout, interleaved with the text that explains that step. Same positions throughout, the new part in clay, earlier parts in neutrals.
- **Concrete over abstract.** Show real values flowing through (a real request, a real token sequence) rather than placeholder boxes, when the claim is about how something behaves.
- **Interactive only when the reader must explore** (sliders over a parameter, hover for exact values). A static figure that makes the claim beats an interactive one that leaves the reader to find it.

## Accessibility

- **Alt text** states the claim and the essential data in one or two sentences ("Latency p99 drops from 120 ms to 35 ms after the cache, while p50 is unchanged"), not "a chart".
- Contrast against the background ≥ 4.5:1 for text, ≥ 3:1 for marks (WCAG). On white and paper, text is ink or ink-soft only (the hues fall around 4:1); focus, second, olive, heather and brick pass as marks; ochre and muted (≈ 3:1) only for non-essential marks.

## Social cards

Open Graph image 1200 × 630 px. The one exception to "no title in the image": a card is shown without its surrounding text, so it may hold the post title. Keep the figure part readable at 600 px wide, as feeds shrink it.

## Checklist

- [ ] Built at the column width; text ≥ 12 px displayed; readable at 375 px wide
- [ ] SVG for drawings and plots, 2× PNG for raster; size checked
- [ ] Readable in dark mode (solid background or two variants)
- [ ] Alt text states the claim
