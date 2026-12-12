\version "2.24.0"

\include "noten.ily"

%% ============================================================
%%  Beschrijvende secties
%% ============================================================
\markup \vspace #0.5
\markup { \bold \fontsize #1.5 "A" \hspace #0.5 \bold "— maat 1–4" }
\markup \vspace #0.2
\markup \wordwrap-string #"De melodie stijgt door de D-mineurladder (D-E-F-G-A); de bas kleurt in maat 2–3 naar VI (Bes) en sluit in maat 4 via de Cis-leidtoon terug op D."
\score {
  <<
    \new Staff \with { \omit StringNumber } {
      \clef "treble_8" \key d \minor \time 4/4 << \melodyA \\ \bassA >>
    }
    \new TabStaff \with { \ukeTab } { \key d \minor \time 4/4 << \melodyA \\ \bassA >> }
  >>
  \layout {}
}

\markup \vspace #0.8
\markup { \bold \fontsize #1.5 "B" \hspace #0.5 \bold "— maat 5–6" }
\markup \vspace #0.2
\markup \wordwrap-string #"Een dalende lijn waarvan de bas IV (G) en III (F) aandoet; opnieuw lost de Cis-leidtoon op naar D."
\score {
  <<
    \new Staff \with { \omit StringNumber } {
      \clef "treble_8" \key d \minor \time 4/4 << \melodyB \\ \bassB >>
    }
    \new TabStaff \with { \ukeTab } { \key d \minor \time 4/4 << \melodyB \\ \bassB >> }
  >>
  \layout {}
}

\markup \vspace #0.8
\markup { \bold \fontsize #1.5 "C" \hspace #0.5 \bold "— maat 7–8" }
\markup \vspace #0.2
\markup \wordwrap-string #"Boven een D-orgelpunt klinken herhaalde open kwinten (D-A, zonder terts); de Cis-E-tweeklanken sluiten authentiek op D."
\score {
  <<
    \new Staff \with { \omit StringNumber } {
      \clef "treble_8" \key d \minor \time 4/4 << \melodyC \\ \bassC >>
    }
    \new TabStaff \with { \ukeTab } { \key d \minor \time 4/4 << \melodyC \\ \bassC >> }
  >>
  \layout {}
}

%% ============================================================
%%  Melodiebalk voor tekst (lyrics volgen later)
%%  De kop staat als \textMark ín de eerste maat (zie Voice) zodat hij niet
%%  los van de balk op de vorige pagina kan vallen: lyluatex behandelt elk
%%  systeem (ook een losse \markup-kop) apart en breekt daar de pagina.
%% ============================================================
%% Herhalingen UITGESCHREVEN (geen volta's), zodat de tekst als één
%% doorlopende regel onder de noten past i.p.v. meerdere coupletten.
\score {
  <<
    \new Staff \with { \omit StringNumber } {
      \clef "treble_8" \key d \minor \time 4/4
      \new Voice = "lead" {
        \unfoldRepeats \zang
      }
    }
    \new Lyrics \lyricsto "lead" \tekst
  >>
  \layout {}
}

%% MIDI: zang en ukelele samen; zie geluid in noten.ily.
\score {
  \geluid
  \midi {}
}