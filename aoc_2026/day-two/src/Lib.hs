module Lib
  ( recSolve,
    orderedString,
  )
where

recSolve :: String -> String -> Int -> Int
recSolve "" _ n = n
recSolve (s : xs) l n = recSolve (xs) sp (n + length fp)
  where
    sp = snd $ a (s) l
    fp = fst $ a (s) l

a :: Char -> String -> (String, String)
a c (l : xl) = (l : (fst bl), snd bl)
  where
    bl = break (== c) xl

orderedString :: String -> String -> String
orderedString i o = [s | c <- o, s <- filter (== c) i]
