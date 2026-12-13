\version "2.24.0"

\header {
  title = "Let All Mortal Flesh Keep Silence"
  poet = "Liturgy of St. James, 5th century"
  translator = "adapt. Gerard Moultrie (1829–1885)"
  composer = "French traditional"
}

\include "header.ly"

global = {
  \time 4/4
  \key d \minor
}

sop = \context Voice = "sop" {
  \voiceOne
  d'4 e' f' g' | a'2 a'4( g') | a'2 a' | a'4 a' bes' c'' |
  bes'2 a'4( g') | a'1 |
  d'4 e' f' g' | a'2 a'4( g') | a'2 a' | a'4 a' bes' c'' |
  bes'2 a'4( g') | a'1 |
  a'4 a' d'' a' | g'2. f'4 | d'4( f' a' f') | e'1 |
  a'4 a' d'' a' | g'2 e'4( f') | d'1 \bar "|."
}

alto = \context Voice = "alto" {
  \voiceTwo
  d'4 d' d' d' | f'2 e' | f'2 e' | d'4 d' d' d' |
  d'2 bes | d'2( cis') |
  d'4 d' d' e' | c'2 c' | c'2 c' | f'4 f' g' f' |
  d'2 d' | e'1 |
  f'4 f' g' f' | d'2. d'4 | d'2( c') | c'1 |
  d'4 d' bes bes | c'2 c' | d'1
}

tenor = \context Voice = "tenor" {
  \voiceOne
  f4 g a bes | a2 c'4( bes) | a2 a | f4 f g a |
  g2 f | e1 |
  f4 g a g | f2 f | e2 a | a4 a g a |
  bes2 c'4( d') | d'2( cis') |
  d'4 c' bes a | bes2. bes4 | a2( f) | g1 |
  f4 f g g | e2 a | f1
}

bass = \context Voice = "bass" {
  \voiceTwo
  d4 d d d | d2 d | d2 c | bes,4 bes, bes, bes, |
  g,2 g, | a,1 |
  bes,4 bes, bes, c | f,2 f, | a,2 a, | d4 d d d |
  g2 a4( bes) | a1 |
  d4 d d d | g,2. g,4 | d1 | a,1 |
  bes,4 bes, g, g, | a,2 a, | d1
}

stanzaa = \lyricmode {
  Let all mor -- tal flesh keep si -- lence,
  and with fear and trem -- bling stand;
  pon -- der noth -- ing earth -- ly mind -- ed,
  for, with bless -- ing in his hand,
  Christ our God to earth de -- scend -- eth,
  our full hom -- age to de -- mand.
}

stanzab = \lyricmode {
  King of kings, yet born of Mar -- y,
  as of old on earth he stood,
  Lord of lords, in hu -- man ves -- ture,
  in the bod -- y and the blood.
  He will give to all the faith -- ful
  his own self for heav’n -- ly food.
}

stanzac = \lyricmode {
  Rank on rank the host of heav -- en
  spreads its van -- guard on the way,
  as the Light of light de -- scend -- eth
  from the realms of end -- less day,
  that the pow’rs of hell may van -- ish
  as the dark -- ness clears a -- way.
}

stanzad = \lyricmode {
  At his feet the six -- winged ser -- aph,
  cher -- u -- bim with sleep -- less eye,
  veil their fac -- es to the pres -- ence,
  as with cease -- less voice they cry,
  “Al -- le -- lu -- ia, al -- le -- lu -- ia,
  al -- le -- lu -- ia, Lord Most High!”
}

\score {
  \context ChoirStaff <<
    \context Staff = "upper" { \clef "G" <<
      \global
      \sop
      \alto
    >>}

    \context Lyrics = "stanza-1" \lyricsto "sop" {
      \set stanza = #"1. "
      \stanzaa }
    \context Lyrics = "stanza-2" \lyricsto "sop" {
      \set stanza = #"2. "
      \stanzab }
    \context Lyrics = "stanza-3" \lyricsto "sop" {
      \set stanza = #"3. "
      \stanzac }
    \context Lyrics = "stanza-4" \lyricsto "sop" {
      \set stanza = #"4. "
      \stanzad }
    \context Staff = "lower" { \clef "F" <<
      \global
      \tenor
      \bass
    >>}
  >>
}
