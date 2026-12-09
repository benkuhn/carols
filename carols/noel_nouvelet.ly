\version "2.24.0"
\include "header.ly"
\header {
  title = "Noël Nouvelet"
  poet = "Traditional French"
  translator = "trans. anonymous"
  composer = "Traditional French"
}

global = {
  \key bes \major
  \time 2/4
}

sopMusic = \relative c'' {
  g8 d' e c |
  \tieDashed d8~ d \tieSolid bes4 |
  c8 \slurDashed c16( d) \slurSolid bes8 a |
  g2 | \break

  g8 d' e c |
  \tieDashed d8~ d \tieSolid bes4 |
  c8 \slurDashed c16( d) \slurSolid bes8 a |
  g2 | \break

  bes4 a8 g |
  a4. d,8 |
  bes' bes a g |
  a2 | \break

  g8 d' e c |
  d4 bes |
  c8 c16[ d] bes8 a |
  g2 \bar "|."
}

altoMusic = \relative c' {
  g'8 d g g |
  \tieDashed d8~ d \tieSolid g4 |
  e8 \tieDashed e16~ e \tieSolid g8 fis |
  d2 |

  g8 d g g |
  \tieDashed d8~ d \tieSolid g4 |
  e8 \tieDashed e16~ e \tieSolid g8 fis |
  d2 |

  d4 e8 e |
  d4. d8 |
  d d e e |
  d2 |

  g8 d g g |
  d4 g |
  e8 e g fis |
  d2 \bar "|."
}
altoWords = \lyricmode {
  \set stanza = #"1. "
  \set ignoreMelismata = ##t
  Sing we now of Christ -- _ mas, No -- ël, _ sing we here!
  Hear our grate -- ful prai -- _ ses to the _ babe so dear.
  Sing we No -- ël, the King is born, No -- ël!
  Sing we now of Christ -- mas, sing we _ now No -- ël!
}
altoWordsII = \lyricmode {
  \set stanza = #"2. "
  \set ignoreMelismata = ##t
  An -- gels called to shep -- _ herds, “Leave your _ flocks at rest,
  jour -- ney forth to Beth -- le -- hem, find the _ lamb -- kin blest.”
}
altoWordsIII = \lyricmode {
  \set stanza = #"3. "
  \set ignoreMelismata = ##t
  In Beth -- le -- hem they found Him; Jo -- seph and Ma -- ry mild,
  Seat -- ed by the man -- _ ger, watch -- ing the ho -- ly Child.
}
altoWordsIV = \lyricmode {
  \set stanza = #"4. "
  \set ignoreMelismata = ##t
  From the east -- ern coun -- _ try came the _ kings a -- far,
  Bear -- ing gifts to Beth -- le -- hem guid -- ed _ by a star.
}
altoWordsV = \lyricmode {
  \set stanza = #"5. "
  \set ignoreMelismata = ##t
  Gold and myrrh they took _ there, gifts of _ great -- est price;
  There was ne’er a place on earth so like _ par -- a -- dise.
}

tenorMusic = \relative c' {
  g8 bes c c |
  \tieDashed bes8~ bes \tieSolid d4 |
  c8 \tieDashed g16~ g \tieSolid d'8 d |
  bes2 |

  g8 bes c c |
  \tieDashed bes8~ bes \tieSolid d4 |
  c8 \tieDashed g16~ g \tieSolid d'8 d |
  bes2 |

  bes4 c8 c |
  a[ g fis] d |
  bes' bes c c |
  fis,([ g] a4) |

  g8 bes c c |
  bes4 d |
  c8 g d' c |
  bes2 \bar "|."
}

bassMusic = \relative c' {
  g8 g c, e |
  \tieDashed g8~ g \tieSolid g4 |
  c,8 \tieDashed c16~ c \tieSolid d8 d |
  g2 |

  g8 g c, e |
  \tieDashed g8~ g \tieSolid g4 |
  c,8 \tieDashed c16~ c \tieSolid d8 d |
  g2 |

  g4 a8 a |
  fis8[ e d] d8 |
  g g a a |
  d,([ e] fis4) |

  g8 g c, e |
  g4 g |
  c,8 c d d |
  g,2 \bar "|."
}

\score {
  <<
   \new ChoirStaff <<
    \new Staff = women <<
      \new Voice = "sopranos" { \voiceOne << \global \sopMusic >> }
      \new Voice = "altos" { \voiceTwo << \global \altoMusic >> }
    >>
    \new Lyrics = "altosV"  \with { alignBelowContext = #"women" } \lyricsto "sopranos" \altoWordsV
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
