module Main (main) where

main :: IO ()
main = pure ()

data Puzzle = forall s. MkPuzzle s (s -> s) (s -> Bool)

data Stream = MkStream Bool Stream

f :: Puzzle -> Stream
f (MkPuzzle s0 step check) =
  MkStream b st
  where
    b = check s0
    st = f (MkPuzzle (step s0) step check)

finv :: Stream -> Puzzle
finv (MkStream b rest) =
  MkPuzzle s0 step check
  where
    s0 = (MkStream b rest)
    step (MkStream b rest) = rest
    check (MkStream b rest) = b
