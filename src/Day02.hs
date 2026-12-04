module Day02 (solution, part1, part2) where

import AoC
import Data.List (sortOn)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map

solution :: Solution
solution = Solution part1 part2

series :: String
series = "roygbv"

parse :: String -> String
parse input = concat (lines input)

part1 :: String -> Int
part1 input = totalDistance series (parse input)

part2 :: String -> Int
part2 input = totalDistance series sortedMoves
  where
    len = length series
    moves = parse input
    sortedMoves = sortOn key moves
    table = indexTable series
    key c = negate (table Map.! c) `mod` len

indexTable :: String -> Map Char Int
indexTable s = Map.fromList (zip s [0 ..])

distance :: Int -> Int -> Int -> Int
distance len from to =
  let d = (to - from) `mod` len
   in if d == 0 then len else d

totalDistance :: String -> String -> Int
totalDistance [] _ = 0
totalDistance s@(start : _) moves = sum (zipWith (distance len) ps (drop 1 ps))
  where
    len = length series
    table = indexTable series
    ps = map (table Map.!) (start : moves)
