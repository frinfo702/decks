#import "@preview/cetz:0.4.2"
#import "style.typ": *
#show: setup

// Illustrative example: codes are made up; the real poll card listed one
// code per party, unique to each voter.
#let parties = (
  ("Labour Party", "4721"),
  ("Conservative Party", "9183"),
  ("Progress Party", "2056"),
  ("Centre Party", "6638"),
  ("Socialist Left Party", "1374"),
  ("Liberal Party", "8402"),
)
#let chosen = 1

#align(center, cetz.canvas(length: 1pt, {
  import cetz.draw: *
  // Phone with the SMS
  let px = 70
  rect((px, 10), (px + 190, 290), radius: 24, fill: white, stroke: 2pt + ink-soft)
  rect((px + 70, 24), (px + 120, 30), radius: 3, fill: faint, stroke: none)
  content((px + 95, 268), text(fill: ink-soft)[SMS])
  rect((px + 14, 100), (px + 176, 240), radius: 14, fill: sky-fill, stroke: none)
  content((px + 28, 226), anchor: "north-west", box(width: 140pt)[Vote received. Return code:])
  let code-y = 140
  content((px + 28, code-y), anchor: "west", text(size: 30pt, weight: "bold", fill: clay, parties.at(chosen).at(1)))

  // Poll card with one code per party
  let cx = 390
  let cw = 380
  let row = 36
  let top = 300
  rect((cx, top - 40 - row * parties.len() - 12), (cx + cw, top), radius: 6, fill: sand, stroke: 1.5pt + ink-soft)
  content((cx + 18, top - 22), anchor: "west", box(baseline: 20%, icon("mail", color: ink-soft, size: 24pt)) + h(8pt) + text(weight: "bold")[Poll card])
  let y0 = top - 62
  for (i, (party, code)) in parties.enumerate() {
    let y = y0 - i * row
    if i == chosen {
      rect((cx + 8, y - row / 2 + 3), (cx + cw - 8, y + row / 2 - 3), radius: 4, fill: clay-fill, stroke: 2pt + clay)
    }
    content((cx + 18, y), anchor: "west", party)
    content((cx + cw - 18, y), anchor: "east", text(weight: if i == chosen { "bold" } else { "regular" }, code))
  }

  // The voter compares the two
  let ry = y0 - chosen * row
  line((px + 182, code-y), (cx + 8, ry), stroke: (paint: clay, thickness: 2pt, dash: "dashed"), mark: (start: ">", end: ">", fill: clay))
}))
