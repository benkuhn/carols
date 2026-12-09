\version "2.24.0"

\header {
  title = "People, Look East"
  poet = "Eleanor Farjeon (1881–1965)"
  composer = "Traditional French (Besançon)"
  arranger = "arr. Martin Shaw (1875–1958)"
}

\include "header.ly"

\paper { page-count = 1 }

global = {
  \key es \major
  \time 6/8
}

sopMusic = \relative c' {
  \partial 4. es8 es es |
  bes'4 bes8 c4 d8 |
  es4. es4 es8 |
  d4 d8 c[ bes] c |
  bes4. bes8 c d |
  es4 bes8 bes4 as8 |
  g4 f8 g[ as] g |
  f[ es] f g[ as] g |
  f4 es8 bes' c d | \break

  es4 bes8 bes4 as8 |
  g4. bes4 f8 |
  as4 g8 f[ es] f |
  es4. \bar "|."
}

altoMusic = \relative c' {
  \partial 4. es8 es es |
  bes4 bes8 es4 f8 |
  g4. es4 es8 |
  f4 f8 f4 f8 |
  d4. d8 es f |
  g4 g8 es4 f8 |
  es4 d8 es4 es8 |
  c4 d8 es4 es8 |
  bes4 es8 r4 r8 |

  es8 f g bes4 ~ bes8 ~ |
  bes4. f4 f8 |
  es4 es8 es4 d8 |
  es4. \bar "|."
}

tenorMusic = \relative c {
  \partial 4. es8 es es |
  f4 f8 g4 bes8 |
  bes4. bes4 bes8 |
  bes4 bes8 bes4 a8 |
  bes4. bes8 bes bes |
  bes4 bes8 bes4 bes8 |
  bes4 bes8 bes4 bes8 |
  as4 as8 c4 g8 |
  bes4 g8 r4 r8 |

  r4 r8 d'8 es f |
  es4. r4 r8 |
  c4 g8 bes4 bes8 |
  g4. \bar "|."
}

bassMusic = \relative c {
  \partial 4. es8 es es |
  d4 d8 c4 bes8 |
  es4. g4 g8 |
  bes4 bes8 f4 f8 |
  bes,4. as'8 g f |
  es4 es8 c4 d8 |
  es4 bes8 es4 es8 |
  f4 f8 c4 c8 |
  d4 es8 r4 r8 |

  r4 r8 bes8 c d |
  es4. d4 d8 |
  c4 es8 bes4 bes8 |
  es4. \bar "|."
}

% The verses run under the soprano line. In the chorus the sopranos lead
% and each other part enters in turn with its own "People, look East"
% (words above the women's staff, below it, and around the men's staff);
% everyone then sings the last line from the verse lines, whose noun
% changes each verse.
verseChorus = { \repeat unfold 8 { \skip 1 } }

sopWords = \lyricmode {
  \set stanza = #"1. "
  Peo -- ple, look East. The time is near
  Of the crown -- ing of the year.
  Make your house fair as you are a -- ble,
  Trim the hearth, and set the ta -- ble.
  \verseChorus
  Love the Guest is on the way.
}
sopWordsII = \lyricmode {
  \set stanza = #"2. "
  Fur -- rows, be glad. Though earth is bare,
  One more seed is plant -- ed there:
  Give up your strength the seed to nour -- ish,
  That in course the flower may flour -- ish.
  \verseChorus
  Love the Rose is on the way.
}
sopWordsIII = \lyricmode {
  \set stanza = #"3. "
  Birds, though ye long have ceased to build,
  Guard the nest that must be filled.
  E -- ven the hour when wings are fro -- zen
  He for fledg -- ing -- time has cho -- sen.
  \verseChorus
  Love the Bird is on the way.
}
sopWordsIV = \lyricmode {
  \set stanza = #"4. "
  Stars, keep the watch. When night is dim
  One more light the bowl shall brim,
  Shin -- ing be -- yond the frost -- y wea -- ther,
  Bright as sun and moon to -- geth -- er.
  \verseChorus
  Love the Star is on the way.
}
sopWordsV = \lyricmode {
  \set stanza = #"5. "
  An -- gels, an -- nounce to man and beast
  Him who com -- eth from the East.
  Set ev -- ery peak and val -- ley hum -- ming
  With the word, the Lord is com -- ing.
  \verseChorus
  Love the Lord is on the way.
}

% each part's own entry in the chorus, after the 32 syllables of the verse
verseSkip = { \repeat unfold 32 { \skip 1 } }
sopChorusWords = \lyricmode {
  \verseSkip
  Peo -- ple, look East, and sing to -- day:
}
altoChorusWords = \lyricmode {
  \verseSkip
  Peo -- ple, look East, __
}
tenorChorusWords = \lyricmode {
  \verseSkip
  Peo -- ple, look East, Love is on the way.
}
bassChorusWords = \lyricmode {
  \verseSkip
  Peo -- ple, look East,
}

\score {
  <<
   \new ChoirStaff <<
    \new Staff = women <<
      \new Voice = "sopranos" { \voiceOne << \global \sopMusic >> }
      \new Voice = "altos" { \voiceTwo << \global \altoMusic >> }
    >>
    \new Lyrics \with { alignBelowContext = #"women" } \lyricsto "sopranos" \sopWordsV
    \new Lyrics \with { alignBelowContext = #"women" } \lyricsto "sopranos" \sopWordsIV
    \new Lyrics \with { alignBelowContext = #"women" } \lyricsto "sopranos" \sopWordsIII
    \new Lyrics \with { alignBelowContext = #"women" } \lyricsto "sopranos" \sopWordsII
    \new Lyrics \with { alignBelowContext = #"women" } \lyricsto "sopranos" \sopWords
    \new Lyrics \with { alignBelowContext = #"women" } \lyricsto "altos" \altoChorusWords
    \new Staff = men <<
      \clef bass
      \new Voice = "tenors" { \voiceOne << \global \tenorMusic >> }
      \new Voice = "basses" { \voiceTwo << \global \bassMusic >> }
    >>
    \new Lyrics \with { alignAboveContext = #"women" } \lyricsto "sopranos" \sopChorusWords
    \new Lyrics \with { alignAboveContext = #"men" } \lyricsto "tenors" \tenorChorusWords
    \new Lyrics \lyricsto "basses" \bassChorusWords
   >>
  >>
}
