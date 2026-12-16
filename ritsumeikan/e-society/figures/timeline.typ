#import "@preview/cetz:0.4.2"
#import "style.typ": *
#show: setup

#cetz.canvas(length: 1pt, {
  import cetz.draw: *
  let x(t) = 16 + (t - 2010.8) * 55
  let axis-y = 0
  line((0, axis-y), (788, axis-y), stroke: 1.5pt + muted)
  for year in range(2011, 2025) {
    line((x(year), axis-y - 5), (x(year), axis-y + 5), stroke: 1pt + muted)
  }
  // (time, side, anchor, trial?, year label, lines)
  let events = (
    (2011.7, 1, "south-west", true, "2011", ("Local election", "10 municipalities")),
    (2013.7, -1, "north-west", true, "2013", ("Parliamentary election", "12 municipalities")),
    (2014.45, 1, "south-west", false, "Jun 2014", ("Trials", "discontinued")),
    (2020.2, -1, "north-west", false, "2020", ("Election Act", "Commission report")),
    (2024.35, 1, "south-east", false, "May 2024", ("New Election Act", "without trials")),
  )
  for (t, side, anchor, trial, year, lines) in events {
    let color = if trial { clay } else { ink-soft }
    let stem = 22 * side
    line((x(t), axis-y), (x(t), axis-y + stem), stroke: 1.5pt + color)
    circle((x(t), axis-y), radius: 6, fill: if trial { clay } else { white }, stroke: 2pt + color)
    let dx = if anchor.ends-with("east") { 4 } else { -4 }
    content(
      (x(t) + dx, axis-y + stem + 4 * side),
      anchor: anchor,
      align(if anchor.ends-with("east") { right } else { left },
        stack(spacing: 6pt,
          text(weight: "bold", fill: color, year),
          ..lines.map(l => text(l)),
        )),
    )
  }
})
