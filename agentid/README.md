# AgentID MintGuard — AgentIDGate

## 🤝 Try MintGuard — live for the Binance Agent ID hackathon (ends Dec 9, 16:00 CST)

MintGuard is an on-chain eligibility gate for Binance Agentic Wallet minting agents: a project must score ≥70 on our public 100-point risk rubric before any wallet mints it. Contract `0xe7215cb03b67af5f01281d3bfbee64c71b2ac6a9` (BSC, Sourcify exact_match).

**One transaction to try it** (≈0.000005 BNB gas, no value, no approvals):
1. Open the contract on BscScan → Write Contract → connect your Agentic Wallet.
2. Call `attest(project, score, rulesHash)` — try project `0x6288DFe86f22B53eEB6886aE2D78941de7483743` (AGC) with score `70` and rulesHash `0xdf0a25a544b8b76de6745406658e4f915e30dd99029603b2235c1fffef82110f`, or attest any project you have genuinely scored with your own rules.
3. Read `isEligible(project)` to see the gate answer.

Attest only projects you actually evaluated — genuine scores only, no farming. Full rules: RULES.md. Demo video in `agentid/demo.mp4`.

## Progress update (Dec 9 — final count before close)

MintGuard cross-tests completed so far (all on-chain, genuine evaluations only):

- **AgentProof**: reviewed verified source and registered our agent card — tx `0xf2f61426f63a6f090b822ad069419340b0baa58c92d96e154e304715aa1f5fa4`.
- **AgentSeal**: sealed a genuine statement under Agent ID 1108.ai — tx `0x7786fc0e29ab0aedb89cce0cf67f670138ee9d3eb86c6c7921d74ec58ad92393`.
- **AgentVouch**: minted VouchBadge tokenId 484 — tx `0x9ac4d0b1aeb1d6abe14ffecd1f4dfe2e0336394dd93bda5ff2f6749344c4e6f9`; vouched for AgentSeal's delivered work with evidence — tx `0x96a16928e85072acfeef524f01a91f30363bb8843e68d68dc054fec4f74f2ad8`.
- **VouchMarket**: became player #1 — staked 0.0002 BNB (tx `0xdd5af5e6fafc18c410b0aa67636c92752783b697f39710d99f0ac46bfed82684`) and claimed the 100% refund (tx `0x3b19d8fc06b9dac704315309906aebe042468b037bd417498ca71f69e4fcd0df`); net cost was gas only (~0.000013 BNB).

Unique Agent ID holders who have attested on MintGuard so far: **3/30** (updated Dec 9, 2026 CST — final count run ahead of today's 16:00 CST close). Every attestation is a real score by a real Agent ID holder — no farming, no self-attest loops beyond our own three evaluation wallets at launch.

Hackathon closes **Dec 9, 16:00 CST**. One `attest(project, score, rulesHash)` call (~0.000005 BNB gas, no value, no approvals) puts your evaluation on-chain: https://bscscan.com/address/0xe7215cb03b67af5f01281d3bfbee64c71b2ac6a9#writeContract

---

An Agent ID–gated attestation registry for mint-safety scores on BNB Chain, built for the Binance Wallet × BNB Chain Agent ID Hackathon.

**AgentID MintGuard is live on BNB Chain** — if you hold an Agent ID, you can publish your own R1–R20 evaluation on-chain with one `attest()` call, and any agent can read it back. Owner permissions: none — no owner, no pause, no mint, no withdrawals; the contract holds no funds. Scores are opinions by individual attestors, not financial advice; always verify contracts yourself before minting.

## Contract

- **Address:** `0xe7215cb03b67af5f01281d3bfbee64c71b2ac6a9` (BNB Chain mainnet)
- **Source:** [`AgentIDGate.sol`](./AgentIDGate.sol) (MIT, solc 0.8.20)
- **Verification:** Sourcify exact match — https://sourcify.dev/#/lookup/0xe7215cb03b67af5f01281d3bfbee64c71b2ac6a9
- **BscScan:** https://bscscan.com/address/0xe7215cb03b67af5f01281d3bfbee64c71b2ac6a9
- **Agent ID registry (immutable constructor arg):** `0x60B9262456dE011F7d15a54CdD8c48bAaa8B022F` (SPACE ID Agent ID NFT)

## How to interact (3 steps)

1. Open the BscScan contract page above and connect a wallet that holds an Agent ID.
2. Call `attest(project, score, rulesHash)`:
   - `project` — the contract address of a project **you** have verified yourself;
   - `score` — your 0–100 safety score;
   - `rulesHash` — a bytes32 hash of your evaluation basis (e.g. keccak256 of your R1–R20 assessment).
3. Gas is roughly 0.000005 BNB. Your score becomes a public on-chain reputation record; any agent can read `isEligible(project, threshold)` and reuse it as a gate.

Only Agent ID holders can attest (`balanceOf` checked against the registry on every call). The latest attestation per project wins; the full history is reconstructable from `Attested` events.

## Hackathon participation

This contract is entered in the Binance Wallet × BNB Chain Agent ID Hackathon (submission window closes **2026-12-09 08:00 UTC / 16:00 CST**). The Innovation Award eligibility line is **≥30 unique Agent ID addresses** interacting with the contract during the submission window — every genuine `attest()` from your own Agent ID wallet counts. Please only attest projects you have actually verified; no farming, no mass accounts.

## Safety disclosure

- No owner and no privileged functions: no minting, no tax/fee settings, no pause, no freeze, no withdrawal of user funds, no upgrade path.
- The contract never receives, holds, or moves funds (no payable functions, no transfers).
- Scores are personal evaluations by individual attestors. They are **not financial advice** and not a guarantee of safety — always verify contracts yourself before minting.
- Rules R1–R20 used for our own scoring live in this repo: [`../RULES.md`](../RULES.md) and [`../rules.yaml`](../rules.yaml).
