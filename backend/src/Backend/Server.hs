{-# LANGUAGE OverloadedStrings #-}
module Backend.Server where

import Network.Wai.Handler.Warp (run)
import Web.Scotty
import Network.HTTP.Types (status200)

main :: IO ()
main = scotty 8080 $ do
  get "/" $ text "Cardano helper backend running"
  get "/script" $ do
    -- Serve the compiled script if available
    file "onchain/compiled/simple_swap.plutus"
  post "/webhook/utxo" $ do
    b <- body
    liftIO $ putStrLn ("Webhook received: " ++ show b)
    status status200
    text "ok"
