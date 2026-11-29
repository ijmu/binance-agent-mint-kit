# binance-agent-mint-kit

> **Safety first — 安全红线：** Mint only a free allowance whose on-chain price is exactly 0. One wallet only — using extra wallets to bypass a per-wallet limit is Sybil and gets rewards voided. A private key or seed phrase never enters any repository. Wallet operations go only through the official Binance Agentic Wallet (baw CLI) scan-code session.
> **安全红线：** 只打链上实查价格恰好为 0 的免费额度；单钱包原则，多号绕每钱包限额属 Sybil，查到奖励作废；私钥/助记词永不进仓库；钱包操作只走官方 Binance Agentic Wallet（baw CLI）扫码会话。

## What this is / 这是什么

An hourly-updated board of free mints on BNB Chain (Binance Agent ID / Agentic Wallet ecosystem), plus the follower rules for minting them safely.
每小时更新的 BNB 链免费打新项目表（币安 Agent ID / Agentic Wallet 生态），以及跟单打新的安全规则。

- [PROJECTS.md](./PROJECTS.md) — the board. No contract addresses here: find and verify each address yourself on the project's official site. / 项目表。本库不放合约地址，请按教程从项目官网自行查找核实。
- [RULES.md](./RULES.md) — follower rules (bilingual, R1–R20). Read before you mint. / 跟单规则（双语，R1–R20），打之前先读。
- [rules.yaml](./rules.yaml) — machine-readable version of the same rules. / 机器可读版规则。

## What this is not / 这不是什么

Not financial advice. Scores are a point-in-time assessment, not a promise of returns; you bear your own profit and loss.
非投资建议。评分是某一时刻的评估，不保证收益，盈亏自负。

## Sources / 出处

- Contract verification: Sourcify (sourcify.dev)
- Security check: GoPlus (api.gopluslabs.io)
- Chain reads: BNB Chain public RPC
- Wallet: Binance Agentic Wallet — baw CLI (npm @binance/agentic-wallet; github.com/binance/binance-skills-hub)
- Swaps: PancakeSwap V2 Router
- X-post mirrors (e.g. fxtwitter) are read-only information sources, not official, and never a basis for execution.
