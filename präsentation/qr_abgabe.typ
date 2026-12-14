// QR-Code auf die Projektseite der eigenen Website (Bericht und Handout zum Herunterladen).
// Der Link wird von handout.typ importiert; kompiliert ergibt diese Datei das Bild für die Schlussfolie:
//   typst compile --font-path typst/fonts --format png --ppi 600 präsentation/qr_abgabe.typ präsentation/bilder/qr_abgabe.png

#import "@preview/cades:0.3.1": qr-code

#let link-abgabe = "https://josija-nydegger.ch/projektarbeit"

#set page(width: auto, height: auto, margin: 0pt, fill: white)
#qr-code(link-abgabe, width: 4cm)
