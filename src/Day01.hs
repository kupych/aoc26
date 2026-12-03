module Day01 (solution, part1, part2) where

import AoC
import Data.List (sortOn)
import Data.Map.Strict qualified as Map
import Data.Ord (Down (..))

solution :: Solution
solution = Solution part1 part2

part1 :: String -> Int
part1 = productOfTop 3 Down

part2 :: String -> Int
part2 = productOfTop 3 id

frequencies :: String -> [(Int, Int)]
frequencies input =
  let numbers = map read (lines input) :: [Int]
   in Map.toList (Map.fromListWith (+) [(n, 1 :: Int) | n <- numbers])

productOfTop :: (Ord k) => Int -> (Int -> k) -> String -> Int
productOfTop n key input = product (map fst (take n (sortOn (key . snd) (frequencies input))))
