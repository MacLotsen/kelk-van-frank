%% noten.ily: muziek, akkoorden en tekst van De kelk van Frank, gedeeld door
%% de-kelk-van-frank.ly (de partituur met uitleg, MIDI en video),
%% zang.ly en ukelele.ly.

\version "2.24.0"
\header {
  title    = "De kelk van Frank"
  subtitle = "D harmonisch mineur — bariton ukelele — 4/4"
  composer = "Erik Nijenhuis"
  tagline  = ##f
}

baritoneUke = \stringTuning <d g b e'>

%% D harmonisch mineur: D E F G A Bes Cis (D).  Bariton ukelele (d g b e').
%% Vorm: A(m1-4) B(m5-6) C(m7-8), elke sectie herhaald.
%% Bovenstem = melodie, onderstem = bas (in C een D-orgelpunt).

%% --- gedeelde TAB-opmaak (bariton uke + custom T/A/B-sleutel) ---
ukeTab = \with {
  stringTunings = \baritoneUke
  \override TabNoteHead.font-name = "Linux Libertine O"
  \override Clef.stencil = #(lambda (grob)
    (ly:stencil-aligned-to
      (grob-interpret-markup grob
        #{ \markup \override #'(font-name . "Linux Libertine O, Bold")
             \override #'(baseline-skip . 1.7)
             \fontsize #-1 \center-column { "T" "A" "B" } #})
      Y CENTER))
}

%% Optionele akkoordnoten staan tussen haakjes onder \tag #'opties: in A in de
%% baspartij, een halve lang met de bas mee; in B en C in de bovenstem, een
%% achtste op de eerste tel van het akkoord.  Zie melodyXopties en bassAopties
%% hieronder.

%% ====================== A  (maat 1-4) ======================
melodyA = {
  \tempo 4 = 100        % pas aan naar smaak
  \repeat volta 2 {
    d'8 e'8 f'8 g'8 a'4. a'8          |  % 1
    bes'8 bes'8 a'8 g'8 a'4. a'8      |  % 2
    g'8 d'8 bes8 g'8 f'8 d'8 a8 f'8   |  % 3
    e'8 e'8 d'8 cis'8 d'2             |  % 4
  }
}
bassA = {
  \repeat volta 2 {
    <d \tag #'opties \parenthesize a>2 d2          |   % 1  optioneel a
    <bes \tag #'opties \parenthesize d'>2 <d \tag #'opties \parenthesize a \tag #'opties \parenthesize d'>2       |   % 2  optioneel d; op tel 3 a en d
    <bes\3 \tag #'opties \parenthesize d'>2 <d \tag #'opties \parenthesize a \tag #'opties \parenthesize d'>2     | % 3  bas op de g-snaar (fret 3); valt samen met de melodie-bes; optioneel d; op tel 3 a en d
    <e \tag #'opties \parenthesize g \tag #'opties \parenthesize cis'>2 <d \tag #'opties \parenthesize a>2  |   % 4  optioneel g (7) en cis; op tel 3 a
  }
}

%% ====================== B  (maat 5-6) ======================
melodyB = {
  \repeat volta 2 {
    e'8\2 bes8 g8\4 e'8\2 d'8 a8 f8 d'8 |  % 5
    <\tag #'opties \parenthesize g cis'>8 cis'8 e'8 cis'8 d'2           |  % 6  optioneel g (7)
  }
}
bassB = {
  \repeat volta 2 {
    g2\4 f2\4 | % 5  bas op de d-snaar (snaar 4); houdt de g-snaar vrij voor
    e2 d2 |     % 6  de melodie (bes/g/a)
  }
}

%% ====================== C  (maat 7-8) ======================
melodyC = {
  \repeat volta 2 {
    r8 <a d'>4. <a d'>4 <a d'>4         |  % 7
    <\tag #'opties \parenthesize g cis' e'>8 <cis' e'>8 d'8 cis'8 d'2 |  % 8  optioneel g (7)
  }
}
bassC = {
  \repeat volta 2 {
    d4. d8 d4. d8 |   % 7
    e8 e8 e8 e8 d2 |  % 8
  }
}

%% Met en zonder de optionele noten.  melodyX en bassA zelf zijn zonder, zoals de
%% partituur in de-kelk-van-frank.ly, de MIDI, de video en de zang ze hebben;
%% de ukelelepartij en de MIDI gebruiken melodyXopties en bassAopties.
melodyAopties = \melodyA
bassAopties = \bassA
melodyBopties = \melodyB
melodyCopties = \melodyC
melodyA = \removeWithTag #'opties \melodyA
bassA = \removeWithTag #'opties \bassA
melodyB = \removeWithTag #'opties \melodyB
melodyC = \removeWithTag #'opties \melodyC

%% ====================== Zanglijn (voor de tekst) ======================
%% De gezongen melodie mag afwijken van de speel-bovenstem.  A en B zijn
%% gelijk aan de bovenstem; in C wordt de bas-D een opmaat-achtste (i.p.v.
%% de rust) en worden de akkoorden enkele noten.
vocalC = {
  \repeat volta 2 {
    d8 a4 d8 a4 a4              |  % 7  bas-D als opmaat, dan de onderste akkoordnoot
    cis'8 cis'8 d'8 cis'8 d'2 |  % 8  leidtoon Cis -> D op "om-hoog"
  }
}
%% Sectie-markeringen (A/B/C) verschijnen in de tekstbalk (en, ongebruikt, in MIDI).
zang = {
  \mark \markup \box \bold "A" \melodyA
  \mark \markup \box \bold "B" \melodyB
  \mark \markup \box \bold "C" \vocalC
}

%% ====================== Geluid ======================
%% Zang en ukelele samen, voor de MIDI (en daarmee de MP3) en de video.
%% Herhalingen uitgevouwen.  Melodie en bas op APARTE sporen, zodat
%% samenvallende unisonen (bes in m3, f in m5) elkaar niet wegknippen.
geluid = \unfoldRepeats {
  <<
    %% zanglijn als fluit (A/B gelijk aan de melodie, C = vocalC)
    \new Staff \with { midiInstrument = "flute" } { \key d \minor \time 4/4 \zang }
    %% ukelele als nylonsnarige gitaar (General MIDI kent geen ukelele);
    %% met de optionele akkoordnoten (alleen hier, niet in de geprinte partituur)
    \new Staff \with { midiInstrument = "acoustic guitar (nylon)" } { \key d \minor \time 4/4 \melodyAopties \melodyBopties \melodyCopties }
    \new Staff \with { midiInstrument = "acoustic guitar (nylon)" } { \key d \minor \time 4/4 \bassAopties \bassB \bassC }
  >>
}

%% ====================== Akkoorden ======================
%% Per halve maat.  Zelfde herhalingen als de muziek, zodat ze parallel aan
%% melodyX/bassX kunnen lopen.  De A is een A of A7: de 7 (open g) en de cis
%% zijn optioneel; dat staat er als A(7)/E (de bas speelt e).  Bes, Gm en Dm hebben een
%% optionele d.
akkoordenA = \chordmode {
  \repeat volta 2 {
    d1:m         |  % 1
    bes2 d2:m    |  % 2
    g2:m d2:m    |  % 3
    a2:7/e d2:m    |  % 4
  }
}
akkoordenB = \chordmode {
  \repeat volta 2 {
    g2:m6 d2:m/f |  % 5  bas G (IV) en F (III)
    a2:7/e d2:m    |  % 6
  }
}
akkoordenC = \chordmode {
  \repeat volta 2 {
    d1:m         |  % 7  open kwinten
    a2:7/e d2:m    |  % 8
  }
}

%% Toon een dominantseptiem als A(7): de 7 is optioneel.
akkoordUitzonderingen = #(append
  (sequential-music-to-chord-exceptions
    #{ { <c e g bes>1-\markup { \super "(7)" } } #} #t)
  ignatzekExceptions)

%% ====================== Tekst ======================
tekst = \lyricmode {
  %% Frasering: frase eindigt op de gepunteerde kwart / lange noot; het
  %% laatste achtste van m1 en m2 is de OPMAAT die de volgende frase opent.
  %% A (1e keer)   — "berg" / "vloeit" op de lange noot, "waar"/"daar" = opmaat
  Hier in de her -- berg,
  waar het bier al -- tijd vloeit,
  daar zit het won -- der -- lijk -- ste volk -- je,
  dat lacht en dat stoeit.
  %% A (2e keer)
  Frank die zit voor -- aan,
  met zijn kelk in de hand,
  en neemt een teug, en slacht een zeug,
  want hier -- naast is er brand.
  %% B (1e keer) — loopt tekstueel door uit A; per cel 3 achtsten + opmaat
  Nie -- mand die iets door heeft,
  want we zijn ex -- tra -- va -- gant
  %% B (2e keer)
  %Denk maar niet dat de -- ze kelk de straat vol -- le -- dig blust.
  Het dak staat in licht -- er -- laai, maar Frank blijft non -- cha -- lant.
  %% C (1e keer)  — opmaat-D, dan enkele noten (zie vocalC)
  Hij heft zijn kelk trots,
  neemt een flink -- e teug
  %% C (2e keer)
  Frank braadt op de brand zijn ge -- slach -- te zeug
}
