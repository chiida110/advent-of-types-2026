module Main (main) where

main :: IO ()
main = pure ()

puzzle :: ((a -> b) -> c) -> (a -> (b -> c) -> b) -> c
puzzle f g =
  f h
  where
    h x = g x (f . const)
