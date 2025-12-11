{-# LANGUAGE OverloadedStrings #-}
module OffChain.Endpoints where

-- Minimal skeleton of off-chain interaction.
-- For real projects, integrate with Plutus Application Backend (PAB),
-- or use cardano-cli / cardano-wallet to build and submit transactions.

import Prelude

lockFunds :: IO ()
lockFunds = putStrLn "Build and submit a transaction to lock funds to the validator (skeleton)."

redeemFunds :: IO ()
redeemFunds = putStrLn "Build and submit a redeem transaction with the preimage (skeleton)."
