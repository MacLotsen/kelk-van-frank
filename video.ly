%% video.ly: de zangpartij op telefoonformaat (9:16) voor ly2video.
%% In beeld de zangpartij (zang.ly), te horen zang en ukelele samen (geluid
%% in noten.ily, hetzelfde als de MIDI en de MP3).  Dit bestand zet alleen
%% het papierformaat, de event-logger en het geluid om zang.ly heen.
\version "2.24.3"

\paper {
  paper-width = 90\mm
  paper-height = 160\mm

  left-margin = 5\mm
  right-margin = 5\mm
  top-margin = 5\mm
  bottom-margin = 5\mm

  print-page-number = ##f   % geen paginanummers in de video
}

%% De tekstregels bepalen de horizontale spatiering.  Op dit smalle papier
%% lopen ze anders buiten de pagina; iets kleiner houdt ze binnen de marges.
\layout {
  \context {
    \Lyrics
    \override LyricText.font-size = #-1
  }
}

%% Geen "Music engraving by LilyPond" onderaan de laatste pagina.
\header {
  tagline = ##f
  copyright = "© 2026 Erik Nijenhuis. CC BY-NC-ND 4.0"
}

%% Logt elke note-event met zijn moment naar video-events.tsv, zodat ly2video
%% exact weet wanneer elke genoteerde noot klinkt.  Komt mee met ly2video; de
%% Makefile geeft het zoekpad door met -I "$(ly2video --include-path)".
\include "ly2video-events.ily"

\include "zang.ly"

%% Alleen geluid, geen beeld: ly2video logt alleen \layout-scores, dus de
%% noten in beeld blijven die van de zangpartij.
\score {
  \geluid
  \midi {}
}
