// Shared palette and page setup. Page is 788pt wide = the slide's content
// width in px, so the SVG is placed at 100% and 18pt here reads as 18px.
#let ink = rgb("#2B2A27")
#let ink-soft = rgb("#5E5D59")
#let muted = rgb("#8F8D86")
#let faint = rgb("#E8E6DC")
#let sand = rgb("#F0EEE6")
#let clay = rgb("#C6613F")
#let clay-fill = rgb("#F6E1D8")
#let sky = rgb("#4F7FAE")
#let sky-fill = rgb("#DCE6F0")

// Lucide icon (ISC) recolored: the SVGs stroke with currentColor, which
// Typst cannot resolve, so substitute the hex before loading.
#let icon(name, color: ink, size: 32pt) = image(
  bytes(read("icons/" + name + ".svg").replace("currentColor", color.to-hex())),
  format: "svg", width: size,
)

#let setup(body) = {
  set page(width: 788pt, height: auto, margin: 0pt, fill: none)
  set text(font: ("Iowan Old Style", "Hiragino Sans"), size: 18pt, fill: ink)
  body
}
