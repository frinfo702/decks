#import "@preview/cetz:0.4.2"
#import "style.typ": *
#show: setup

// Data: figures/turnout.json, computed from Statistics Norway tables
// 09475 (local), 08243 and 08093 (parliamentary). Trial municipalities are
// the 10 of 2011 (local panel) and the 12 of 2013 (parliamentary panel),
// pooled as total votes / total eligible voters.
#let data = json("turnout.json")

#cetz.canvas(length: 1pt, {
  import cetz.draw: *
  let pw = 300
  let ph = 195
  let ymin = 50
  let span = 30
  let panels = (
    (0, "Local elections", data.local, "2011"),
    (420, "Parliamentary elections", data.parliament, "2013"),
  )
  // legend
  let ly = ph + 68
  line((60, ly), (96, ly), stroke: 3pt + clay)
  circle((78, ly), radius: 5, fill: clay, stroke: none)
  content((106, ly), anchor: "west")[Trial municipalities]
  line((330, ly), (366, ly), stroke: 3pt + sky)
  circle((348, ly), radius: 5, fill: white, stroke: 2.5pt + sky)
  content((376, ly), anchor: "west")[Norway]

  for (ox, title, series, trial-year) in panels {
    let x0 = ox + 60
    let years = series.keys()
    let xpos(i) = x0 + 20 + i * (pw - 40) / (years.len() - 1)
    let ypos(v) = (v - ymin) / span * ph
    content((x0, ph + 30), anchor: "west", text(weight: "bold", title))
    // trial-year band
    let ti = years.position(y => y == trial-year)
    rect((xpos(ti) - 22, 0), (xpos(ti) + 22, ph), fill: clay-fill.lighten(40%), stroke: none)
    // y grid and ticks
    for t in range(0, span + 1, step: 10) {
      line((x0, ypos(ymin + t)), (x0 + pw, ypos(ymin + t)), stroke: 1pt + faint)
      content((x0 - 10, ypos(ymin + t)), anchor: "east", text(fill: muted, str(ymin + t)))
    }
    for (i, y) in years.enumerate() {
      content((xpos(i), -18), text(fill: if y == trial-year { clay } else { muted }, weight: if y == trial-year { "bold" } else { "regular" }, y))
    }
    // lines: Norway (sky, hollow) then trial (clay, filled) on top
    let pts(key) = years.enumerate().map(((i, y)) => (xpos(i), ypos(series.at(y).at(key))))
    line(..pts("norway"), stroke: 3pt + sky)
    for p in pts("norway") { circle(p, radius: 5, fill: white, stroke: 2.5pt + sky) }
    line(..pts("trial"), stroke: 3pt + clay)
    for p in pts("trial") { circle(p, radius: 5, fill: clay, stroke: none) }
  }
  content((14, ph / 2), angle: 90deg, text(fill: ink-soft)[Turnout (%)])
})
