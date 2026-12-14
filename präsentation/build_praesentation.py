"""Build the presentation (16.12.2026) from the BFH template.

Run from the folder präsentation/ with its own environment (python-pptx):
    .venv/bin/python build_praesentation.py

Input:
    vorlage/BFH_Vorlage.pptx      unchanged BFH template (layouts, master, logo)
    bilder/visletto_bfh.jpg       title photo (Stephan Wüthrich/BFH)
    ../results/praesentation/     slide figures from src/plot_praesentation.py
    ../results/...                report figures for the backup slides and the numbers

Output:
    Nydegger_2026_Einsturzwahrscheinlichkeit_NBI_ASTRA.pptx

Careful: running the script again overwrites the output file. Changes made by hand
in PowerPoint are then lost; after the first manual edit, edit the pptx directly.

All numbers come from the tables in results/ (same as in the report) or are
quoted from the report text; nothing is computed here except formatting.
"""

import copy
import json
import re
from pathlib import Path

import pandas as pd
from pptx import Presentation
from pptx.dml.color import RGBColor
from pptx.enum.shapes import MSO_SHAPE
from pptx.enum.shapes import PP_PLACEHOLDER
from pptx.enum.text import MSO_ANCHOR, PP_ALIGN
from pptx.oxml.ns import qn
from pptx.util import Inches, Pt

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
RESULTS = ROOT / "results"
FIGURES = RESULTS / "praesentation"
TEMPLATE = HERE / "vorlage" / "BFH_Vorlage.pptx"
OUTPUT = HERE / "Nydegger_2026_Einsturzwahrscheinlichkeit_NBI_ASTRA.pptx"
PHOTO = HERE / "bilder" / "visletto_bfh.jpg"
# QR code to the project page on the personal website (report and handout), made by: typst compile ... qr_abgabe.typ
QR_CODE = HERE / "bilder" / "qr_abgabe.png"

# Colours: BFH template (slate, yellow, light grey) and the two data sets of the
# report figures (src/plot_style.py), so slides and charts match.
SLATE = RGBColor(0x69, 0x7D, 0x91)
YELLOW = RGBColor(0xFA, 0xC3, 0x00)
LIGHT = RGBColor(0xE0, 0xE4, 0xE8)
INK = RGBColor(0x2B, 0x2B, 0x29)
MUTED = RGBColor(0x8A, 0x96, 0xA3)
WHITE = RGBColor(0xFF, 0xFF, 0xFF)
NBI = RGBColor(0x2A, 0x78, 0xD6)
ASTRA = RGBColor(0xEB, 0x68, 0x34)
NBI_LIGHT = RGBColor(0xDC, 0xE9, 0xF9)
ASTRA_LIGHT = RGBColor(0xFC, 0xE5, 0xDA)

# Layout numbers of the BFH template.
L_TITLE, L_DIVIDER, L_PHOTO_TEXT, L_TEXT, L_TWO = 0, 5, 6, 7, 9

SECTIONS = ["Methode", "Bestände", "Ergebnisse", "Belastbarkeit"]

# Content area of the template (inches).
LEFT, RIGHT, TOP = 0.49, 12.85, 1.35
WIDTH = RIGHT - LEFT


# ---------------------------------------------------------------- helpers

def add_runs(paragraph, text: str, size: float, color: RGBColor = INK, bold: bool = False) -> None:
    """Add text with simple markup: ^{..} superscript, _{..} subscript, **..** bold.

    Bold parts may contain super- and subscripts. All runs get the template font
    Lucida Sans explicitly, because new text boxes otherwise fall back to Calibri.
    """
    for part in re.split(r"(\*\*[^*]+\*\*)", text):
        if part.startswith("**") and part.endswith("**") and len(part) > 4:
            add_runs(paragraph, part[2:-2], size, color, bold=True)
            continue
        for piece in re.split(r"(\^\{[^}]*\}|_\{[^}]*\})", part):
            if piece:
                add_run(paragraph, piece, size, color, bold)


def add_run(paragraph, piece: str, size: float, color: RGBColor, bold: bool) -> None:
    """One run; ^{..} and _{..} become super- and subscript."""
    run = paragraph.add_run()
    baseline = None
    if piece.startswith("^{"):
        piece, baseline = piece[2:-1], "30000"
    elif piece.startswith("_{"):
        piece, baseline = piece[2:-1], "-25000"
    run.text = piece
    run.font.name = "Lucida Sans"
    run.font.size = Pt(size)
    run.font.bold = bold
    run.font.color.rgb = color
    if baseline:
        run.font._element.set("baseline", baseline)


def text_box(slide, x, y, w, h, lines, size=20, color=INK, bold=False, align=PP_ALIGN.LEFT,
             anchor=MSO_ANCHOR.TOP, spacing=6, margin=0.05):
    """Text box; lines is a string or a list of strings (one paragraph each)."""
    box = slide.shapes.add_textbox(Inches(x), Inches(y), Inches(w), Inches(h))
    frame = box.text_frame
    frame.word_wrap = True
    frame.vertical_anchor = anchor
    for side in ["left", "right", "top", "bottom"]:
        setattr(frame, f"margin_{side}", Inches(margin))
    for i, line in enumerate([lines] if isinstance(lines, str) else lines):
        paragraph = frame.paragraphs[0] if i == 0 else frame.add_paragraph()
        paragraph.alignment = align
        paragraph.space_after = Pt(spacing)
        add_runs(paragraph, line, size, color, bold)
    return box


def card(slide, x, y, w, h, fill, lines=None, size=18, color=INK, bold=False,
         align=PP_ALIGN.CENTER, anchor=MSO_ANCHOR.MIDDLE, shape=MSO_SHAPE.ROUNDED_RECTANGLE,
         line=None):
    """Filled shape with optional text."""
    item = slide.shapes.add_shape(shape, Inches(x), Inches(y), Inches(w), Inches(h))
    if shape == MSO_SHAPE.ROUNDED_RECTANGLE:
        item.adjustments[0] = 0.12
    item.fill.solid()
    item.fill.fore_color.rgb = fill
    if line is None:
        item.line.fill.background()
    else:
        item.line.color.rgb = line
        item.line.width = Pt(1.5)
    item.shadow.inherit = False
    if lines is not None:
        frame = item.text_frame
        frame.word_wrap = True
        frame.vertical_anchor = anchor
        for side in ["left", "right"]:
            setattr(frame, f"margin_{side}", Inches(0.08))
        for i, text in enumerate([lines] if isinstance(lines, str) else lines):
            paragraph = frame.paragraphs[0] if i == 0 else frame.add_paragraph()
            paragraph.alignment = align
            add_runs(paragraph, text, size, color, bold)
    return item


def picture(slide, path: Path, x, y, w=None, h=None, dpi=200):
    """Insert a figure; without w and h at its natural size (1:1, dpi of the PNG)."""
    if w is None and h is None:
        from PIL import Image
        with Image.open(path) as image:
            w = image.width / dpi
    return slide.shapes.add_picture(str(path), Inches(x), Inches(y),
                                    Inches(w) if w else None, Inches(h) if h else None)


def remove_placeholder(slide, idx: int) -> None:
    """Remove an unused placeholder of the layout from the slide."""
    for shape in slide.placeholders:
        if shape.placeholder_format.idx == idx:
            shape._element.getparent().remove(shape._element)
            return


def add_slide_number(slide) -> None:
    """Copy the slide number placeholder of the layout (python-pptx leaves it out)."""
    for shape in slide.slide_layout.placeholders:
        if shape.placeholder_format.type == PP_PLACEHOLDER.SLIDE_NUMBER:
            slide.shapes._spTree.append(copy.deepcopy(shape._element))
            return


def tracker(slide, active: str) -> None:
    """Small agenda line above the title: the current section in slate, the others grey."""
    box = slide.shapes.add_textbox(Inches(6.85), Inches(0.08), Inches(6.0), Inches(0.3))
    frame = box.text_frame
    frame.margin_top = frame.margin_bottom = 0
    paragraph = frame.paragraphs[0]
    paragraph.alignment = PP_ALIGN.RIGHT
    for i, section in enumerate(SECTIONS):
        if i:
            add_runs(paragraph, "   ·   ", 12, MUTED)
        add_runs(paragraph, f"{i + 1} {section}", 12, SLATE if section == active else MUTED,
                 bold=section == active)


def notes(slide, text: str) -> None:
    """Speaker notes (Stichwortkarte); the text is dedented line by line."""
    lines = [line.strip() for line in text.strip().splitlines()]
    slide.notes_slide.notes_text_frame.text = "\n".join(lines)


def set_title(slide, text: str, size: float | None = None) -> None:
    """Fill the title placeholder, keeping the template format (30 pt, slate)."""
    title = slide.shapes.title
    title.text_frame.text = ""
    add_runs(title.text_frame.paragraphs[0], text, size or 30, SLATE)


def content_slide(prs, title: str, section: str | None, layout: int = L_TEXT):
    """Title slide of the layout "Text/Bild" without its content placeholder."""
    slide = prs.slides.add_slide(prs.slide_layouts[layout])
    set_title(slide, title)
    if layout == L_TEXT:
        remove_placeholder(slide, 11)
    if section:
        tracker(slide, section)
    add_slide_number(slide)
    return slide


def sci(value: float, digits: int = 1) -> str:
    """8.5·10^{-5} in the markup of add_runs (hyphen as minus, as in the figures)."""
    exponent = 0
    while value < 1:
        value *= 10
        exponent -= 1
    while value >= 10:
        value /= 10
        exponent += 1
    return f"{value:.{digits}f}·10^{{{exponent}}}"


def delete_slides(prs, count: int) -> None:
    """Delete the first `count` slides (the sample slides of the template)."""
    slide_ids = prs.slides._sldIdLst
    for slide_id in list(slide_ids)[:count]:
        prs.part.drop_rel(slide_id.get(qn("r:id")))
        slide_ids.remove(slide_id)


# ---------------------------------------------------------------- numbers

def load_numbers() -> dict:
    """Key figures for the slides, read from results/ (as in the report)."""
    pc = pd.read_csv(RESULTS / "faktorvergleich" / "kennwerte_pc.csv").set_index("kennwert")
    example = pd.read_csv(FIGURES / "beispiel_bruecken.csv").set_index("datensatz")
    states = json.loads((RESULTS / "auswertung_bundesstaaten" / "kennwerte.json").read_text())
    return {
        "n_nbi": int(pc.loc["bruecken", "NBI"]), "n_astra": int(pc.loc["bruecken", "ASTRA"]),
        "median_nbi": pc.loc["median", "NBI"], "median_astra": pc.loc["median", "ASTRA"],
        "median_ratio": pc.loc["median", "nbi_zu_astra"],
        "high_nbi": 100 * pc.loc["anteil_ab_1e-3", "NBI"],
        "high_astra": 100 * pc.loc["anteil_ab_1e-3", "ASTRA"],
        "example": example, "states": states,
    }


def thousands(value: int) -> str:
    return f"{value:,}".replace(",", " ")


# ---------------------------------------------------------------- slides

def slide_title(prs):
    slide = prs.slides.add_slide(prs.slide_layouts[L_TITLE])
    slide.placeholders[16].insert_picture(str(PHOTO))
    # The logo is the picture fill of placeholder 15; it is only shown when the
    # placeholder holds text, so it gets blanks (as in the template).
    slide.placeholders[15].text_frame.text = "   "
    set_title(slide, "Vergleich der Einsturzwahrscheinlichkeit")
    subtitle = slide.placeholders[1].text_frame
    subtitle.text = ""
    add_runs(subtitle.paragraphs[0], "amerikanischer und Schweizer Strassenbrücken", 22, SLATE)
    line = subtitle.add_paragraph()
    add_runs(line, "BSc-Projektarbeit Bauingenieurwesen · Josija Nydegger · "
                   "Betreuer: Prof. Dr. Dirk Proske", 14, INK)
    organisation = slide.placeholders[17].text_frame
    organisation.text = ""
    add_runs(organisation.paragraphs[0], "Architektur, Holz und Bau · 16. Dezember 2026", 11, INK)
    notes(slide, """
        [0:00–0:20] Begrüssung, kurz vorstellen.
        Bild: eingestürzte Visletto-Brücke im Maggiatal, Hochwasser 2024 – auch in der Schweiz stürzen Brücken ein.
        Thema: Wie wahrscheinlich ist ein Einsturz – und wie stehen Schweizer Brücken im Vergleich zu den USA da?
        """)


def slide_question(prs):
    slide = prs.slides.add_slide(prs.slide_layouts[L_PHOTO_TEXT])
    slide.placeholders[16].insert_picture(str(PHOTO))
    body = slide.placeholders[19].text_frame
    body.text = ""
    add_runs(body.paragraphs[0], "Kurze Umfrage", 18, SLATE, bold=True)
    for text, size in [("Wo ist die Einsturzwahrscheinlichkeit der Strassenbrücken höher?", 26),
                       ("Hand hoch:   USA   oder   Schweiz?", 26)]:
        paragraph = body.add_paragraph()
        paragraph.space_before = Pt(10)
        add_runs(paragraph, text, size, INK)
    notes(slide, """
        [0:20–1:00] Umfrage mit Handzeichen.
        «Wer glaubt, die amerikanischen Brücken haben eine höhere Einsturzwahrscheinlichkeit? Wer glaubt die Schweizer?»
        Ergebnis kurz kommentieren («Mehrheit für USA …») und merken: Auflösung bei den Ergebnissen und im Fazit.
        Überleitung: Warum interessiert das einen Brückenbetreiber überhaupt?
        """)


def slide_motivation(prs, n):
    slide = content_slide(prs, "Von anderen Betreibern lernen", None)
    text_box(slide, LEFT, TOP + 0.15, 6.6, 2.9, [
        "**Erhaltungsmanagement:** Betreiber müssen entscheiden, welche Brücken sie zuerst prüfen, "
        "instand setzen oder ersetzen",
        "Wo stehen unsere Brücken im Vergleich zu anderen Betreibern?",
        "Dafür braucht es **dieselbe Kennzahl** für beide Bestände: die Einsturzwahrscheinlichkeit P_{c}",
    ], size=20, spacing=14)
    for i, (number, label, fill, color) in enumerate([
            (thousands(n["n_nbi"]), "Strassenbrücken USA\nNational Bridge Inventory (NBI) 2024",
             NBI_LIGHT, NBI),
            (thousands(n["n_astra"]), "Nationalstrassenbrücken Schweiz\nASTRA, Datenbank KUBA",
             ASTRA_LIGHT, ASTRA)]):
        y = TOP + 0.15 + i * 1.6
        card(slide, 7.45, y, 5.4, 1.4, fill)
        text_box(slide, 7.6, y + 0.1, 2.5, 1.2, number, size=36, color=color, bold=True,
                 anchor=MSO_ANCHOR.MIDDLE)
        text_box(slide, 10.0, y + 0.1, 2.8, 1.2, label.split("\n"), size=14, color=INK,
                 anchor=MSO_ANCHOR.MIDDLE, spacing=2)
    card(slide, LEFT, 4.65, WIDTH, 0.95, SLATE,
         "**Hauptfrage:** Wie unterscheidet sich die Einsturzwahrscheinlichkeit amerikanischer und "
         "Schweizer Strassenbrücken – und warum?", size=20, color=WHITE, align=PP_ALIGN.LEFT)
    x = LEFT
    for i, section in enumerate(SECTIONS):
        card(slide, x, 5.8, 2.95, 0.55, LIGHT, f"**{i + 1}**  {section}", size=18, color=SLATE)
        x += 3.137
    notes(slide, """
        [1:00–2:15] Erhaltungsmanagement (Hinweis Betreuer): begrenzte Mittel, Priorisierung nötig.
        Grössenordnung: Die Kunstbauten der Nationalstrassen haben rund 26.3 Mrd. Franken Wiederbeschaffungswert; in den USA war 2012 laut ASCE etwa jede neunte Brücke strukturell mangelhaft.
        Idee: von anderen Betreibern lernen – dazu muss man die Bestände mit derselben Kennzahl vergleichen.
        Einsturzwahrscheinlichkeit P_c = Wahrscheinlichkeit, dass eine Brücke innerhalb eines Jahres einstürzt.
        Zwei Bestände: rund 476 000 US-Brücken (ohne Durchlässe) gegenüber 4 336 Brücken der Schweizer Nationalstrassen – Faktor 110.
        Ungleiche Abgrenzung offen ansprechen: ASTRA = nur Nationalstrassen (ein Betreiber), NBI = ganzes öffentliches Netz, aber erst ab 6.1 m. In welche Richtung das wirkt, ist offen.
        Hauptfrage vorlesen, Ablauf in vier Teilen.
        """)


def slide_method(prs):
    slide = content_slide(prs, "Einsturzwahrscheinlichkeit aus Datenbank-Merkmalen", "Methode")
    text_box(slide, LEFT, TOP - 0.05, WIDTH, 0.5,
             "P_{c} = Wahrscheinlichkeit, dass eine Brücke innerhalb eines Jahres einstürzt "
             "(10^{-4} = 1 von 10 000)", size=18, color=INK)
    y, h = 2.2, 2.0
    card(slide, LEFT, y, 2.0, h, SLATE, ["**Grundwert**", "Zustand 70 %", "Alter 30 %",
                                         "10^{-6} bis 5·10^{-5}"], size=16, color=WHITE)
    text_box(slide, 2.52, y, 0.35, h, "×", size=36, color=SLATE, align=PP_ALIGN.CENTER,
             anchor=MSO_ANCHOR.MIDDLE)
    chips = [("K_{1}", "menschliche Fehler", "Normjahr", "0.5 – 9"),
             ("K_{3}", "statisches", "System", "0.014 – 1"),
             ("K_{6}", "Überführung", "(Wasser, Verkehr)", "1 – 8.7"),
             ("K_{7}", "Spannweite", "", "0.71 – 0.85"),
             ("K_{8}", "Brückentyp", "", "0.4 – 3"),
             ("K_{9}", "Baustoff", "", "1 – 6.67")]
    x = 2.9
    for symbol, line1, line2, values in chips:
        card(slide, x, y, 1.27, h, LIGHT)
        text_box(slide, x, y + 0.08, 1.27, 0.5, symbol, size=24, color=SLATE, bold=True,
                 align=PP_ALIGN.CENTER)
        text_box(slide, x, y + 0.62, 1.27, 0.75, [line1, line2], size=13, color=INK,
                 align=PP_ALIGN.CENTER, spacing=0)
        text_box(slide, x, y + 1.45, 1.27, 0.45, values, size=15, color=INK, bold=True,
                 align=PP_ALIGN.CENTER)
        x += 1.34
    text_box(slide, x - 0.02, y, 0.35, h, "=", size=36, color=SLATE, align=PP_ALIGN.CENTER,
             anchor=MSO_ANCHOR.MIDDLE)
    card(slide, x + 0.36, y, RIGHT - x - 0.36, h, YELLOW, ["**P_{c}**", "pro Jahr"], size=22)
    text_box(slide, LEFT, 4.55, WIDTH, 1.9, [
        "Korrekturfaktoren aus Einsturzstatistiken (Proske et al. 2020) – keine Statik nötig",
        "Alle Merkmale stehen in der Datenbank des Betreibers",
        "Fehlt eine Angabe, gilt der ungünstigste Wert («Strafwert»)",
    ], size=20, spacing=10)
    notes(slide, """
        [2:15–3:15] Idee der Methode (Proske et al. 2020, ASTRA-Bericht): keine Nachrechnung jeder Brücke.
        Grundwert aus Zustand und Alter, multipliziert mit Korrekturfaktoren aus Einsturzstatistiken.
        Faktor > 1 = ungünstiger, < 1 = günstiger. Beispiele: Durchlaufträger 0.014 (sehr günstig), Stahl 5.67, Brücken vor 1967 K_1 = 9.
        Robustheit K_11 und Erdbeben K_13 in dieser Arbeit = 1.
        Strafwert: fehlende Angabe → ungünstigster Wert (wichtig für später!).
        """)


def slide_example(prs, n):
    example = n["example"]
    astra, nbi = example.loc["ASTRA"], example.loc["NBI"]
    ratio = nbi["pc"] / astra["pc"]
    slide = content_slide(prs, "Zwei Brücken, gleiche Methode: Faktor "
                          + f"{ratio:,.0f}".replace(",", " "), "Methode")
    columns = [("Grundwert", "pf_k4"), ("K_{1}", "k1"), ("K_{3}", "k3"), ("K_{6}", "k6"),
               ("K_{7}", "k7"), ("K_{8}", "k8"), ("K_{9}", "k9"), ("P_{c}/Jahr", "pc")]
    # Column widths: the two value columns (Grundwert, P_c) are wider; the table ends at the
    # common right margin RIGHT like all other slides.
    wide, w, gap = 1.32, 0.98, 0.06
    widths = [wide if i in (0, 7) else w for i in range(len(columns))]
    x0 = RIGHT - sum(widths) - gap * (len(columns) - 1)
    lefts = [x0 + sum(widths[:i]) + gap * i for i in range(len(columns))]
    label_width = x0 - 0.11 - LEFT
    for i, (header, _) in enumerate(columns):
        width, x = widths[i], lefts[i]
        text_box(slide, x, 1.55, width, 0.45, header, size=15, color=SLATE, bold=True,
                 align=PP_ALIGN.CENTER)
    rows = [(astra, "Schweiz (ASTRA)", f"Beton, Durchlaufträger, Baujahr {astra['baujahr']:.0f}, "
                                       f"über Strasse, Zustand {astra['zustandsklasse']:.0f}",
             ASTRA, ASTRA_LIGHT),
            (nbi, "USA (NBI)", f"Stahl, Einfeldträger, Baujahr {nbi['baujahr']:.0f}, "
                               f"über Wasser, Zustand {nbi['zustandsklasse']:.0f}", NBI, NBI_LIGHT)]
    for r, (bridge, label, description, color, light) in enumerate(rows):
        y = 2.1 + r * 1.35
        text_box(slide, LEFT, y, label_width, 1.15, [f"**{label}**", description], size=15,
                 color=INK, anchor=MSO_ANCHOR.MIDDLE, spacing=2)
        for i, (_, column) in enumerate(columns):
            width, x = widths[i], lefts[i]
            value = bridge[column]
            text = sci(value) if column in ("pf_k4", "pc") else f"{value:g}"
            fill = color if column == "pc" else light
            card(slide, x, y, width, 1.15, fill, text, size=18 if column != "pc" else 17,
                 color=WHITE if column == "pc" else INK, bold=column == "pc")
    text_box(slide, LEFT, 5.0, WIDTH, 1.5, [
        "Grösste Unterschiede: **K_{3}** (Einfeldträger statt Durchlaufträger), "
        "**K_{1}** (Baujahr vor 1967) und **K_{9}** (Stahl)",
        "Beide Brücken sind reale Brücken aus den Datensätzen",
    ], size=18, spacing=8)
    ratio_text = f"{ratio:,.0f}".replace(",", " ")
    notes(slide, f"""
        [3:15–4:00] Rechenbeispiel, damit die Faktoren greifbar werden. (Puffer: bei Zeitnot nur kurz zeigen.)
        Oben eine typische Schweizer Autobahn-Überführung: Beton, Durchlaufträger, 1994 → sehr kleiner Wert {sci(astra['pc'])}.
        Unten eine alte US-Stahlbrücke über einen Fluss, Einfeldträger, 1958 → {sci(nbi['pc'])}.
        Der Grundwert unterscheidet sich nur um Faktor 2 – die Korrekturfaktoren machen den Unterschied (rund {ratio_text}-mal).
        """.replace("^{", "^").replace("}", ""))


def slide_mapping(prs):
    slide = content_slide(prs, "Von den US-Daten zur Schweizer Methode", "Methode")
    rows = [("Baustoff (Item 43A): 3 «Steel»", "Stahl  →  K_{9} = 5.67", False),
            ("Brückentyp (Item 43B): 04 «Tee Beam»", "Plattenbalken  →  K_{8} = 0.5", False),
            ("Zustandsnote 0–9", "Zustandsklasse 1–5", False),
            ("nur Baujahr (kein Normjahr)", "Schweizer Normgeneration  →  K_{1}", True)]
    text_box(slide, LEFT, TOP, 3.6, 0.4, "NBI (USA)", size=16, color=NBI, bold=True)
    text_box(slide, 4.75, TOP, 3.6, 0.4, "Schweizer Kategorie", size=16, color=ASTRA, bold=True)
    for i, (left, right, highlight) in enumerate(rows):
        y = TOP + 0.45 + i * 1.08
        card(slide, LEFT, y, 3.6, 0.85, NBI_LIGHT, left, size=16, line=YELLOW if highlight else None)
        arrow = slide.shapes.add_shape(MSO_SHAPE.RIGHT_ARROW, Inches(4.17), Inches(y + 0.25),
                                       Inches(0.5), Inches(0.35))
        arrow.fill.solid()
        arrow.fill.fore_color.rgb = SLATE
        arrow.line.fill.background()
        card(slide, 4.75, y, 3.6, 0.85, ASTRA_LIGHT, right, size=16,
             line=YELLOW if highlight else None)
    text_box(slide, LEFT, 6.0, 8.2, 0.5, "Wichtigste Vereinfachung: K_{1} aus dem Baujahr",
             size=16, color=SLATE, bold=True)
    card(slide, 8.85, TOP + 0.45, 4.0, 4.1, LIGHT)
    text_box(slide, 9.05, TOP + 0.6, 3.65, 3.9, [
        "**Eigene Python-Pipeline**",
        "Zuordnung als Tabellen, jede Annahme dokumentiert",
        "Kontrolle: ASTRA-Ergebnisse identisch mit dem Referenzprogramm (bis auf 17 Brücken ohne Jahr)",
        "476 122 Brücken in rund 1 Sekunde",
    ], size=17, spacing=12)
    notes(slide, """
        [4:00–5:00] Problem: Das NBI beschreibt Brücken anders als die Schweizer Datenbank KUBA.
        Jedes Merkmal einer Schweizer Kategorie zuordnen – Beispiele Baustoff und Brückentyp (Codes aus dem FHWA Coding Guide).
        Zustand: US-Noten 0–9 in Schweizer Klassen 1–5 umgerechnet (Umrechnung vom Betreuer).
        Wichtigste Vereinfachung: Das NBI hat kein Normjahr → Schweizer Normgenerationen mit dem Baujahr.
        Kontrolle der eigenen Umsetzung: für ASTRA dieselben Werte wie das Referenzprogramm; ganze USA in rund 1 s.
        """)


def slide_age(prs):
    slide = content_slide(prs, "Jede dritte US-Brücke ist vor 1967 gebaut", "Bestände")
    picture(slide, FIGURES / "baujahr.png", LEFT, TOP + 0.1)
    text_box(slide, LEFT, 6.1, WIDTH, 0.5, "USA 33 %, Schweiz 17 % vor 1967 – dort gilt der "
             "Höchstwert für menschliche Fehler (K_{1} = 9)", size=18, color=SLATE)
    notes(slide, """
        [5:00–5:45] Ab hier: Wie unterscheiden sich die beiden Bestände?
        USA: Brücken aus allen Jahrzehnten, viele sehr alte (33 % vor 1967). Schweiz: Nationalstrassen vor allem 1960–1980 gebaut (17 % vor 1967).
        Im Median sind beide etwa gleich alt (48 bzw. 51 Jahre) – der Unterschied liegt bei den ganz alten Brücken.
        """)


def slide_material_system(prs):
    slide = content_slide(prs, "USA: viel mehr Stahl, weniger Durchlaufträger", "Bestände",
                          layout=L_TWO)
    remove_placeholder(slide, 20)
    remove_placeholder(slide, 21)
    picture(slide, FIGURES / "baustoff.png", LEFT, TOP + 0.05)
    picture(slide, FIGURES / "tragsystem.png", 6.83, TOP + 0.05)
    for idx, text in [(1, "Stahl: K_{9} = 5.67 (Beton = 1); fehlender Baustoff bei ASTRA: "
                          "Strafwert 6.67"),
                      (18, "Durchlaufträger: K_{3} = 0.014, Einfeldträger: K_{3} = 1")]:
        frame = slide.placeholders[idx].text_frame
        frame.text = ""
        add_runs(frame.paragraphs[0], text, 16, INK)
    notes(slide, """
        [5:45–6:45] Zwei Merkmale, die später den Unterschied erklären.
        Baustoff: In den USA ein Drittel Stahlbrücken, in der Schweiz fast nur Beton. Bei 11 % der ASTRA-Brücken fehlt der Baustoff → Strafwert.
        Tragsystem: Durchlaufträger sind statisch unbestimmt und sehr günstig (Faktor 0.014). In der Schweiz ein Drittel, in den USA nur ein Fünftel; dafür in den USA viele Einfeldträger.
        «kein Balken» = Platten, Rahmen, Bögen usw. – dort gilt K_3 nicht.
        """)


def slide_condition(prs):
    slide = content_slide(prs, "US-Brücken: schlechterer Zustand – mit wenig Einfluss", "Bestände")
    picture(slide, FIGURES / "zustand.png", LEFT, TOP + 0.1)
    text_box(slide, LEFT, 5.95, WIDTH, 0.6, "Der Zustand wirkt nur über den Grundwert – "
             "dort überwiegt der Altersanteil", size=18, color=SLATE)
    notes(slide, """
        [Puffer – bei Zeitnot weglassen]
        Zustand: USA 29 % in Klasse 3 bis 5, Schweiz 8.5 %.
        Trotzdem kaum Einfluss auf P_c: Der Zustand geht nur in den Grundwert ein, und dort ist der Altersanteil meist deutlich grösser als der Zustandsanteil (Gewichtung 0.3 zu 0.7).
        Vereinfachende Festlegung der Methode (Betreuer) – siehe Ausblick.
        """)


def slide_histogram(prs, n, step: int):
    if step == 1:
        title = "Einsturzwahrscheinlichkeit aller Brücken im Vergleich"
    else:
        title = "Doppelt so viele US-Brücken ab 10^{-3} pro Jahr"
    slide = content_slide(prs, title, "Ergebnisse")
    picture(slide, FIGURES / f"histogramm_basisfall_{step}.png", LEFT, TOP + 0.1)
    if step == 2:
        text_box(slide, LEFT, 6.1, WIDTH, 0.5,
                 f"Median: USA {sci(n['median_nbi'])}, Schweiz {sci(n['median_astra'])} pro Jahr "
                 f"→ {n['median_ratio']:.2f}-mal so hoch", size=18, color=SLATE)
        notes(slide, f"""
            [7:15–8:00] Jetzt den gelben Bereich zeigen: ab 10^-3 pro Jahr = hohe Einsturzwahrscheinlichkeit.
            USA {n['high_nbi']:.1f} %, Schweiz {n['high_astra']:.1f} % → rund doppelt so viele.
            Median nur 1.47-mal so hoch: Der Unterschied liegt vor allem bei den hohen Werten.
            Median = typische Brücke; der Mittelwert bestimmt die erwartete Zahl der Einstürze und ist 3.14-mal so hoch, weil wenige sehr hohe Werte ihn hochziehen.
            Auflösung der Umfrage (Teil 1): Wer USA gesagt hat, liegt richtig – aber warum?
            """)
    else:
        notes(slide, """
            [6:45–7:15] Abbildung erklären, bevor die Aussage kommt: x-Achse Zehnerpotenzen (10^-5 = 1 zu 100 000), y-Achse Anteil der Brücken.
            Blau USA, orange Schweiz. Beide Verteilungen liegen grösstenteils zwischen 10^-6 und 10^-3.
            «Was fällt auf?» – kurz wirken lassen, dann nächste Folie.
            """)


def slide_factors(prs):
    slide = content_slide(prs, "Tragsystem und Baustoff machen den Unterschied", "Ergebnisse")
    picture(slide, FIGURES / "faktorbeitrag.png", LEFT, TOP + 0.15)
    text_box(slide, LEFT, 6.1, WIDTH, 0.5, "USA: 19 % Durchlaufträger (Schweiz 33 %) und 33 % Stahl "
             "(Schweiz 1 %)", size=18, color=SLATE)
    notes(slide, """
        [8:00–9:00] Welcher Faktor verursacht den Unterschied? Pro Faktor: wie viel ungünstiger in den USA (geometrisches Mittel).
        Grösster Beitrag: Tragsystem 1.80 (weniger Durchlaufträger) und Baustoff 1.50 (viel Stahl).
        Zustand/Alter und K_1 sind für die USA sogar günstiger – in der Schweiz fallen viele Brücken über das Normjahr in die Klasse 1967–1972.
        Alle Faktoren multipliziert: 2.09.
        """)


def slide_material_median(prs):
    slide = content_slide(prs, "Gleicher Baustoff – ähnliche Einsturzwahrscheinlichkeit", "Ergebnisse")
    picture(slide, FIGURES / "baustoff_median.png", LEFT, TOP + 0.1)
    text_box(slide, LEFT, 6.1, WIDTH, 0.5, "Der Unterschied liegt in der Zusammensetzung der "
             "Bestände", size=18, color=SLATE)
    notes(slide, """
        [9:00–9:45] Kernaussage: Vergleicht man nur Betonbrücken oder nur Stahlbrücken, liegen beide Länder nahe beieinander.
        Der Gesamtunterschied entsteht, weil die USA viel mehr alte, statisch bestimmte Stahl- und Holzbrücken haben.
        Nach Gruppen noch deutlicher: Bei Durchlaufträgern liegen die USA sogar tiefer (Median 0.73-mal); bei alten Brücken ohne Durchlaufwirkung (vor 1973) erreichen 58.6 % der US-Brücken 10^-3 oder mehr, in der Schweiz 26.1 %.
        Vorsicht: Bei ASTRA nur 25 Stahl- und 27 Holz-/Mauerwerksbrücken (n beachten).
        """)


def slide_map(prs, n):
    states = n["states"]
    slide = content_slide(prs, "Grosse Unterschiede zwischen den Bundesstaaten", "Ergebnisse")
    picture(slide, RESULTS / "auswertung_bundesstaaten" / "abbildungen" / "karte_bundesstaaten.png",
            LEFT, TOP, h=5.3)
    lowest = list(states["tiefste"])[:2]
    text_box(slide, 8.45, TOP + 0.4, 4.4, 4.6, [
        f"**{states['anzahl_unter_astra']} von {states['staaten_und_gebiete']}** Staaten und "
        f"Gebieten liegen unter dem ASTRA-Median "
        f"({states['anteil_bruecken_unter_astra']:.0%} der US-Brücken)".replace("%", " %"),
        "Farbe: Median des Staats / Median ASTRA – rot höher, grau gleich, blau tiefer",
        "Höchste Werte im Nordosten (DC, Massachusetts, New Jersey, Vermont)",
        f"Tiefste: {lowest[0]}, {lowest[1]}",
        f"Je älter der Bestand, desto höher (Rangkorrelation "
        f"{states['rangkorrelation_mit_median']['median_alter']:.2f})",
    ], size=18, spacing=14)
    notes(slide, """
        [9:45–10:30] Die USA sind nicht einheitlich: Farbe = Median des Staats im Verhältnis zum ASTRA-Median.
        Grau = etwa gleich wie die Schweiz; rot = höher; blau = tiefer.
        Nordosten mit alten Brücken am höchsten, junge Staaten im Westen und Süden ähnlich wie die Schweiz.
        Die 14 Staaten unter dem ASTRA-Median umfassen 38 % aller US-Brücken. Spanne vom 0.25-Fachen (Nevada) bis zum 15.8-Fachen (DC, nur 250 Brücken); Zusammenhang mit dem Alter (Rangkorrelation 0.74) und dem Stahlanteil (0.59).
        Ursachen nicht vertieft untersucht (Ausblick).
        """)


def slide_robustness(prs):
    slide = content_slide(prs, "Die Grundaussage hält, der genaue Faktor nicht", "Belastbarkeit")
    picture(slide, FIGURES / "robustheit.png", LEFT, TOP + 0.15)
    text_box(slide, LEFT, 5.35, WIDTH, 1.2, [
        "Anteil ab 10^{-3}: in **allen** Varianten in den USA höher (mindestens 1.46-mal)",
        "Median-Verhältnis: hängt stark an Strafwerten, K_{1}-Grenzen und Brückentypen",
    ], size=18, spacing=8)
    notes(slide, """
        [10:30–11:30] Sensitivitätsanalyse: jede Annahme einzeln geändert (14 Varianten) plus zwei ungünstige Kombinationen.
        Jeder Punkt = eine Variante; gelb = Basisfall.
        Oben: Anteil der Brücken ab 10^-3 – immer rechts von 1, also robust.
        Unten: Median-Verhältnis schwankt von 0.65 bis 3.50, kehrt sich in den Kombinationen sogar um.
        Grösster Einfluss: Strafwerte für fehlende Angaben (treffen fast nur ASTRA), K_1-Grenzen, Zuordnung der Brückentypen.
        Nicht geprüft: Korrelationen zwischen den Faktoren.
        """)


def slide_plausibility(prs):
    slide = content_slide(prs, "Absolutwerte rund 25- bis 36-mal zu hoch", "Belastbarkeit")
    picture(slide, FIGURES / "plausibilisierung.png", LEFT, TOP + 0.05)
    text_box(slide, LEFT, 6.0, WIDTH, 0.7, [
        "Schweiz: ASTRA-Mittelwert 30- bis 46-mal über den beobachteten Einstürzen "
        "(Proske & Gasparini 2026)",
    ], size=16, color=SLATE)
    notes(slide, """
        [11:30–12:30] Stimmen die Zahlen absolut? Vergleich mit beobachteten US-Einstürzen 2000–2012 (Taricska 2014).
        Berechnet rund 25- bis 36-mal mehr Einstürze als beobachtet; Stahl und Holz stärker überschätzt als Beton.
        Konkret USA: 933 berechnete gegenüber 26 beobachteten Einstürzen pro Jahr. Die Verhältnisse stimmen aber: Stahlbrücken stürzen beobachtet 5.7-mal so häufig ein wie Betonbrücken, die berechneten Mediane liegen 6.3-mal auseinander.
        Schweiz (Proske & Gasparini 2026): seit 2000 im Mittel mehr als 1 Einsturz pro Jahr bei rund 55 000 Brücken, also rund 2·10^-5; ASTRA-Mittelwert 30- bis 46-mal höher. Einstürze meist im ländlichen Raum, selten Autobahnbrücken.
        Beobachtete Zahlen eher zu tief (kleine Brücken werden kaum gemeldet).
        Folgerung: Methode nur für relative Vergleiche verwenden – wie von den Autoren der Methode festgehalten.
        """)


def slide_conclusion(prs, n):
    slide = content_slide(prs, "Fazit", None)
    points = [
        f"**Mehr US-Brücken mit hoher Einsturzwahrscheinlichkeit:** {n['high_nbi']:.0f} % gegenüber "
        f"{n['high_astra']:.0f} % ab 10^{{-3}} pro Jahr – robust gegenüber allen geprüften Annahmen",
        "**Ursache ist der Bestand:** alte, statisch bestimmte Stahl- und Holzbrücken – "
        "bei gleichem Baustoff ähnliche Werte",
        "**Nur relativ deuten:** Absolutwerte rund 30-mal zu hoch",
    ]
    for i, point in enumerate(points):
        y = TOP + 0.2 + i * 1.15
        card(slide, LEFT, y + 0.1, 0.7, 0.7, YELLOW, f"**{i + 1}**", size=24, color=INK,
             shape=MSO_SHAPE.OVAL)
        text_box(slide, LEFT + 0.95, y, WIDTH - 0.95, 1.0, point, size=20, anchor=MSO_ANCHOR.MIDDLE)
    card(slide, LEFT, 4.95, WIDTH, 1.3, SLATE, [
        "**Für das Erhaltungsmanagement:** Datenbanken angleichen",
        "NBI: Normjahr erfassen · ASTRA: Überführung und Baustoff vollständig erfassen",
    ], size=18, color=WHITE, align=PP_ALIGN.LEFT)
    notes(slide, """
        [12:30–14:00] Klammer zur Umfrage: «Die Mehrheit hatte recht – aber nicht, weil US-Brücken desselben Typs schlechter sind, sondern weil der Bestand anders zusammengesetzt ist.»
        Drei Punkte zusammenfassen. Hinweis: Korrelationen zwischen den Faktoren nicht geprüft.
        Take-Home-Message: Ein Vergleich zwischen Betreibern ist möglich – die Unterschiede liegen im Bestand, und die Datenqualität bestimmt, wie genau der Vergleich ist.
        Ausblick in einem Satz: Methode an beobachtete Einstürze kalibrieren; US-Normgenerationen für K_1.
        """)


def add_qr_card(slide):
    """QR code to report and handout on the closing slide, in a white card right of the text box.

    The text box of the layout is narrowed so that the card ends at the common right margin RIGHT.
    """
    box = next(p for p in slide.placeholders if p.placeholder_format.idx == 19)
    # Read the inherited position first: setting one value on a placeholder resets the others.
    left, top, height = box.left, box.top, box.height
    gap, card_width, size = 0.25, 3.5, 2.3
    x = RIGHT - card_width
    box.left, box.top, box.width, box.height = left, top, Inches(x - gap) - left, height
    y = top / 914400
    card(slide, x, y, card_width, height / 914400, WHITE, shape=MSO_SHAPE.RECTANGLE)
    slide.shapes.add_picture(str(QR_CODE), Inches(x + (card_width - size) / 2),
                             Inches(y + 0.15), Inches(size), Inches(size))
    text_box(slide, x, y + 0.15 + size + 0.05, card_width, 0.45,
             "Bericht und Handout", size=16, color=SLATE, align=PP_ALIGN.CENTER)


def slide_discussion(prs):
    slide = prs.slides.add_slide(prs.slide_layouts[L_PHOTO_TEXT])
    slide.placeholders[16].insert_picture(str(PHOTO))
    body = slide.placeholders[19].text_frame
    body.text = ""
    add_runs(body.paragraphs[0], "Fragen und Diskussion", 32, SLATE)
    paragraph = body.add_paragraph()
    paragraph.space_before = Pt(14)
    add_runs(paragraph, "Sollte die Methode an beobachtete Einstürze angepasst werden?", 20, INK)
    add_qr_card(slide)
    notes(slide, """
        [14:00–15:00] Danke, Überleitung zur Diskussion.
        Einstiegsfrage, falls niemand fragt: «Sollte man die Methode an die beobachteten Einsturzhäufigkeiten kalibrieren – und was würde sich dann am Vergleich ändern?»
        Backup-Folien hinter den Quellen: Faktortabelle, Zustand, K_1, Sensitivität, Gipfel, Grenzen, Empfehlungen, Rangliste, fehlende Angaben.
        """)


def slide_sources(prs):
    slide = content_slide(prs, "Quellen", None)
    text_box(slide, LEFT, TOP, WIDTH, 5.3, [
        "Proske, D.; Hostettler, S.; Friedl, H. (2020): Korrekturfaktoren der Einsturzwahrscheinlichkeit "
        "von Brücken. Beton- und Stahlbetonbau 115(2), 128–135",
        "Proske, D.; Sarokhan, S. (2026): Vergleich der Einsturzwahrscheinlichkeit der Brücken zweier "
        "Infrastrukturbetreiber. Beton- und Stahlbetonbau 121(2), 151–158",
        "Proske, D.; Standtke, R. (2025): ASTRA-Bericht 82025. Unveröffentlichter Entwurf, BFH/ASTRA",
        "Proske, D.; Gasparini, I. (2026): Entwicklung der Brückeneinsturzhäufigkeit in der Schweiz. "
        "Beton- und Stahlbetonbau (im Druck)",
        "Taricska, M. R. (2014): An analysis of recent bridge failures in the United States "
        "(2000–2012). Master's thesis, The Ohio State University",
        "Daten: FHWA National Bridge Inventory 2024 (alle Staaten); ASTRA, Auszug aus der Datenbank "
        "KUBA; Kartengrundlage: U.S. Census Bureau, Cartographic Boundary File 2024",
        "Foto: Eingestürzte Visletto-Brücke im Maggiatal, 2024 (Stephan Wüthrich/BFH)",
        "Alle Diagramme: eigene Darstellung",
    ], size=14, spacing=8)
    notes(slide, "Quellenfolie (nicht vortragen).")


# ---------------------------------------------------------------- backup

def slide_divider(prs):
    slide = prs.slides.add_slide(prs.slide_layouts[L_DIVIDER])
    title = slide.shapes.title
    title.text_frame.text = ""
    add_runs(title.text_frame.paragraphs[0], "Backup", 30, WHITE)
    subtitle = slide.placeholders[1].text_frame
    subtitle.text = ""
    add_runs(subtitle.paragraphs[0], "Zusatzfolien für die Diskussion", 18, WHITE)
    add_slide_number(slide)


def backup_factor_table(prs):
    slide = content_slide(prs, "Backup: Korrekturfaktoren im Basisfall", None)
    rows = [("Faktor", "Merkmal", "Werte"),
            ("Grundwert", "Zustand, Alter", "0.7 · H_{1}(Zustandsklasse) + 0.3 · H_{2}(Alter)"),
            ("K_{1}", "Normjahr (NBI: Baujahr)", "vor 1967: 9 · bis 1972: 6 · bis 1978: 4 · bis 1984: 2 · "
                                                 "bis 2002: 1 · ab 2003: 0.5"),
            ("K_{3}", "Tragsystem (nur Balken)", "Durchlaufträger 0.014 · Einfeld-/Gerberträger 1"),
            ("K_{6}", "Überführung", "Wasser 8.7 · Verkehr 5 · Natur/Leitungen 1 · fehlend 8.7"),
            ("K_{7}", "Spannweite", "0.71 bis 0.85 (0.7 + 5 · H_{3})"),
            ("K_{8}", "Brückentyp", "Platte, Plattenbalken, Rahmen 0.5 · Balken 1 · Bogen 2 · "
                                    "Andere, Hängebrücke 3 · unbekannt 0.4"),
            ("K_{9}", "Baustoff", "Beton, Verbund 1 · Stahl 5.67 · Holz, Mauerwerk, Sonstiges 6.67"),
            ("K_{11}, K_{13}", "Robustheit, Erdbeben", "1 (K_{11} in K_{1} enthalten; Erdbeben nicht "
                                                       "betrachtet)")]
    table = slide.shapes.add_table(len(rows), 3, Inches(LEFT), Inches(TOP),
                                   Inches(WIDTH), Inches(0.5 * len(rows))).table
    for c, width in enumerate([1.6, 3.0, WIDTH - 4.6]):
        table.columns[c].width = Inches(width)
    for r, row in enumerate(rows):
        for c, value in enumerate(row):
            cell = table.cell(r, c)
            cell.text = ""
            cell.fill.solid()
            cell.fill.fore_color.rgb = SLATE if r == 0 else (LIGHT if r % 2 else WHITE)
            add_runs(cell.text_frame.paragraphs[0], value, 15, WHITE if r == 0 else INK, bold=r == 0)
    notes(slide, "Faktorwerte aus mappings/faktoren.csv und klassengrenzen.csv (ASTRA-Bericht, Referenzprogramm).")


def backup_condition(prs):
    slide = content_slide(prs, "Backup: Grundwert und Umrechnung der Zustandsnoten", None)
    picture(slide, RESULTS / "grundlagen" / "grundwert_alter_zustand.png", LEFT, TOP + 0.1, w=7.6)
    rows = [("NBI-Note", "ASTRA-Klasse"), ("9, 8", "1"), ("7, 6", "2"), ("5", "3"), ("4, 3", "4"),
            ("2, 1, 0", "5")]
    table = slide.shapes.add_table(len(rows), 2, Inches(8.6), Inches(TOP + 0.1),
                                   Inches(4.2), Inches(0.5 * len(rows))).table
    for r, row in enumerate(rows):
        for c, value in enumerate(row):
            cell = table.cell(r, c)
            cell.text = ""
            cell.fill.solid()
            cell.fill.fore_color.rgb = SLATE if r == 0 else (LIGHT if r % 2 else WHITE)
            add_runs(cell.text_frame.paragraphs[0], value, 16, WHITE if r == 0 else INK, bold=r == 0)
    text_box(slide, 8.6, TOP + 3.3, 4.2, 1.6, ["Massgebend ist die tiefste Note von Fahrbahn, "
             "Überbau, Unterbau", "Umrechnung vom Betreuer (A18), Note 0 → 5 (A20)"], size=14)
    notes(slide, "Grundwert P_f·K_4 = 0.7·H1 + 0.3·H2: der Altersanteil überwiegt meist. Zustandsumrechnung: mappings/zustand_nbi_astra.csv.")


def backup_k1(prs):
    numbers = json.loads((RESULTS / "k1_vereinfachung" / "kennwerte.json").read_text())
    slide = content_slide(prs, "Backup: K_{1} mit dem Baujahr statt dem Normjahr", None)
    change = numbers["astra_median_pc_nur_baujahr"] / numbers["astra_median_pc_basisfall"] - 1
    text_box(slide, LEFT, TOP + 0.1, WIDTH, 4.8, [
        "Das NBI enthält kein Normjahr, nur das Lastmodell → Schweizer Normgenerationen mit dem Baujahr",
        f"Test bei ASTRA mit nur dem Baujahr: Median {change:+.0%} "
        f"({sci(numbers['astra_median_pc_basisfall'])} → {sci(numbers['astra_median_pc_nur_baujahr'])})",
        "Klassengrenzen für die USA ±5 Jahre verschoben: Median-Verhältnis 1.19 bis 2.38",
        "Besser wären Klassen nach amerikanischen Normausgaben (AASHTO) – dafür fehlt eine Quelle (Ausblick)",
    ], size=20, spacing=16)
    notes(slide, "Zahlen: results/k1_vereinfachung/kennwerte.json, results/sensitivitaet/kennwerte.csv (k1_grenzen_minus5/plus5).")


def backup_figure(prs, title: str, path: Path, note: str, height: float = 5.2):
    slide = content_slide(prs, title, None)
    picture(slide, path, LEFT, TOP, h=height)
    notes(slide, note)


def backup_limits(prs):
    slide = content_slide(prs, "Backup: Grenzen der Methode und der Daten", None)
    text_box(slide, LEFT, TOP + 0.1, WIDTH, 4.9, [
        "Faktoren werden multipliziert, als wären sie unabhängig – Korrelationen nicht berücksichtigt",
        "Gebrauchstauglichkeit und Korrelation der Grenzzustände nicht berücksichtigt – beide würden P_{c} senken",
        "Abgrenzung der Bestände: NBI ohne Brücken unter 6.1 m, ASTRA nur Nationalstrassen",
        "Zustandsklassen in beiden Ländern nach eigenen Vorschriften ermittelt",
        "Beobachtete Einstürze unvollständig erfasst (kleine Brücken, ländlicher Raum)",
    ], size=20, spacing=14)
    notes(slide, "Siehe Bericht Kap. 7.3 (Grenzen der Methode und der Daten).")


def backup_recommendations(prs):
    slide = content_slide(prs, "Backup: Empfehlungen zur Datenharmonisierung", None)
    text_box(slide, LEFT, TOP + 0.1, WIDTH, 4.9, [
        "**ASTRA:** Überführung vollständig erfassen (fehlt bei 79 %)",
        "**ASTRA:** Baustoff ergänzen (459 Brücken ohne Angabe; ohne Strafwert sinkt der Anteil ab "
        "10^{-3} von 11.8 % auf 7.5 %)",
        "**NBI:** Bemessungsnorm erfassen – würde die K_{1}-Vereinfachung überflüssig machen",
        "**Beide:** Tragsystem und Querschnitt getrennt erfassen, Durchlaufwirkung für alle Baustoffe",
        "**Beide:** «nicht erfasst» und «nicht zutreffend» unterscheiden",
    ], size=20, spacing=14)
    notes(slide, "Bericht Kap. 7.4: sieben Ansatzpunkte, hier fünf zusammengefasst.")


def backup_penalties(prs):
    slide = content_slide(prs, "Backup: Fehlende Angaben und Strafwerte", None)
    picture(slide, FIGURES / "strafwerte.png", LEFT, TOP + 0.1)
    text_box(slide, LEFT, TOP + 4.6, WIDTH, 0.9, [
        "Fehlende Angaben erhalten den ungünstigsten Wert und betreffen fast nur ASTRA "
        "→ der Basisfall ist für den Vergleich vorsichtig",
    ], size=18)
    notes(slide, """Kap. 3 (fehlende Angaben) und Kap. 6 (Variante ohne Strafwerte, Zerlegung).
        Ohne alle drei Strafwerte: ASTRA-Median 0.42-fach, Anteil ab 10^-3 von 11.8 % auf 4.2 %; NBI-Median unverändert.
        Grösste Wirkung auf den Median: Überführung (allein 0.60-fach); auf den Anteil: Baustoff (11.8 % → 7.5 %).
        Was die 3 439 Brücken ohne «Überquert» tatsächlich überqueren, ist unbekannt (auch dem Betreuer).""")


def main() -> None:
    prs = Presentation(str(TEMPLATE))
    sample_slides = len(prs.slides)
    numbers = load_numbers()

    slide_title(prs)
    slide_question(prs)
    slide_motivation(prs, numbers)
    slide_method(prs)
    slide_example(prs, numbers)
    slide_mapping(prs)
    slide_age(prs)
    slide_material_system(prs)
    slide_condition(prs)
    slide_histogram(prs, numbers, 1)
    slide_histogram(prs, numbers, 2)
    slide_factors(prs)
    slide_material_median(prs)
    slide_map(prs, numbers)
    slide_robustness(prs)
    slide_plausibility(prs)
    slide_conclusion(prs, numbers)
    slide_discussion(prs)
    slide_sources(prs)

    slide_divider(prs)
    backup_factor_table(prs)
    backup_condition(prs)
    backup_k1(prs)
    backup_figure(prs, "Backup: Median-Verhältnis in allen Varianten",
                  RESULTS / "sensitivitaet" / "abbildungen" / "verhaeltnis_tornado.png",
                  "Tornado aus Kap. 6: Median NBI/ASTRA pro Variante mit 95-%-Vertrauensbereich.")
    backup_figure(prs, "Backup: Drei Gipfel – Durchlaufträger und Baujahr",
                  RESULTS / "auswertung_gruppen" / "abbildungen" / "histogramm_gipfel.png",
                  "Kap. 5.3.2: Gruppen Durchlaufträger, übrige ab 1973, übrige vor 1973; "
                  "grösster Unterschied bei alten Brücken ohne Durchlaufwirkung (Median-Verhältnis 2.85).",
                  height=4.6)
    backup_limits(prs)
    backup_recommendations(prs)
    backup_figure(prs, "Backup: Stabilität der Rangliste",
                  RESULTS / "sensitivitaet" / "abbildungen" / "rangliste_stabilitaet.png",
                  "Anhang: bester Rang und Spannweite der Ränge pro Brücke über alle Varianten. "
                  "Unterschied zu Proske & Sarokhan: dort zufällige Variation, hier einzelne Varianten kombiniert "
                  "→ diagonale Bänder.", height=5.0)
    backup_penalties(prs)

    delete_slides(prs, sample_slides)
    prs.save(str(OUTPUT))
    print(f"{len(prs.slides)} Folien gespeichert: {OUTPUT.name}")


if __name__ == "__main__":
    main()
