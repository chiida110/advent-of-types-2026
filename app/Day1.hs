module Main (main) where

main :: IO ()
main = pure ()

distribute :: (a, Either b c) -> Either (a, b) (a, c)
distribute (a, d) =
  case d of
    Left b -> Left (a, b)
    Right c -> Right (a, c)

distributeInverse :: Either (a, b) (a, c) -> (a, Either b c)
distributeInverse d =
  case d of
    Left (e, f) -> (e, Left f)
    Right (e, f) -> (e, Right f)
