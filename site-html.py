#!/usr/bin/env python3
"""Zet de systemen van de partituur als inline SVG in één HTML-bestand.

Dit is wat maclotsen.com van een stuk verwacht: een <body> met één <svg> per
systeem.  De site neemt alleen de body over en schaalt de systemen naar
elkaars breedte.

Twee aanpassingen maken de SVG geschikt voor de site:

  * De kleuren gaan naar CSS.  Zwart wordt currentColor.  Het witte vlakje
    achter elk tabcijfer krijgt de klasse score__paper; de site geeft die de
    achtergrondkleur.  Zo werkt het in licht en donker thema.
  * Elk systeem krijgt aria-hidden.  Een LilyPond-SVG bevat geen tekst, alleen
    paden.  De site noemt het stuk één keer in een bijschrift en zet de
    liedtekst er als echte tekst bij.

De ids worden per systeem voorzien van een voorvoegsel.  pdftocairo noemt in
elk bestand de glyphs glyph-0-0 enzovoort, en inline delen alle systemen
dezelfde namen.

Gebruik: site-html.py UIT.html SYSTEEM-1.svg SYSTEEM-2.svg ...
"""
import re
import sys
from pathlib import Path

ZWART = re.compile(r'(fill|stroke)="rgb\(0%,\s*0%,\s*0%\)"')
WIT = re.compile(r'<path([^>]*?)fill="rgb\(100%,\s*100%,\s*100%\)"')
SVG_OPEN = re.compile(r"<svg\b[^>]*>")
XML_DECL = re.compile(r"<\?xml[^>]*\?>\s*")


def systeem(svg: str, n: int) -> str:
    svg = XML_DECL.sub("", svg).strip()
    prefix = f"s{n}-"
    for naam in sorted(set(re.findall(r'\bid="([^"]+)"', svg)), key=len, reverse=True):
        svg = svg.replace(f'id="{naam}"', f'id="{prefix}{naam}"')
        svg = svg.replace(f'href="#{naam}"', f'href="#{prefix}{naam}"')
        svg = svg.replace(f"url(#{naam})", f"url(#{prefix}{naam})")
    svg = ZWART.sub(r'\1="currentColor"', svg)
    svg = WIT.sub(r'<path class="score__paper"\1fill="rgb(100%, 100%, 100%)"', svg)
    return SVG_OPEN.sub(
        lambda m: m.group(0)[:-1].rstrip() + ' class="score" aria-hidden="true">',
        svg,
        count=1,
    )


def main(argv: list[str]) -> int:
    if len(argv) < 2:
        print(__doc__.strip().splitlines()[-1], file=sys.stderr)
        return 2
    uit, bronnen = Path(argv[0]), [Path(a) for a in argv[1:]]
    delen = [systeem(b.read_text(encoding="utf-8"), i) for i, b in enumerate(bronnen, 1)]
    uit.write_text(
        "<!DOCTYPE html>\n<html lang=\"nl\">\n<head><meta charset=\"utf-8\">"
        "<title>De kelk van Frank</title></head>\n<body>\n"
        + "\n".join(delen)
        + "\n</body>\n</html>\n",
        encoding="utf-8",
    )
    print(f"{uit}: {len(delen)} systemen")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
