---
name: figures
description: >-
  Design, make and review figures for any scene: research papers and talks (result plots, ablations, method overviews, Figure 1, result tables), technical docs (architecture, sequence, state and data-flow diagrams for design docs, READMEs, PRs and issues), benchmarks and performance results (latency, throughput, speedups, regressions), and web pages, blog posts and explainers. Use when plotting data or drawing a diagram for a paper, a talk, a doc or a post, choosing a chart type, colors or sizes, exporting for LaTeX, slides or the web, or reviewing an existing figure. Trigger even when the skill is not named, e.g. "図作って", "論文の図", "このプロット綺麗にして", "このグラフどう？", "Figure 1 作りたい", "手法の概要図", "スライド用の図", "camera-ready の図", "アーキテクチャ図", "設計ドキュメントの図", "READMEに図を入れたい", "シーケンス図", "ベンチマーク結果をグラフに", "レイテンシのグラフ", "ブログの図", "/figures". Drawing itself is done with the typst skill; the deck around the figures with the slides skill.
---

# figures

A figure is an argument: one claim, the evidence for it, and nothing that competes with it. Every rule below follows from that. The rules in this file hold in every scene; each scene adds its own in a reference file. Sizes, widths, the palette and plotting defaults are in `references/specs.md`.

**The image holds no title, caption, claim or explanation.** The figure's title, caption, slide title and lead line, takeaway sentence, highlighted numbers ("+11% acc., −21% FLOPs") and explanatory notes ("OpenAI-compatible API" under "HTTP server") belong in the text around the figure (the paper, the slide, the doc, the post), where they can be edited without redrawing. Inside the image goes only what is needed to read it: names of components and groups, axis labels and ticks, legends, panel labels such as the benchmark name, and data marks. When unsure whether a piece of text belongs in the image, it doesn't.

**All text in figures and tables is English**, whatever the language of the document or the conversation: labels, legends, annotations, table headers and cells. Figures get reused across Japanese and English papers, talks, docs and posts, and an English figure never has to be redrawn. Captions and surrounding text follow the document's language.

**Draw with Typst.** Diagrams with fletcher, custom drawings with cetz, data plots with cetz-plot, using the `typst` skill. A field's standard notation, such as circuit schematics, logic gates, skeletal formulas or quantum circuits, is drawn with the package built for it (the `typst` skill lists them), never imitated with boxes and lines. Use matplotlib only for data too large or dense for cetz-plot (thousands of points, images, heatmaps of real data) or a plot that already lives in the experiment or benchmark code. Scene files name the other exceptions.

## Scenes

Pick the scene from where the figure will be read, then read its file before starting. A figure that lands in two places (a benchmark plot in both a paper and a blog post) follows both files and is rendered once per medium.

| Scene | Covers | Read |
|---|---|---|
| **Research figures** | Papers and research talks: result plots, ablations, sweeps, method overviews, Figure 1, result tables, camera-ready export | `references/research.md` |
| **Technical diagrams** | Design docs, ADRs, READMEs, PRs, issues, internal wikis: architecture, sequence, state machine, data flow, deployment, data model | `references/technical.md` |
| **Benchmarks & performance** | Latency, throughput, memory, speedups, scaling, regressions over commits, profiles; in any document | `references/benchmarks.md` |
| **Web & explainers** | Blog posts, docs sites, tutorials, explainers, social cards: anything read in a browser | `references/web.md` |

Slides are a medium, not a scene: any scene can end up on a slide (see *Figures for slides* below).

## Workflow

1. **Claim first.** Write the one sentence the figure must make the reader believe ("Our method matches the baseline at 1/4 of the compute", "Requests never touch the database on a cache hit"). It becomes the caption's first sentence or the sentence right before the figure; on a slide the speaker says it, and the line under the title says what the figure is. If the user cannot state it, ask; a figure without a claim is a data dump.
2. **Medium.** Paper, slide, doc page and web page are different designs: a paper is read up close at the reader's pace, a slide is seen from far away for a few seconds while someone talks (Rougier et al. 2014, rules 2–3), a doc is skimmed on a laptop, a post may be read on a phone in dark mode. Never paste a figure made for one medium into another unchanged; re-render it.
3. **Form.** Pick the form from the comparison the claim makes (table below, plus the scene file).
4. **Build at final size.** Set the figure size to the exact width it will be printed, projected or displayed (`references/specs.md`) and never scale it afterwards. Font sizes are then what they say.
5. **Encode, then strip.** Map the claim to the most salient channel (position > length > color), then remove everything that does not support it.
6. **Check** against the checklist at the end and the scene file's checklist.

## Choosing the form

| The claim compares | Use | Avoid |
|---|---|---|
| Items on a few metrics, exact numbers matter | Table (see the scene file) | A bar chart that hides the numbers |
| Items on a few metrics, the gap matters | Dot plot with CI, or bars starting at zero | Bars on a truncated axis |
| A quantity over time (steps, tokens, compute, wall clock, commits, dates) | Lines + shaded uncertainty band; say which x | Raw noisy curves only |
| Values across runs, seeds or samples | Points (strip/swarm) + box or mean±CI | Mean-only bars with error bars ("dynamite plots") when n is small |
| A distribution with a long tail | Percentiles, CDF or histogram on a log axis | Mean alone |
| A trade-off (accuracy vs. cost, size, latency) | Scatter with the Pareto front, direct labels, log x if it spans orders | Two separate bar charts |
| A 2D sweep | Heatmap with the values written in cells if few | Rainbow colormap |
| A qualitative effect | Small multiples of examples, same layout per row, chosen by a rule you state | Cherry-picked singletons |
| How parts connect or what happens in which order | A diagram (see `references/technical.md` for the kind) | A paragraph of arrows in prose |

Bars encode length, so their axis must start at zero (proportional ink, Wilke ch. 17). If the interesting difference is small, switch to dots or lines rather than truncating bars. Use a log axis when values span orders of magnitude, and label it.

## Encoding

**Color.** Calm, warm and meaningful (Anthropic-inspired): warm neutrals (sand boxes, near-black ink) for what is not the point, clay for ours or the new thing, soft sky / olive / ochre for the other series and roles, and brick only for something bad. Not loud, and not monochrome either: color should show structure. At most one series is gray. The palette and its rules are in `references/specs.md`. No red-vs-green pairs and no saturated red for emphasis; red reads as "the bad one". One method or component keeps one color (and marker) across every figure of the paper, talk, doc or post. Sequential: viridis, cividis or a Crameri map (batlow). Diverging: a Crameri or RdBu map centered at a meaningful value (0, the baseline). Never jet/rainbow: its uneven lightness invents boundaries and it fails for color-vision deficiency (Crameri et al. 2020). Every heatmap or other color-mapped plot has a colorbar: the gradient with tick values at both ends and evenly spaced ones between, and the quantity with units ("Accuracy (%)"). Keep it minimal: a thin bar, no outline or tick marks, small muted labels, the quantity above the bar. Without it, the colors cannot be read as numbers. With shared color scales across panels, one colorbar serves them all. Never rely on color alone: add marker or line style, and check the figure in grayscale.

**Text.** Text should be about the size of the surrounding body or caption text at final size (sizes per medium in `references/specs.md`), in the document's font family. Same fonts in all figures of a document. Axis labels are words with units ("Training tokens (B)", "Latency (ms)"), never code names (`val_acc_ema`, `p99_ns`). Readable horizontal text; rotate tick labels only as a last resort (swap axes instead).

**Labels over legends.** With ≤ ~5 series, label lines directly at their ends. If a legend is needed, order it as the lines appear at the right edge and put it where it covers no data.

**Show only what differs.** In a before/after or new-vs-old diagram, leave out the steps both share (say so in the text). A box holds a name only; what the component does goes in the text.

**Strip.** Remove titles and notes inside the image, top/right spines, heavy grids, boxes around legends, 3D effects, drop shadows, gradients, and decimal digits beyond what the uncertainty supports.

## Figures for slides

The deck itself (structure, titles and lead lines, one idea per slide) is the `slides` skill, for research and technical talks alike. For the figure on a slide:

- **Size it to the slot** under the title and lead line (12.33 × 4.9 in on a 13.33 × 7.5 in slide, see the slides skill) so it is placed at 100%.
- **Readable from the back.** Nothing below 18 pt at displayed size, including tick labels; lines 2–3 pt. Peyton Jones's test: readable when printed and laid on the floor.
- **Re-render, don't paste.** Fewer series, bigger fonts, highlight the one series that matters and gray the rest. For a build-up, export one image per step.
- **Tables.** Never paste a full table from a paper or doc. Show the few rows that make the claim, with the key cell highlighted.
- High contrast (no light yellow on white; projectors wash out color), same colors per method or component as in the paper or doc.

## Reviewing a figure

When asked to review, read the figure (render the PDF/PNG/SVG and look at it), work out its scene, then reply with:
1. The claim it appears to make, in one sentence. If it is unclear what it claims, that is the first finding.
2. Whether the figure supports that claim.
3. Findings ordered by how much they hurt the claim, each with a concrete fix (what to change and to what).

Do not list rules that already pass.

## Checklist

Every scene. The scene file adds its own items.

- [ ] One-sentence claim, stated in the caption, the text or by the speaker, not in the image
- [ ] No title, caption, notes or highlighted numbers inside the image
- [ ] Form fits the comparison; bars start at zero
- [ ] Built at final width; text sized for the medium at displayed size
- [ ] All text in figures and tables in English
- [ ] Axis labels in words with units; no code names
- [ ] Calm warm palette: warm neutrals + clay focus + muted role hues (not monochrome, not rainbow); series distinguishable (at most one gray); colors keep their meaning; no red–green; still readable in grayscale
- [ ] Direct labels or a non-occluding, ordered legend; heatmaps have a colorbar with range and units
- [ ] Generated by a committed script or source file from logged data, no manual post-editing
