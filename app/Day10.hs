module Main (main) where

main :: IO ()
main = pure ()

puzzle :: (a -> a -> a) -> ((a -> a) -> a) -> a
-- data T = Apply f x | MkFunc (\x -> y)
puzzle f g =
  g h
  where
    h x = g (f x)

-- 閉じたラムダ項が全部入る

-- church数とかも入っとる
-- zero = g (\s -> g (\z -> z))
-- one = g (\s -> g (\z -> f s z))
-- two = g (\s -> g (\z -> f s (f s z)))

-- succ = g (\n -> g (\s -> g (\z -> f s (f (f n s) z))))

-- add = g (\m -> g (\n -> f (f m succ) n))
-- mult = g (\m -> g (\n -> f (f m (f n succ)) zero))

-- fix = g (\h -> f (g (\x -> f h (f x x))) (g (\x -> f h (f x x))) )
