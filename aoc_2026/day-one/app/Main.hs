module Main (main) where

import Lib
import Data.List (sort,nub)
main :: IO ()
main = do
  contents <- readFile "input.txt"
  let fileLines = sort $ parse $ lines contents
  let nubbedList = nub fileLines
  print $ getRes$ listList fileLines nubbedList
  print $ getRes $ listList2 fileLines nubbedList
