## Ben's book of carols

### ([download here](https://github.com/benkuhn/carols/releases/latest))

Here's the problem with existing books of Christmas carols:

- They don't have all the carols I like.
- They take up space with carols I don't like.
- They pick bad arrangements.
- They pick bad lyrics.
- It's expensive to buy enough copies to have a good caroling party.

This is a book of four-part Christmas carols that I compiled from
various different sources, primarily:

- *Worship in Song*, the Quaker hymnal (which I learned a number of
  these from)
- The *Oxford Book of Carols*
- There are three carols I arranged myself (El Noi de la Mare, Halsway
  Carol and Somerset Wassail), because I couldn't find any other good
  arrangements.

## Project structure

Each carol lives in its own LilyPond file inside the `carols`
subdirectory (carols that aren't currently in the book live in
`unused`). The final book is a LaTeX file (so that it can have a
nice title page, index, etc.), `book.tex`.

The book can be compiled in three modes: "handout" (meant to be printed
one- or two-sided and stapled in the upper-left corner), "booklet"
(two pages per side of a sheet of paper; meant to be printed
double-sided with the default flip on the **long edge**, then folded
and stapled down the middle), and "print" (files for a print shop that
saddle-stitches 5.5x8.5in booklets, with 0.125in bleed so the cover
painting runs to the edge).

## Compiling

The `build.sh` script should take care of compiling any files that
have changed and rebuilding the book. It needs to be run in the
project root and takes one argument, `handout`, `booklet` or `print`,
according to which output you want. It writes the result to
`./handout.pdf` or `./booklet.pdf`. Print mode writes two files; send
the shop whichever it asks for:

- `./print.pdf`: every page in reading order, cover included, each
  5.75x8.75in (the 5.5x8.5in page plus bleed).
- `./print_cover.pdf`: the cover alone as two 11.25x8.75in spreads,
  outside (back | front) then inside (inside front | inside back).

Ask the shop to score the cover before folding; unscored cover stock
cracks along the spine.

If the index doesn't appear the first time you build it, run
`build.sh` again.

## Dependencies

The build script relies on Docker to procure a working LilyPond
installation. Sigh, but such is life in 2021.
