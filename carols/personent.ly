\version "2.24.0"
% Source: Evan O’Dorney, "Personent Hodie" (2018),
%   https://web.math.princeton.edu/~eodorney/music/Personent.pdf
%   licensed CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
% Changes: added Jane M. Joseph’s English text; omitted the optional SA/TB
% opening for verses 2 and 3 and the D.S.; Latin verses 2–4 moved below.

\header {
  title = "Personent Hodie"
  poet = "Piae Cantiones (1582)"
  translator = "trans. Jane M. Joseph (1894–1929)"
  composer = "Piae Cantiones (1582)"
  arranger = "arr. Evan O’Dorney"
}

\include "header.ly"

global = {
  \key d \major
  \time 2/2
}

sopMusic = \fixed c' {
  e4 e b2 | a4 a b2 | b4 b e'2 | cis'4 d' b2 | a4 b d'2 | a4 b g2 |
  fis4 e fis d | e2 e | fis4 g a d | e2 e |
  fis4 g a \oneVoice r \voiceOne |
  a4 \oneVoice r \voiceOne a \oneVoice r \voiceOne |
  g4 a b \oneVoice r \voiceOne |
  b4 \oneVoice r \voiceOne b \oneVoice r \voiceOne |
  fis4 g a2 | g4 fis e2 | fis4 e e d | e2 e \bar "|."
}

altoMusic = \fixed c' {
  e4 e e2 | e4 fis g2 | e4 e g2 | fis4 fis g2 | fis4 fis g2 | fis4 fis e2 |
  d4 b, d a, | cis2 cis | d4 b, d a, | b,2 b, |
  cis4 d d s | d s d s | d e e s | e s e s |
  cis4 d d2 | d4 d b,2 | d4 b, b, b, | b,2 b, \bar "|."
}

tenorMusic = \fixed c {
  b4 b b2 | cis'4 cis' e'2 | b4 b b2 | a4 d' d'2 | d'4 d' b2 | d'4 d' b2 |
  b4 g a fis | a2 a | a4 g fis a | g2 g |
  a4 b a \oneVoice r \voiceOne |
  a4 \oneVoice r \voiceOne a \oneVoice r \voiceOne |
  b4 c' b \oneVoice r \voiceOne |
  b4 \oneVoice r \voiceOne b \oneVoice r \voiceOne |
  a4 b a2 | b4 a g2 | a4 g fis fis | e2 e \bar "|."
}

bassMusic = \fixed c {
  e4 e e2 | a4 fis e2 | e4 e e2 | fis4 d g2 | d4 b, g,2 | d4 b, e2 |
  b,4 e d d | a,2 a, | d4 e d fis | e2 e |
  a4 g d s | d s d s | b a e s | e s e s |
  a4 g d2 | g4 d e2 | d4 e b, b, | e2 e \bar "|."
}

wordsI = \lyricmode {
  \set stanza = #"1. "
  On this day earth shall ring
  With the song chil -- dren sing
  To the Lord, Christ our King,
  Born on earth to save us;
  Him the Fa -- ther gave us.
  \lyricItal
  I -- de -- o, o, o,
  I -- de -- o, o, o,
  I -- de -- o glo -- ri -- a
  in ex -- cel -- sis De -- o!
}

wordsII = \lyricmode {
  \set stanza = #"2. "
  His the doom, ours the mirth;
  When he came down to earth,
  Beth -- le -- hem saw his birth;
  Ox and ass, be -- side him,
  From the cold would hide him.
}

wordsIII = \lyricmode {
  \set stanza = #"3. "
  God’s bright star, o’er his head,
  Wise Men three to him led;
  Kneel they low by his bed,
  Lay their gifts be -- fore him,
  Praise him and a -- dore him.
}

wordsIV = \lyricmode {
  \set stanza = #"4. "
  On this day an -- gels sing;
  With their song earth shall ring,
  Prais -- ing Christ, hea -- ven’s King,
  Born on earth to save us;
  Peace and love he gave us.
}

wordsLatin = \lyricmode {
  \lyricItal
  \set stanza = \markup \italic "1. "
  Per -- so -- nent ho -- di -- e
  vo -- ces pu -- e -- ru -- lae,
  lau -- dan -- tes ju -- cun -- de
  Qui no -- bis est na -- tus,
  sum -- mo De -- o da -- tus,
  Et de vir, vir, vir,
  Et de vir, vir, vir,
  Et de vir -- gi -- ne -- o
  ven -- tre pro -- cre -- a -- tus.
}

latinVerses = \markup {
  \fill-line {
    \italic \column {
      \line { \bold "2." In mundo nascitur, pannis involvitur, }
      \line { Praesepi ponitur stabulo brutorum, }
      \line { Rector supernorum. }
      \line { Perdidit, dit, dit, perdidit, dit, dit, }
      \line { Perdidit spolia princeps infernorum. }
      \combine \null \vspace #0.1
      \line { \bold "4." Omnes clericuli, pariter pueri, }
      \line { Cantent ut angeli: Advenisti mundo, }
      \line { Laudes tibi fundo. }
      \line { Ideo, o, o, ideo, o, o, }
      \line { Ideo gloria in excelsis Deo. }
    }
    \italic \column {
      \line { \bold "3." Magi tres venerunt, parvulum inquirunt, }
      \line { Bethlehem adeunt, stellulam sequendo, }
      \line { Ipsum adorando. }
      \line { Aurum, thus, thus, thus, aurum, thus, thus, thus, }
      \line { Aurum, thus, et myrrham ei offerendo. }
    }
  }
}

credit = \markup {
  \fill-line {
    \teeny "Arrangement by Evan O’Dorney (CC BY 4.0); English text added."
  }
}

\score {
  <<
   \new ChoirStaff <<
    \new Staff = women <<
      \new Voice = "sopranos" { \voiceOne << \global \sopMusic >> }
      \new Voice = "altos" { \voiceTwo << \global \altoMusic >> }
    >>
    \new Lyrics = "latin" \with { alignBelowContext = #"women" } \lyricsto "sopranos" \wordsLatin
    \new Lyrics = "iv" \with { alignBelowContext = #"women" } \lyricsto "sopranos" \wordsIV
    \new Lyrics = "iii" \with { alignBelowContext = #"women" } \lyricsto "sopranos" \wordsIII
    \new Lyrics = "ii" \with { alignBelowContext = #"women" } \lyricsto "sopranos" \wordsII
    \new Lyrics = "i" \with { alignBelowContext = #"women" } \lyricsto "sopranos" \wordsI
    \new Staff = men <<
      \clef bass
      \new Voice = "tenors" { \voiceOne << \global \tenorMusic >> }
      \new Voice = "basses" { \voiceTwo << \global \bassMusic >> }
    >>
   >>
  >>
}
\latinVerses
\credit
