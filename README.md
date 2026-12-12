# De kelk van Frank

Een lied voor bariton-ukelele in D harmonisch mineur, 4/4, met tekst.
Muziek en tekst: Erik Nijenhuis. Het lied is in het voorjaar van 2026
ontstaan, uit improvisatie.

## Downloaden

De partijen voor zang en voor bariton-ukelele (PDF), MIDI, MP3 en de video
staan bij de
[releases](../../releases). Ze staan niet in git zelf; ze worden gemaakt uit
de bronnen hieronder.

## Bronnen

| Bestand                 | Wat                                                           |
|-------------------------|---------------------------------------------------------------|
| `noten.ily`             | de muziek, de akkoorden en de tekst                           |
| `zang.ly`               | de zangpartij met akkoorden en tekst                          |
| `ukelele.ly`            | de partij voor bariton-ukelele: akkoorden, notenbalk en tab   |
| `de-kelk-van-frank.ly`  | de partituur met uitleg per sectie, en de MIDI                |
| `video.ly`              | de zangpartij op telefoonformaat, met zang en ukelele als geluid, voor de video |
| `site.ly`, `site-html.py` | de zang- en ukelelepartij als losse systemen in HTML, voor maclotsen.com (`make site`) |

## Zelf bouwen

Nodig: LilyPond 2.24, het lettertype Linux Libertine O, fluidsynth met de
soundfont FluidR3_GM en ffmpeg. Voor de video ook het commando `ly2video`.
Op Debian of Ubuntu:

```sh
apt install lilypond fonts-linuxlibertine fluidsynth fluid-soundfont-gm ffmpeg
```

Dan:

```sh
make             # alles in uitvoer/ (de video alleen als ly2video er is)
make pdf midi mp3
make mp4
make site        # voor maclotsen.com, in bouw/site/
make schoon
```

## Licentie

Muziek, tekst en notatie: © 2026 Erik Nijenhuis, onder
[CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/deed.nl)
(Naamsvermelding-NietCommercieel-GeenAfgeleideWerken).

Hieronder staat een samenvatting; alleen de licentietekst in
[LICENSE](LICENSE) is bindend.

- **Mag, niet-commercieel en met naamsvermelding:** het lied en de bestanden
  ongewijzigd delen, ook door het lied in het openbaar te spelen of te zingen.
  Vermeld bij het delen ook de licentie.
- **Mag niet-commercieel, zolang je het niet deelt:** een bewerking maken,
  zoals een transpositie of een arrangement.
- **Niet onder deze licentie:** bewerkingen delen en commercieel gebruik.
  Muziek die gelijkloopt met bewegend beeld geldt in de licentie altijd als
  bewerking.

Niet-commercieel betekent in de licentie: niet in de eerste plaats bedoeld
voor of gericht op commercieel voordeel of een geldelijke vergoeding. Wat de
wet al zonder toestemming toestaat, blijft toegestaan.

Voor al het andere kun je de auteur om toestemming vragen.
