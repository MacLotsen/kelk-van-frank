%% zang.ly: de zangpartij van De kelk van Frank, met akkoorden en tekst.
%% Herhalingen uitgeschreven, zodat de tekst als één doorlopende regel onder
%% de noten staat.
\version "2.24.0"

\include "noten.ily"

\header {
  subtitle  = "Zang — D harmonisch mineur — 4/4"
  copyright = "© 2026 Erik Nijenhuis. CC BY-NC-ND 4.0"
}

\score {
  <<
    \new ChordNames \with { chordNameExceptions = #akkoordUitzonderingen } {
      \unfoldRepeats { \akkoordenA \akkoordenB \akkoordenC }
    }
    \new Staff \with { \omit StringNumber } {
      \clef "treble_8" \key d \minor \time 4/4
      \new Voice = "lead" { \unfoldRepeats \zang }
    }
    \new Lyrics \lyricsto "lead" \tekst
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
