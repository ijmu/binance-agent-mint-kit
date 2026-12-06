# AgentID MintGuard — AgentIDGate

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
