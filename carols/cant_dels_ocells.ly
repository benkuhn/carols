\version "2.24.0"
\include "header.ly"
\header {
  title = "El Cant dels Ocells"
  poet = "Traditional Catalan"
  composer = "Traditional Catalan"
}
global = {
  \key e \minor
  \time 2/4
}

% Written in E minor (absolute pitch), transposed to F minor in the score.
sopMusic = {
  \partial 8 b8 |
  e'8 fis' g' a' | b'4. e''8 | dis''8 b' c'' d'' | b'4. c''8 |
  d''8 c'' e'' e'' | dis''8.( c''16) b'4 | b'2 |
  gis'8 a' b' c'' | a'4. a'8 | d''8 c'' b' a' | b'4. a'16 g' |
  fis'8 g' a'( g') | b'2 | e'2 |
  b'2 | gis'8 a' b'16( c'' d'' c'') | c''16 a'8.~ a'8 a' |
  d''8 c'' b' a' | b'4. a'16 g' | fis'8 g' a'( g') | b'2 | e'2~ | e'4 r8 \bar "|."
}

altoMusic = {
  \partial 8 g8 |
  b8 d' e' e' | e'4. e'8 | fis'8 fis' e' g' | g'4. g'8 |
  g'8 a' g' a' | fis'4 fis' | g'2 |
  e'8 e' e' e' | f'4. fis'8 | g'8 g' g' e' | e'4. e'8 |
  dis'8 e' e'4 | dis'4 fis' | e'2 |
  g'2 | e'8 e' g'4 | e'4. fis'8 |
  g'8 g' g' e' | e'4. e'8 | dis'8 e' e'4 | dis'4 fis' | e'2~ | e'4 r8
}

altoWords = \lyricmode {
  \set stanza = #"1. "
  Al veu -- re des -- pun -- tar
  el ma -- jor llu -- mi -- nar
  en la nit més di -- txo -- sa,
  els o -- ce -- llets can -- tant
  a fes -- te -- jar -- lo van
  amb sa veu me -- lin -- dro -- sa.
  Els o -- ce -- llets can -- tant
  a fes -- te -- jar -- lo van
  amb sa veu me -- lin -- dro -- sa.
}
altoWordsII = \lyricmode {
  \set stanza = #"2. "
  L'à -- gui -- la~im -- pe -- ri -- al
  se'n vo -- la cel a -- dalt
  can -- tant amb me -- lo -- di -- a,
  di -- ent: Je -- sús és nat,
  per treu -- re'ns de pe -- cat
  i dar -- nos a -- le -- gri -- a.
  Di -- ent: Je -- sús és nat,
  per treu -- re'ns de pe -- cat
  i dar -- nos a -- le -- gri -- a.
}
altoWordsIII = \lyricmode {
  \set stanza = #"3. "
  Can -- ta -- va la per -- diu:
  Me'n vaig a fer lo niu
  dins d'a -- que -- lla~es -- ta -- bli -- a,
  per a veu -- re l'In -- fant
  com es -- tà tre -- mo -- lant
  en bra -- ços de Ma -- ri -- a.
  Per a veu -- re l'In -- fant
  com es -- tà tre -- mo -- lant
  en bra -- ços de Ma -- ri -- a.
}

tenorMusic = {
  \partial 8 e8 |
  g8 a e e | g4. a8 | b8 dis' e' b | e'4. e'8 |
  d'8 e' e' c' | b4 dis' | e'2 |
  b8 c' b a | c'4. d'8 | d'8 e' e' c' | b4. c'8 |
  b8 b c'4 | b4 a | g2 |
  b2 | b8 c' d'4 | c'4. d'8 |
  d'8 e' e' c' | b4. c'8 | b8 b c'4 | b4 a | g2~ | g4 r8
}

bassMusic = {
  \partial 8 e8 |
  e8 d c a, | e4. c8 | b,8 b, a, g, | g,4. c8 |
  b,8 a, c a, | b,4 b, | e2 |
  e8 a, gis, a, | f4. d8 | b,8 c e a, | g,4. a,8 |
  b,8 e a,4 | b,4 dis | e2 |
  e2 | e8 a, g,4 | a,4. d8 |
  b,8 c e a, | g,4. a,8 | b,8 e a,4 | b,4 dis | e2~ | e4 r8
}

\score {
  \transpose e f <<
   \new ChoirStaff <<
    \new Staff = women <<
      \new Voice = "sopranos" { \voiceOne << \global \sopMusic >> }
      \new Voice = "altos" { \voiceTwo << \global \altoMusic >> }
    >>
    \new Lyrics = "altosIII"  \with { alignBelowContext = #"women" } \lyricsto "sopranos" \altoWordsIII
    \new Lyrics = "altosII"  \with { alignBelowContext = #"women" } \lyricsto "sopranos" \altoWordsII
    \new Lyrics = "altos"  \with { alignBelowContext = #"women" } \lyricsto "sopranos" \altoWords
   \new Staff = men <<
      \clef bass
      \new Voice = "tenors" { \voiceOne << \global \tenorMusic >> }
      \new Voice = "basses" { \voiceTwo << \global \bassMusic >> }
    >>
  >>
  >>
}
