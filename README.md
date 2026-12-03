# Advent of Code 2026 in Haskell

## Every day

    ./day 3                           # create src/Day03.hs and run both parts on input/03.txt
    ./day 3 input/03.example.txt      # run on the example from the puzzle text

Save your puzzle input (the "get your puzzle input" link) as `input/03.txt`.

Edit `part1` / `part2` in `src/Day03.hs` and re-run. Each part may return an
`Int`, `Integer` or `String`.

In the REPL: `cabal repl`, then `:m + Day03`, then e.g.
`readFile "input/03.txt" >>= print . Day03.part1`, and
`:r` to reload after edits.

## Helpers (src/AoC.hs)

- `ints :: String -> [Int]`: every number in a line, negatives included
- `grid :: String -> Map Pos Char`: parse a character grid into a map of `(row, col)`

Libraries available: `containers` (Map/Set/Seq), `split` (`splitOn`), `array`.
Add more to `build-depends` in `aoc2026.cabal`.
