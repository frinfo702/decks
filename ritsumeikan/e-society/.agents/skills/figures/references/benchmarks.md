# Benchmarks & performance

Latency, throughput, memory, speedups, scaling and regressions, in any document (paper, PR, design doc, blog post). Applies on top of the rules in `SKILL.md`. Performance numbers are noisy and easy to make look better than they are; the figure must show the noise and the setup must be stated.

## Pick the form

| The claim is about | Use | Avoid |
|---|---|---|
| Latency of one system | Percentile plot (p50 to p99.99, log-scaled percentile axis) or CDF | Mean latency; mean ± SD of a skewed distribution |
| Latency of A vs. B | Both percentile curves on one plot, same axes | Two separate plots with different y ranges |
| Throughput vs. latency | Latency (p50 and p99) against offered load, showing the knee where latency climbs | Peak throughput alone |
| Scaling | Throughput or time vs. threads, nodes or input size, log–log if it spans orders, with the ideal-scaling line in muted dashed | Speedup bars per configuration |
| Speedup over a baseline | Dot plot of the ratio per workload, log x, a reference line at 1×, sorted | Bars starting at 1 or at 0 for ratios |
| Before / after one change | Dot plot per benchmark of the change in %, with the run-to-run noise band | Two bar charts side by side |
| Regression over commits or releases | Line over commits (or dates), noise band from repeated runs, the offending commit marked | Single runs per commit |
| Where time goes | Flame graph or a stacked bar of phases, cropped to the subtree the claim is about | The full flame graph of the process |
| Memory over time | Line of RSS or heap with events marked (GC, load, request burst) | Peak only |

## Rules

- **Show variance.** Every point comes from repeated runs (≥ 5, more for microbenchmarks); show median with min–max or a CI, and state n. A single run is an anecdote.
- **State the setup** in the caption or the text, never in the image: hardware (CPU model, cores, memory), OS, versions and build flags, warmup, run count, and the load generator. Without it the numbers cannot be reproduced or compared.
- **Measure latency open-loop** when the claim is about user-visible latency; a closed-loop load generator hides queueing under load (coordinated omission, Tene). Say which was used.
- **Units on every axis and consistent across figures:** pick ns, µs or ms per document and keep it. Mark direction in the label when it is not obvious ("Throughput (req/s) ↑").
- **Same axes for comparisons.** Figures that are compared side by side share the y range; a log axis is labeled as such.
- **Baseline in muted, the new version in clay.** Regressions are the one place brick is right.

## Export

Follow the scene the figure lands in: `references/research.md` for papers, `references/web.md` for posts and docs sites, `references/technical.md` for PRs and design docs. Benchmark harness output (CSV/JSON) is the input; the plotting script reads it directly so the figure is regenerated on the next run.

## Checklist

- [ ] Distribution shown (percentiles, CDF or points), never mean alone
- [ ] n runs and the spread shown; setup stated in the text
- [ ] Units consistent across the document; comparisons share axes
- [ ] Ratios on a log axis with a 1× reference
- [ ] Plot generated from the harness output by a committed script
