module DayXX (solution, part1, part2) where

import AoC

solution :: Solution
solution = Solution part1 part2

part1 :: String -> Int
part1 input = length (lines input)

part2 :: String -> Int
part2 _ = 0
