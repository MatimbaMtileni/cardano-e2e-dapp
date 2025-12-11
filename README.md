# cardano-e2e-dapp
Minimal end-to-end Cardano DApp scaffold with:
- Plutus on-chain Haskell validator (SimpleSwap)
- Haskell off-chain skeleton
- Helios contract example
- Frontend (React + Lucid) minimal app
- Backend (Scotty) helper
- Build scripts

## How to use
- Haskell (onchain/offchain/backend): prefer `cabal` (provided minimal package.yaml/cabal skeleton)
- Frontend: `npm install` then `npm run start` (or use pnpm/yarn)
- Helios: requires helios CLI if you want to compile to `.plutus`

This repository is a scaffold — adapt versions and dependencies to your local Plutus/tooling setup.
