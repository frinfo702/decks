#import "@preview/cetz:0.4.2"
#import "style.typ": *
#show: setup

#let circle-num(n, focus) = box(width: 28pt, height: 28pt, radius: 14pt,
  fill: if focus { clay } else { ink-soft },
  align(center + horizon, text(fill: white, weight: "bold", str(n))))

// The three steps of casting an internet vote, as the voter saw them.
#cetz.canvas(length: 1pt, {
  import cetz.draw: *
  let w = 220
  let h = 190
  let xs = (0, 284, 568)
  let steps = (
    (image("icons/minid.png", width: 150pt), "Log in with MinID"),
    (icon("laptop", size: 84pt), "Choose a party"),
    (icon("smartphone", color: clay, size: 84pt), "Receive a return code"),
  )
  for (i, (art, label)) in steps.enumerate() {
    let x = xs.at(i)
    let last = i == steps.len() - 1
    rect((x, 0), (x + w, h), radius: 8,
      fill: if last { clay-fill } else { sand },
      stroke: if last { 2pt + clay } else { 1pt + ink-soft })
    content((x + 22, h - 22), anchor: "center",
      circle-num(i + 1, last))
    content((x + w / 2, 108), art)
    content((x + w / 2, 34), text(weight: "bold", label))
    if not last {
      line((x + w + 10, h / 2), (xs.at(i + 1) - 10, h / 2), stroke: 2pt + ink-soft, mark: (end: ">", fill: ink-soft))
    }
  }
})
