#figure(
  table(
    columns: (auto, auto),
    align: center,
    stroke: (x, y) => (
      left: if x == 1 { 0.5pt } else { none },
    ),
    [1], [2],
    [3], [4],
  ),
  caption: [A table],
  kind: table,
) <table:introduction>
