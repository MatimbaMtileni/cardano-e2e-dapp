{-# LANGUAGE DataKinds #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE TypeFamilies #-}

module OnChain.SimpleSwap where

import Plutus.V2.Ledger.Api
import Plutus.V2.Ledger.Contexts
import PlutusTx
import PlutusTx.Prelude hiding (Semigroup(..), unless)
import Prelude (Show)

newtype SwapDatum = SwapDatum BuiltinByteString
PlutusTx.unstableMakeIsData ''SwapDatum

newtype SwapRedeemer = SwapRedeemer BuiltinByteString
PlutusTx.unstableMakeIsData ''SwapRedeemer

{-# INLINABLE mkValidator #-}
mkValidator :: SwapDatum -> SwapRedeemer -> ScriptContext -> Bool
mkValidator (SwapDatum h) (SwapRedeemer pre) _ = sha2_256 pre == h

validator :: Validator
validator = mkValidatorScript $$(PlutusTx.compile [|| wrap ||])
  where
    wrap = mkUntypedValidator mkValidator

plutusScriptSerialised :: BuiltinByteString
plutusScriptSerialised = serialiseToCBOR (unValidatorScript validator)
