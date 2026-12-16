# Technical diagrams

Design docs, ADRs, RFCs, READMEs, PRs, issues and internal wikis. Applies on top of the rules in `SKILL.md`. The reader is an engineer deciding something (approve the design, review the PR, find where to change the code); the diagram must answer that question, not document the whole system.

## Pick the kind

| The claim is about | Kind | Notes |
|---|---|---|
| Which parts exist and who talks to whom | Architecture (boxes and arrows) | One zoom level per diagram: system in its context, or services inside the system, or modules inside one service (C4 levels). Mixing levels is the most common mistake. |
| What happens in which order across parts | Sequence diagram | Participants as columns left to right in call order, time top to bottom. Only the messages the claim needs; collapse the rest into one arrow. |
| Which states a thing goes through | State machine | States as rounded boxes, transitions labeled with the event. Terminal and error states visible; the error state in brick. |
| Where data goes and what transforms it | Data flow / pipeline | Left to right. Stores as cylinders or a distinct shape, processes as boxes. |
| Where things run | Deployment | Zones for hosts, regions, clusters or trust boundaries; services inside them. |
| What the data looks like | Data model (ER) or memory / message layout | Only the entities or fields the change touches, plus their direct neighbors. |
| What a change does | Before / after pair | Same layout, same positions for unchanged parts, the changed part in focus. Leave shared steps out. |

## Rules

- **One question per diagram.** If the doc needs both "what exists" and "what happens in order", that is two diagrams.
- **One visual vocabulary.** Same shape and hue for the same kind of thing across every diagram of the doc: all services sky, all stores olive, external systems sand with a dashed outline. Clay for what the doc proposes or the PR changes.
- **Boundaries as zones.** Process, network, ownership and trust boundaries are `paper`-filled zones with a small name in the corner, not extra boxes.
- **Edges carry a short noun.** What flows (`events`, `gRPC`, `SQL`), not a sentence. Arrow direction is the direction of the call or of the data; say which in the text if it could be read either way. No unlabeled bidirectional arrows.
- **Names match the code.** Box names are the names the reader will grep for (service, module, table), in the same spelling. This is the one place a code name belongs in a figure.
- **Minimize crossings.** Re-order nodes before adding bends; an edge never passes behind a node.

## Tools and export

- Default: Typst with fletcher (`typst` skill). Commit the `.typ` source next to the doc and the exported SVG (web) or PDF (printed doc).
- **Mermaid** is acceptable when the diagram must live as text inside markdown that others edit in place (GitHub, GitLab, Notion) and nobody will re-render it from a source file. Keep the rules above; apply the palette with `classDef` where the platform allows it, and accept the platform's layout otherwise.
- For GitHub and other pages that may be shown in dark mode, follow the dark-mode rules in `references/web.md`.

## Checklist

- [ ] Answers one question; one zoom level
- [ ] Same kind of thing, same shape and hue across the doc; the proposed or changed part in clay
- [ ] Edges labeled with what flows; direction unambiguous
- [ ] Names match the code
- [ ] Source committed next to the exported image
