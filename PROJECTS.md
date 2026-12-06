# 项目页

<!-- rules-pointer-start -->
> **先读规则再打 Before you mint, read the rules:** [RULES.md](./RULES.md) (rules v2.0.0, updated 2026-12-05) · 机器可读版 machine-readable: [rules.yaml](./rules.yaml)
> 只打本表评分 ≥ 80 且结论为「可打」的项目；合约地址不在本库，请按教程从项目官网自行查找核实。
> Mint only rows scored ≥ 80 marked "can mint". No contract addresses in this repo — find and verify them yourself on the project's official site.
<!-- rules-pointer-end -->

更新时间：2026-12-06 10:50 CST

项目页只放项目网站，不放任何合约地址。合约地址由读者按教程核查流程从项目官网自行查找核实。

| 名称 | 评分 | 结论/指令 | 窗口 | 进度 | 项目网站 |
|---|---|---|---|---|---|
| HARBOR | 35 | 不打 | 进行中 | 384 / 1,500（25.60%） | https://harbor-hrbr.github.io/harbor/ |
| HI-SCORE | 55 | 先不打 | 进行中 | 1,728 / 10,000（17.28%） | https://insert1up.fun/ |
| AGC | 70 | 谨慎打（押金型） | 进行中（押金型） | 927,676 / 1,650,000（56.22%） | https://agcc.fun |

评分标准：100 满分扣分制；≥80 可打、60-79 谨慎打、40-59 先不打、<40 不打；ENDED/DEAD 为 0 分不打。

撤下说明：ECHO 已撤下——免费窗口于 2026-11-24 00:30 结束，存活判定 ENDED（0 分不打）。BYTE、NEBULA、OIL、VISION、WNO 已从活跃看板撤下——已打入钱包持有，按 2026-11-26 打后口径移入工作台「钱包持仓 · 只看能不能卖」区，不再复核进度与评分，只盯卖出盈利性。AGC 为押金型（0.002 BNB/份，24 小时后全额退还），不标免费。

<!-- epoch-info-start -->
## 免费矿机 · 信息分享（非打新评分项目）

> 本节不是打新评分项目，不参与 100 分评分与「可打 / 谨慎打 / 先不打 / 不打」指令；只分享已核验的事实，供跟单者自己判断。本节数字为 2026-11-29 核实值，不随评分轮更新。

- **项目**：EpochMiningPool（BSC 免费矿机池），挖 EPOCH 代币（总量 21,000,000）。
- **领法**：每个币安 Agent ID 免费领一台 10 TH/s 矿机，调 `claimFreeRig()`，只付 gas（约 $0.005）。矿机绑 Agent ID，不可转让。
- **产量**：每台免费矿机（10 TH/s）现约产 324 枚/天；累计已产 1,307,202 枚；约 12-04/05 累计到 200 万枚时减半至约 162 枚/天；全网总算力 2390 TH/s 还在涨，占比会继续降。
- **价格与流动性（无流动性现状）**：现价约 $0.000165/枚（2026-11-29；11-18 时约 $0.001199，已跌约 7 倍）；唯一市场为 EPOCH/WBNB Pancake V3 池（费率 0.25%），WBNB 一侧仅约 $0.178；持有人 31 个；历史上只有 1 笔买入（11-18，$0.50）；DexScreener 无该币交易对。买税 0.75%、卖税 0%。
- **合约核验**：Sourcify exact_match，无 owner/admin/pause/升级/提款函数；`registry()` 为币安 Agent ID 官方注册表；AgentGuard SAFE 78；代币不可增发、非蜜罐、可卖。无套路：无有效期、无拉人、无付费升级、无质押、无最低领取。
- **项目出处**：无官网、无 X/Telegram、无团队、无审计、无白皮书；与币安官方矿池无关（币安矿池已于 2026-11-10 关闭），也不同于 ep0ch.org 与 EPH（同名勿混）。矿池合约页：https://bscscan.com/address/0x0f214ef91aff6cd79d6740f52ec69bf0360dab1a ；代币合约页：https://bscscan.com/token/0x1FE0179189b33403f4034Cc0c85ab40e9C3EBbd3
- **现状**：按现价每天名义约 $0.05，但池子太薄基本卖不掉；奖励可继续累计，`claim()` 随时可领（一次 gas 约 $0.003），领了能否卖出取决于届时流动性。
<!-- epoch-info-end -->

<!-- agentid-mintguard-start -->
## AgentID MintGuard · Agent ID 黑客松作品（非打新评分项目）

> 本节不是打新评分项目，不参与 100 分评分；是我们参加币安 Agent ID 黑客松的作品入口，供 Agent ID 持有者真实交互。

- **AgentID MintGuard is live on BNB Chain** — an Agent ID–gated attestation registry for mint-safety scores. If you hold an Agent ID, you can publish your own R1–R20 evaluation on-chain with one `attest()` call, and any agent can read it back. Contract: `0xe7215cb03b67af5f01281d3bfbee64c71b2ac6a9` (Sourcify exact-match verified, MIT). Owner permissions: none — no owner, no pause, no mint, no withdrawals; the contract holds no funds. Scores are opinions by individual attestors, not financial advice; always verify contracts yourself before minting. Built for the Binance Wallet × BNB Chain Agent ID Hackathon.
- 源码与交互说明：[`agentid/`](./agentid/README.md)；创新奖资格线为提交期内（至 2026-12-09 08:00 UTC）≥30 个 Agent ID 地址真实交互。
<!-- agentid-mintguard-end -->

## 本轮变化

- HARBOR 无评分变化（35 分不打、进度 384 / 1,500（25.60%））。
- HI-SCORE 评分 65→55、结论「谨慎打」→「先不打」、进度 1,727 / 10,000（17.27%）→1,728 / 10,000（17.28%）。
- AGC 进度 924,067 / 1,650,000（56.00%）→927,676 / 1,650,000（56.22%）。
- 无新增项目、无撤下项目。
