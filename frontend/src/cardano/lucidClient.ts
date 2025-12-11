import { Lucid, Blockfrost } from 'lucid-cardano';

let lucid: Lucid | null = null;

export async function connectLucid() {
  // Browser wallet must be available, e.g. window.cardano.nami
  const wallet = (window as any).cardano?.nami;
  if (!wallet) throw new Error('Install Nami or another Cardano wallet extension');
  const api = await wallet.enable();
  lucid = await Lucid.new(api, 'Testnet');
  // Optionally set Blockfrost provider for queries:
  // lucid = await Lucid.new(Blockfrost.Blockfrost('https://cardano-testnet.blockfrost.io/api/v0', BLOCKFROST_KEY), 'Testnet');
  return lucid;
}

export function getLucid() {
  if (!lucid) throw new Error('Lucid not initialized');
  return lucid;
}

export async function buildRedeemTx(preimageHex: string) {
  const l = getLucid();
  // This is a skeleton. Real implementation: load validator script, find UTxO at script address,
  // build transaction referencing that UTxO with the redeemer (preimage).
  console.log('Building redeem tx with preimage', preimageHex);
}
