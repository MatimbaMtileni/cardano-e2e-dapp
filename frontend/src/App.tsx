import React from 'react';
import { connectLucid, buildRedeemTx } from './cardano/lucidClient';

export default function App() {
  async function onConnect() {
    try {
      await connectLucid();
      alert('Connected to wallet (Lucid)');
    } catch (e) {
      alert('Failed to connect: ' + String(e));
    }
  }

  async function onRedeem() {
    const preimage = prompt('Enter preimage (hex)');
    if (!preimage) return;
    await buildRedeemTx(preimage);
    alert('Redeem tx built (skeleton)');
  }

  return (
    <div style={{padding:20}}>
      <h1>Simple Swap DApp (Frontend)</h1>
      <button onClick={onConnect}>Connect Wallet</button>
      <button onClick={onRedeem} style={{marginLeft:10}}>Redeem</button>
    </div>
  );
}
