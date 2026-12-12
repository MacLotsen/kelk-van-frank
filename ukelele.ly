%% ukelele.ly: de partij voor bariton-ukelele van De kelk van Frank, met
%% akkoorden, notenbalk en tab.  Secties A, B en C met herhalingstekens.
\version "2.24.0"

\include "noten.ily"

\header {
  subtitle  = "Bariton-ukelele — D harmonisch mineur — 4/4"
  copyright = "© 2026 Erik Nijenhuis. CC BY-NC-ND 4.0"
}

ukeMelodie = {
  \mark \markup \box \bold "A" \melodyAopties
  \mark \markup \box \bold "B" \melodyBopties
  \mark \markup \box \bold "C" \melodyCopties
  %% Geen \bar "|." hier: die zou de :|. van de herhaling van C vervangen.
  %% Het einde van de herhaling wordt vanzelf :|. (herhaling + slotstreep).
}
ukeBas = { \bassAopties \bassB \bassC }

\score {
  <<
    \new ChordNames \with { chordNameExceptions = #akkoordUitzonderingen } { \akkoordenA \akkoordenB \akkoordenC }
    \new Staff \with { \omit StringNumber } {
      \clef "treble_8" \key d \minor \time 4/4
      << \ukeMelodie \\ \ukeBas >>
    }
    \new TabStaff \with { \ukeTab } {
      \key d \minor \time 4/4
      << \ukeMelodie \\ \ukeBas >>
    }
  >>
  \layout {
    %% De sectieblokjes A/B/C aan de notenbalk hangen, niet aan het hele
    %% systeem: dan staan ze overal vlak boven de balk, onder de akkoorden.
    %% Aan het systeem gehangen kwam een blokje midden in een regel (C)
    %% boven de akkoordnaam terecht.
    \context { \Score \remove Mark_engraver }
    \context { \Staff \consists Mark_engraver }
    %% Iets meer ruimte tussen akkoorden en balk, zodat een blokje onder een
    %% akkoordnaam past in plaats van ertegenaan.
    \context {
      \ChordNames
      \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = #2
    }
  }
}
