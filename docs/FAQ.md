# FAQ / 常见问题

## What does the score in PROJECTS.md mean? / 项目表里的评分是什么意思？
A point-in-time assessment from the verification and scoring scripts in this repo (on-chain checks, deployer review, liveness). It is not a promise of returns; you bear your own profit and loss.
由本仓核查与评分脚本在某一时刻给出的评估（链上核查、部署者审查、存活检查），不保证收益，盈亏自负。

## Why are there no contract addresses in this repo? / 为什么本库不放合约地址？
So nobody mints to a wrong or spoofed address copied from a stale table. Find each address on the project's official site and verify it yourself, as the tutorial describes.
避免有人照着过期表格打到错误或仿冒地址。每个地址请按教程从项目官网自行查找核实。

## How often is the board updated? / 项目表多久更新一次？
Every 2 hours. A row can change or disappear between updates; re-verify price and eligibility on-chain before you mint.
每 2 小时。两次更新之间项目状态可能变化，打之前请在链上复核价格与资格。

## What are the non-negotiable safety rules? / 不可破的安全红线是什么？
Mint only a free allowance whose on-chain price is exactly 0; one wallet only (extra wallets to bypass a per-wallet limit is Sybil and gets rewards voided); a private key or seed phrase never enters any repository; wallet operations go only through the official Binance Agentic Wallet (baw CLI) scan-code session. Full text: RULES.md (R1–R20).
只打链上实查价格恰好为 0 的免费额度；单钱包原则（多号绕限额属 Sybil，奖励作废）；私钥/助记词永不进仓库；钱包操作只走官方 Binance Agentic Wallet（baw CLI）扫码会话。全文见 RULES.md（R1–R20）。

## Is this financial advice? / 这是投资建议吗？
No. This kit is tools and education only.
不是。本工具包只提供工具与教育。

## Where do I start? / 从哪里开始？
Read TUTORIAL.md end to end, then RULES.md, then run the scripts in scripts/ against a project you found on its official site. The companion skill (skills/binance-free-mint-analysis/SKILL.md) carries the 100-point scoring checklists.
先通读 TUTORIAL.md，再读 RULES.md，然后用 scripts/ 的脚本核查你从官网找到的项目；配套技能含 100 分评分清单。
