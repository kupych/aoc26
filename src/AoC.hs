-- | Shared helpers for all days.
module AoC
  ( Solution (..)
  , Answer (..)
  , ints
  , Pos
  , grid
  ) where

import Data.Char (isDigit)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map

-- | A day's solution: part 1 and part 2, each taking the raw puzzle input.
data Solution = forall a b. (Answer a, Answer b) => Solution (String -> a) (String -> b)

-- | Anything that can be printed as a puzzle answer.
class Answer a where
  answer :: a -> String

instance Answer Int where answer = show
instance Answer Integer where answer = show
instance Answer String where answer = id

-- | Every integer in a string, including negative ones.
--
-- >>> ints "x=-3, y=12 (and 7)"
-- [-3,12,7]
ints :: String -> [Int]
ints [] = []
ints ('-' : c : rest)
  | isDigit c = let (ds, rest') = span isDigit (c : rest) in negate (read ds) : ints rest'
ints s@(c : rest)
  | isDigit c = let (ds, rest') = span isDigit s in read ds : ints rest'
  | otherwise = ints rest

-- | (row, column), both starting at 0.
type Pos = (Int, Int)

-- | Parse a character grid, the most common AoC input shape.
grid :: String -> Map Pos Char
grid input =
  Map.fromList
    [ ((r, c), ch)
    | (r, line) <- zip [0 ..] (lines input)
    , (c, ch) <- zip [0 ..] line
    ]
