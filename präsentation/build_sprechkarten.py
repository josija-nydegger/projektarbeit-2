"""Build printable speaker cards (Sprechkarten) from the speaker notes of the slide deck.

The speaker notes in the pptx are the single source: this script reads them, writes them to
sprechkarten.json and compiles sprechkarten.typ into sprechkarten.pdf (A4 landscape, four
A6 cards per sheet, to be cut along the dashed lines). Each card shows a small picture of its
slide; for that the deck is exported to PDF with Microsoft PowerPoint.

Run from the project root with the presentation environment:
    präsentation/.venv/bin/python präsentation/build_sprechkarten.py
Option --ohne-export skips the PowerPoint export and reuses the existing deck PDF.
"""

import json
import re
import subprocess
import sys
from pathlib import Path

from pptx import Presentation

FOLDER = Path(__file__).resolve().parent
DECK = FOLDER / "Nydegger_2026_Einsturzwahrscheinlichkeit_NBI_ASTRA.pptx"
DECK_PDF = DECK.with_suffix(".pdf")
FONTS = FOLDER.parent / "typst" / "fonts"

# Slides without a spoken part: the source slide and the backup divider get no own card.
# The backup slides are listed together on one overview card instead.
NO_CARD = {"Quellen", "Backup"}

# Titles of the two slides without a title placeholder text (picture slides).
FALLBACK_TITLES = {2: "Umfrage mit Handzeichen", 18: "Danke – Diskussion"}


# Passages in italics in the notes can be left out (they are not in the 15-minute speaking
# script). They are passed to the card layout between these two markers.
OPTIONAL_START, OPTIONAL_END = "⟦", "⟧"


def note_lines(slide) -> list[str]:
    """Return the note paragraphs as text, with italic passages between the markers."""
    if not slide.has_notes_slide:
        return []
    lines = []
    for paragraph in slide.notes_slide.notes_text_frame.paragraphs:
        line = ""
        for run in paragraph.runs:
            line += f"{OPTIONAL_START}{run.text}{OPTIONAL_END}" if run.font.italic else run.text
        # Neighbouring italic runs form one passage.
        lines.append(line.replace(OPTIONAL_END + OPTIONAL_START, ""))
    return lines


def read_slides(deck: Path) -> list[dict]:
    """Return title and speaker notes of every slide, in slide order."""
    slides = []
    for number, slide in enumerate(Presentation(deck).slides, start=1):
        title = slide.shapes.title.text_frame.text if slide.shapes.title is not None else ""
        title = " ".join(title.split()) or FALLBACK_TITLES.get(number, "")
        # Superscripts and subscripts are lost in the plain title text ("10-3", "K1"):
        # write them in the same notation as the notes, the card layout formats them.
        title = re.sub(r"\b10-(\d)\b", r"10^-\1", title)
        title = re.sub(r"\bK(\d+)\b", r"K_\1", title)
        lines = [line.strip() for line in note_lines(slide) if line.strip()]

        # The first note line starts with a time window in brackets, e.g. "[2:15–3:15]",
        # or with "[Puffer – ...]" for slides that can be dropped when time runs short.
        time, buffer = "", ""
        if lines:
            match = re.match(r"^\[([^\]]*)\]\s*(.*)$", lines[0])
            if match:
                tag, rest = match.groups()
                if re.match(r"^\d+:\d\d", tag):
                    time = tag
                elif tag.startswith("Puffer"):
                    buffer = tag
                lines[0] = rest
                lines = [line for line in lines if line]
        # A buffer remark in brackets inside a line, e.g. "(Puffer: bei Zeitnot nur kurz zeigen.)",
        # is moved to the label on the card, keeping its own wording.
        for i, line in enumerate(lines):
            match = re.search(r"\s*\((Puffer[^)]*?)\.?\)", line)
            if match:
                buffer = match.group(1)
                lines[i] = line.replace(match.group(0), "")
        slides.append({"folie": number, "titel": title, "zeit": time,
                       "puffer": buffer, "zeilen": lines})
    return slides


def export_pdf(deck: Path, pdf: Path) -> None:
    """Export the deck to PDF with Microsoft PowerPoint (gives the slide pictures)."""
    script = f'''
    tell application "Microsoft PowerPoint"
      open POSIX file "{deck}"
      set p to active presentation
      save p in POSIX file "{pdf}" as save as PDF
      close p saving no
    end tell'''
    subprocess.run(["osascript", "-e", script], check=True, timeout=180)


def main() -> None:
    slides = read_slides(DECK)
    cards = [s for s in slides if s["titel"] not in NO_CARD and not s["titel"].startswith("Backup")]
    backup = [{"folie": s["folie"], "titel": s["titel"].removeprefix("Backup: ")}
              for s in slides if s["titel"].startswith("Backup:")]
    data = {"karten": cards, "backup": backup, "folien_pdf": DECK_PDF.name}
    (FOLDER / "sprechkarten.json").write_text(json.dumps(data, ensure_ascii=False, indent=1),
                                               encoding="utf-8")

    if "--ohne-export" not in sys.argv:
        export_pdf(DECK, DECK_PDF)
    subprocess.run(["typst", "compile", "--font-path", str(FONTS),
                    str(FOLDER / "sprechkarten.typ")], check=True)
    print(f"{len(cards)} Karten + Übersicht geschrieben: {FOLDER / 'sprechkarten.pdf'}")


if __name__ == "__main__":
    main()
