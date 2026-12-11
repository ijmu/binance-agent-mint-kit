# binance-agent-mint-kit

> **Safety first — 安全红线：** Mint only a free allowance whose on-chain price is exactly 0. One wallet only — using extra wallets to bypass a per-wallet limit is Sybil and gets rewards voided. A private key or seed phrase never enters any repository. Wallet operations go only through the official Binance Agentic Wallet (baw CLI) scan-code session.
> **安全红线：** 只打链上实查价格恰好为 0 的免费额度；单钱包原则，多号绕每钱包限额属 Sybil，查到奖励作废；私钥/助记词永不进仓库；钱包操作只走官方 Binance Agentic Wallet（baw CLI）扫码会话。

## What this is / 这是什么

A board updated every 2 hours of free mints on BNB Chain (Binance Agent ID / Agentic Wallet ecosystem), plus the follower rules for minting them safely.
每 2 小时更新的 BNB 链免费打新项目表（币安 Agent ID / Agentic Wallet 生态），以及跟单打新的安全规则。

- [PROJECTS.md](./PROJECTS.md) — the board. No contract addresses here: find and verify each address yourself on the project's official site. / 项目表。本库不放合约地址，请按教程从项目官网自行查找核实。
- [RULES.md](./RULES.md) — follower rules (bilingual, R1–R20). Read before you mint. / 跟单规则（双语，R1–R20），打之前先读。
- [rules.yaml](./rules.yaml) — machine-readable version of the same rules. / 机器可读版规则。

## Contents / 目录

- [TUTORIAL.md](./TUTORIAL.md) — full tutorial: safety red lines, the complete rules, setup and scripts. / 教程全文：安全红线、完整规则、安装与脚本。
- [docs/SYSTEM-MAP.md](./docs/SYSTEM-MAP.md) — system map: discovery sources, pipeline, mintkit modules. / 系统图谱：发现来源、流水线、mintkit 模块。
- [docs/SCHEDULING.md](./docs/SCHEDULING.md) — cadence of each round. / 各环节节奏。
- [scanner/](./scanner/) — incremental scanner (`scanner.py`) + `mintkit/` module package + `config.example.json`.
- [scripts/](./scripts/) — verification and scoring scripts: `mint_scan.py`, `lead_verify.py`, `liveness_check.py`, `risk_score.py`, `source_fetch.py`, `deployer_helper.py`.
- [skills/binance-free-mint-analysis/SKILL.md](./skills/binance-free-mint-analysis/SKILL.md) — companion skill: Rules 10/11, 100-point scoring, checklists. / 配套技能：规则 10/11、100 分评分、核查清单。
- [registry.example.json](./registry.example.json) — shape of the minted registry (real records never enter this repo). / 已打登记册结构示例（真实记录不进公开库）。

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

## Project status / 项目状态（2026-12-11）

- Status: live. The board (PROJECTS.md) is refreshed every 2 hours; the scanner and verification/scoring scripts in this repo are the same pipeline that produces it. / 状态：在营。项目表每 2 小时更新，本仓扫描器与核查/评分脚本即其生产管线。
- Monetization path: this kit is a tool-and-education asset (tutorial, scanner, verification & scoring scripts, companion skill). It sells tools and education only — never return promises, never paid signals. / 变现路径：工具与教育资产（教程、扫描器、核查/评分脚本、配套技能），只卖工具与教育，不承诺收益、不卖付费信号。
- Promotion surface: this GitHub repo is the public surface; no standalone domain yet. / 推广面：本 GitHub 仓库即公开面，暂无独立域名。
- See [docs/FAQ.md](./docs/FAQ.md) for common questions. / 常见问题见 docs/FAQ.md。
