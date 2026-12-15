module Lib (parse, listList, getRes, listList2) where
import Data.List (sortBy)
import Data.Ord (comparing)
parse::[String]->[Int]
parse  = map read 


listList::[Int]->[Int]->[[Int]]
listList fl nl= take 3.reverse. sortBy (comparing length) . map (\x -> filter (==x) fl) $ nl

getRes::[[Int]]->Int
getRes = foldr (*) 1 . map head


listList2::[Int]->[Int]->[[Int]]
listList2 fl nl= take 3 . sortBy (comparing length) . map (\x -> filter (==x) fl) $ nl
