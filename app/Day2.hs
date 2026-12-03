module Main (main) where

import Data.Void (Void)

main :: IO ()
main = pure ()

type Not a = a -> Void

puzzle1 :: a -> Not (Not a)
-- puzzle2 :: Not (Not a) -> a
puzzle3 :: Not (Not (Not a)) -> Not a
puzzle1 a' f = f a'

-- puzzle2は二重否定除去
puzzle3 f a' =
  f (puzzle1 a')
