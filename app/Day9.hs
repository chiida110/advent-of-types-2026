module Main (main) where

main :: IO ()
main = pure ()

puzzle :: ((a -> b) -> a) -> ((b -> a) -> b) -> (a, b)
puzzle f g =
  (x, y)
  where
    x = f p
      where
        p q = g r
          where
            r _ = q
    y = g p
      where
        p q = f r
          where
            r _ = q
