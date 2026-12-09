\version "2.24.0"

\header {
  title = "Tomorrow Shall Be My Dancing Day"
  poet = "Traditional English"
  composer = "Traditional English"
  arranger = "arr. Martin Shaw (1875–1958)"
}

\include "header.ly"

global = {
  \key g \major
  \time 3/4
  \partial 4
}

sopMusic = \relative c' {
  d4 |
  g4 fis g |
  a( b) c |
  d( c) b |
  a2 b4 |
  g( fis) g |
  a( b) c |
  d( c) b |
  a2 b8[ c] |
  d2 b4 |
  c2 b4 |
  a( g) b |
  a2 d,4 |
  g2 a4 |
  b( c) d |
  c( b) a |
  g2 \bar "||" b4^\markup { \small \caps Refrain } |
  a2 b8[ c] |
  d2. |
  b4( g) b |
  a2 b4 |
  a2 b4 |
  a2 d,4 |
  g2 a4 |
  b( c) d |
  c( b) a |
  g2 \bar "|."
}

altoMusic = \relative c' {
  d4 |
  g4 fis g |
  fis2 e4 |
  d2 e4 |
  fis2 fis4 |
  e2 e4 |
  fis2 e4 |
  d( fis) g |
  fis2 g4 |
  g2 g4 |
  e2 g4 |
  fis( e) d |
  fis2 d4 |
  g2 d4 |
  d2 d4 |
  e2 fis4 |
  g2 g4 |
  fis2 e4 |
  d2. |
  d2 d4 |
  d2 d4 |
  d2 d4 |
  d2 d4 |
  b2 a4 |
  d2 d4 |
  e2 fis4 |
  d2
}

altoWords = \lyricmode {
  \set stanza = #"1. "
  To -- mor -- row shall be my danc -- ing day:
  I would my true love did so chance
  To see the leg -- end of my play,
  To call my true love to my dance:
  \lyricItal
  Sing O my love, O my love, my love, my love;
  This have I done for my true love.
  \lyricNormal
}
altoWordsII = \lyricmode {
  \set stanza = #"2. "
  Then was __ _ I
  \set ignoreMelismata = ##t born of \unset ignoreMelismata
  a vir -- gin pure,
  Of her I took flesh -- ly sub -- stance;
  Thus was I knit to man’s na -- ture,
  To call my true love to my dance:
}
altoWordsIII = \lyricmode {
  \set stanza = #"3. "
  In~a man -- _ ger laid and wrapped I was,
  So ve -- ry poor, this was my chance,
  Be -- twixt an ox and~a
  \set ignoreMelismata = ##t sil -- ly \unset ignoreMelismata
  poor ass,
  To call my true love to my dance:
}
altoWordsIV = \lyricmode {
  \set stanza = #"4. "
  Then af -- _ ter -- wards bap -- tized I was;
  The Ho -- ly Ghost on me did glance,
  My Fa -- ther’s voice heard from a -- bove,
  To call my true love to my dance:
}

tenorMusic = {
  d4 |
  d'4 c' b |
  d'2 g4 |
  g2 g4 |
  a2 d'4 |
  b2 b4 |
  d'2 g4 |
  g( a) d' |
  d'2 d'4 |
  d'2 d'4 |
  c'2 d'4 |
  d'( b) g |
  a2 d'4 |
  b2 a4 |
  g2 g4 |
  g2 d'4 |
  b2 d'4 |
  d'2 g4 |
  g2. |
  g2 g4 |
  fis2 g4 |
  fis2 fis4 |
  fis2 fis4 |
  g2 d'4 |
  d'( c') b |
  a2 d'4 |
  b2
}

bassMusic = {
  d4 |
  b4 a g |
  d2 c4 |
  b,( a,) g, |
  d2 b,4 |
  e2 e4 |
  d2 c4 |
  b,( a,) g, |
  d2 g8[ a] |
  b2 g4 |
  a2 g4 |
  d( e) g |
  d2 d4 |
  e2 fis4 |
  g2 b,4 |
  c2 d4 |
  g,2 g4 |
  d2 c4 |
  b,2. |
  g,4( b,) g, |
  d2 g4 |
  d2 b,4 |
  d2 d4 |
  e2 fis4 |
  g2 g4 |
  c2 d4 |
  g,2
}

\score {
  <<
   \new ChoirStaff <<
    \new Staff = women <<
      \new Voice = "sopranos" { \voiceOne << \global \sopMusic >> }
      \new Voice = "altos" { \voiceTwo << \global \altoMusic >> }
    >>
    \new Lyrics = "altosIV"  \with { alignBelowContext = #"women" } \lyricsto "sopranos" \altoWordsIV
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
