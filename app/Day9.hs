module Main (main) where

main :: IO ()
main = pure ()

puzzle :: ((a -> b) -> a) -> ((b -> a) -> b) -> (a, b)
puzzle f g = (x, y)
  where
    x = f (g . const)
    y = g (const x)
