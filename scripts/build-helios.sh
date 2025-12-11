#!/usr/bin/env bash
set -e
if ! command -v helios >/dev/null 2>&1; then
  echo "Helios not found. Install helios and ensure 'helios' is on PATH."
  exit 1
fi
helios compile helios/simple_swap.he --format plutus -o onchain/compiled/simple_swap.plutus
echo "Helios compiled to onchain/compiled/simple_swap.plutus (if successful)."
