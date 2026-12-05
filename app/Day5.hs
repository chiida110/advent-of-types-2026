module Main (main) where

main :: IO ()
main = pure ()

type Puzzle a b = forall r. ((a -> r) -> r) -> (b -> r) -> r

f :: (a -> b) -> Puzzle a b
f (g :: (a -> b)) =
  \(g1 :: ((a -> r) -> r)) (g2 :: (b -> r)) -> g1 (g2 . g)

finv :: Puzzle a b -> a -> b
-- rにbを入れた
finv (h :: (((a -> b) -> b) -> (b -> b) -> b)) (x :: a) =
  h (\(h1 :: (a -> b)) -> h1 x) id

-- finv (f g) x = (\g1 g2 -> g1 (g2 . g)) (\h1 -> h1 x) id
-- = (\h1 -> h1 x) (id . g)
-- = (\h1 -> h1 x) g
-- = g x

-- f (finv p) = \g1 g2 -> g1 (g2 . (\x -> p (\h1-> h1 x) id)) ?

-- data Tree a b = Ask (a -> Tree a b) | Leaf b
-- のチャーチエンコーディングになっているらしい

-- f xはaを一回聞いてbを答えるもので
-- f g = Ask (\x -> Leaf (g x)) と変換される

-- Tree a bのほうが自明に広い

-- \g1 g2 -> g1 (\x1 -> g1 (\x2 -> g2 (g x2))) のようなものはpuzzleには含まれ、fでは作れない。
