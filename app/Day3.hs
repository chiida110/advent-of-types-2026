module Main (main) where

main :: IO ()
main = pure ()

puzzle :: (Either a b -> c) -> (a -> c, b -> c)
puzzle f =
  (f . Left, f . Right)

-- (\a' -> f (Left a'), \b' -> f (Right b'))

-- (A or B) -> C => (A->C)and(B->C)

puzzleInverse :: (a -> c, b -> c) -> (Either a b -> c)
puzzleInverse (f, g) d =
  case d of
    Left d' -> f d'
    Right d' -> g d'

--  (A->C)and(B->C) => (A or B) -> C

-- C^(A+B) = (C^A) * (C^B)
