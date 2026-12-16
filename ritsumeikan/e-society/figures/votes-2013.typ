#import "@preview/cetz:0.4.2"
#import "style.typ": *
#show: setup

// 2013 parliamentary election, 12 trial municipalities.
// Eligible is approximate (~250,000); internet voters is the reported count.
#let rows = (
  ("Eligible voters", 250000, false, "~250,000"),
  ("Internet voters", 70622, true, "70,622"),
)

#cetz.canvas(length: 1pt, {
  import cetz.draw: *
  let x0 = 170
  let scale = 460 / 250000
  let bar-h = 48
  for (i, (name, value, focus-row, label)) in rows.enumerate() {
    let y = (rows.len() - 1 - i) * 80
    content((0, y + bar-h / 2), anchor: "west", name)
    rect((x0, y), (x0 + value * scale, y + bar-h),
      fill: if focus-row { clay } else { sand },
      stroke: if focus-row { none } else { 1pt + ink-soft })
    content((x0 + value * scale + 12, y + bar-h / 2), anchor: "west", label)
  }
  line((x0, -10), (x0, 80 + bar-h + 10), stroke: 1.5pt + muted)
})
