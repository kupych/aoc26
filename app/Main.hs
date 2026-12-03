module Main (main) where

import AoC (Answer (..), Solution (..))
import Control.Exception (evaluate)
import Days (days)
import System.CPUTime (getCPUTime)
import System.Environment (getArgs)
import System.Exit (die)
import Text.Printf (printf)
import Text.Read (readMaybe)

main :: IO ()
main = do
  args <- getArgs
  (day, file) <- case args of
    [d] | Just n <- readMaybe d -> pure (n, printf "input/%02d.txt" n)
    [d, f] | Just n <- readMaybe d -> pure (n, f)
    _ -> die "usage: aoc DAY [INPUT-FILE]"
  Solution part1 part2 <-
    maybe (die ("no solution for day " ++ show day)) pure (lookup day days)
  input <- readFile file
  run "Part 1" (answer (part1 input))
  run "Part 2" (answer (part2 input))

run :: String -> String -> IO ()
run label result = do
  start <- getCPUTime
  _ <- evaluate (length result)
  end <- getCPUTime
  printf "%s: %s  (%.3fs)\n" label result (fromIntegral (end - start) / 1e12 :: Double)
