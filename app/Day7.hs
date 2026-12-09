module Main (main) where

main :: IO ()
main = pure ()

data Puzzle i o = forall s. MkPuzzle s (s -> i -> (o, s))

newtype Mealy i o = MkMealy (i -> (o, Mealy i o))

f :: Puzzle i o -> Mealy i o
f (MkPuzzle s step) =
  MkMealy g
  where
    g a =
      let (o, s') = step s a
       in let mealy = f (MkPuzzle s' step)
           in (o, mealy)

finv :: Mealy i o -> Puzzle i o
finv (MkMealy g) =
  MkPuzzle s step
  where
    s = MkMealy g
    step (MkMealy h) b = h b
