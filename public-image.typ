#let public-image(path, ..args) = {
  if path.ends-with(".svg") {
    image(path, ..args)
  } else {
    block(
      width: 100%,
      height: 2.35cm,
      inset: 10pt,
      radius: 4pt,
      fill: rgb("f6f8fa"),
      stroke: 0.7pt + rgb("cbd5e1"),
      align(center + horizon)[
        #text(size: 9pt, fill: rgb("475569"))[
          Public repository edition: the original laboratory photograph is withheld because it contains identity documents.
        ]
      ],
    )
  }
}
