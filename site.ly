%% site.ly: instellingen voor de partijen op maclotsen.com.
%%
%% `make site` geeft dit bestand mee met -dinclude-settings, vóór zang.ly en
%% ukelele.ly.  lilypond-book-preamble.ly laat LilyPond dan per systeem een
%% bestand schrijven in plaats van per pagina, zodat elk systeem een eigen
%% SVG wordt.  Titel en ondertitel vallen weg, omdat de pagina van de site het
%% stuk zelf al noemt.
\include "lilypond-book-preamble.ly"

\paper {
  bookTitleMarkup  = ##f
  scoreTitleMarkup = ##f
}
