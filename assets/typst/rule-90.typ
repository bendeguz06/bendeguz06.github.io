#set page(width: auto, height: auto, margin: 8pt, fill: none)
#let side = 11pt
#let state = range(15).map(x => if x == 7 { 1 } else { 0 })
#let cells = ()
#for row in range(8) {
  for value in state {
    cells.push(rect(
      width: side, height: side,
      fill: if value == 1 { rgb("#56415f") } else { rgb("#eeeaf0") },
      stroke: none,
    ))
  }
  let padded = (0,) + state + (0,)
  state = range(state.len()).map(x => calc.rem(
    padded.at(x) + padded.at(x + 2), 2
  ))
}
#grid(columns: (side,) * 15, gutter: 1pt, ..cells)
