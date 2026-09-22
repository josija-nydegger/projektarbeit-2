= Umsetzung

Et ut aut isti repuditis qui ium nonsecturia quis incientiae laborem elliquis et quatur.

// Bildpfade sind relativ zu DIESER Datei
#figure(
  image("../bilder/testbild.jpg", width: 55.5mm),
  caption: [Et ut aut isti repuditis qui ium],
) <fig:testbild>

Wie @fig:testbild zeigt, … Die Werte stehen in @tab:werte.

#figure(
  table(
    columns: (1fr, 1fr, 1fr, 1fr),
    table.header(table.cell(colspan: 4)[Tabellenkopf]),
    [w], [x], [y], [z],
    [1], [1000], [12.5 %], [12.5 %],
    [2], [1000], [12.5 %], [12.5 %],
  ),
  caption: [Et ut aut isti repuditis qui ium],
) <tab:werte>

Et ut aut isti repuditis qui ium nonsecturia quis incientiae laborem elliquis.
