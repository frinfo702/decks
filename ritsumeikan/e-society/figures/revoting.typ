#import "@preview/cetz:0.4.2"
#import "style.typ": *
#show: setup

// One voter's votes over time. Cancelled votes stay readable (ink text);
// only the outline and the badge tell them apart from the counted one.
#cetz.canvas(length: 1pt, {
  import cetz.draw: *
  let w = 216
  let h = 92
  let xs = (0, 280, 556)
  let cards = (
    ("Internet vote", "Coerced", false),
    ("Internet vote", "Re-vote", false),
    ("Paper vote", "Polling station", true),
  )
  let y = 64
  for (i, (name, sub, counted)) in cards.enumerate() {
    let x = xs.at(i)
    if counted {
      rect((x, y), (x + w, y + h), radius: 6, fill: clay-fill, stroke: 2.5pt + clay)
    } else {
      rect((x, y), (x + w, y + h), radius: 6, fill: sand, stroke: (paint: ink-soft, thickness: 1.5pt, dash: "dashed"))
    }
    content((x + 20, y + h / 2), anchor: "west", icon(if counted { "vote" } else { "laptop" }, color: if counted { clay } else { ink-soft }, size: 40pt))
    content((x + 70, y + h - 30), anchor: "west", text(size: 22pt, weight: "bold", name))
    content((x + 70, y + 28), anchor: "west", text(fill: ink-soft, sub))
    // badge: cross for cancelled, check for counted
    let bx = x + w - 4
    let by = y + h - 4
    circle((bx, by), radius: 15, fill: if counted { clay } else { white }, stroke: 2pt + if counted { clay } else { ink-soft })
    if counted {
      line((bx - 7, by), (bx - 2, by - 6), (bx + 7, by + 6), stroke: 3pt + white)
    } else {
      line((bx - 6, by - 6), (bx + 6, by + 6), stroke: 2.5pt + ink-soft)
      line((bx - 6, by + 6), (bx + 6, by - 6), stroke: 2.5pt + ink-soft)
    }
    if i < 2 {
      line((x + w + 8, y + h / 2), (xs.at(i + 1) - 8, y + h / 2), stroke: 2pt + ink-soft, mark: (end: ">", fill: ink-soft))
    }
  }
  // phases of the election under the cards
  let ay = 30
  line((0, ay), (788, ay), stroke: 1.5pt + muted, mark: (end: ">", fill: muted))
  line((xs.at(2) - 32, ay - 10), (xs.at(2) - 32, ay + 10), stroke: 1.5pt + muted)
  content(((xs.at(2) - 32) / 2, ay - 18), text(fill: ink-soft)[Advance voting period])
  content((xs.at(2) + w / 2, ay - 18), text(fill: ink-soft)[Election day])
})
