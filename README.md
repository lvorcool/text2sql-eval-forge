# Text2SQL Eval Forge

一个基于 Harbor / Terminal-Bench 的长程 Agent 评测任务：给定约 95 张 A 股上市公司数据表，Agent 需要自行安装 MySQL、导入数据、探索分布，并生成符合难度、正确性和多样性要求的 Text2SQL 评测集。

## 任务设计

- Agent 阶段允许联网，需要自行安装并导入 MySQL。
- Verifier 阶段使用独立的离线 MariaDB 环境。
- 结构检查：JSONL 合法、样本数量、难度比例 2:4:3:1、SQL 形态。
- 正确性检查：SQL 可执行且非空、过滤条件有效、选择性/离散度/列覆盖。
- 多样性检查：问题与 SQL 去重、Jieba 相似度、关键词与表覆盖、SELECT 与 AST 多样性。
- 三个维度均采用 `all-pass`，最终 reward 为 0 或 1。

详细阈值见 [任务说明](task/text2sql-eval-forge/README.md)。

## 运行结果

| 运行 | Agent | Reward | 说明 |
|---|---|---:|---|
| [2026-12-01 Oracle](jobs/2026-12-01__12-47-42) | Oracle | **1.0** | structure、correctness、diversity 均为 1.0 |
| [2026-12-01 Nop](jobs/2026-12-01__12-45-49) | Nop | **0.0** | 无有效输出，三个维度均为 0.0 |
| [2026-10-23 历史 trial](jobs/2026-10-23__14-37-48) | Claude Code + GLM-5.3 | **0.0** | 143 步；15 个检查通过 11 个 |

历史 trial 对应修复前的任务版本，其中 `difficulty_shape` 曾把题面的“GROUP BY 或 HAVING”错误实现为“且”。该问题已经修复，因此历史结果不能作为当前版本的成绩。

原始结果在各 job 目录中：

- `result.json`：最终结果；
- `verifier/reward-details.json`：组件级得分；
- `agent/`：Agent 轨迹或原始日志；
- `artifacts/`：Oracle 生成的评测集。

## 复现

需要 Harbor CLI、Docker、约 10 GB 磁盘空间和约 2 GB 内存。

当前工作区已经包含两份 `listedcompany_full.sql.gz`，可以直接运行：

```bash
docker pull ubuntu:24.04
harbor run -p task/text2sql-eval-forge -a oracle -n 1 -o jobs
harbor run -p task/text2sql-eval-forge -a nop -n 1 -o jobs
harbor view jobs
```

数据文件默认不提交到 Git。新克隆仓库或文件缺失时，需要从公开数据平台下载 `listedcompany_full.sql.gz`，再执行：

```bash
bash scripts/install_local_data.sh "$HOME/Downloads/listedcompany_full.sql.gz"
```

预期 SHA-256：

```text
4170e35107ed132fb13123019c5e1f93eb1ee639421dd26d39efae922839aa9e
```

## 目录

```text
.
├── README.md
├── task/text2sql-eval-forge/   # Harbor 任务、环境、测试和参考解
├── jobs/                       # Oracle、Nop 和历史 trial 日志
└── scripts/                    # 数据安装和公开前检查
```

## 日志与安全

历史日志已经完成敏感信息扫描和最小化脱敏：本机路径替换为占位符，没有发现已验证的 API Key、Bearer token、密码或私钥。

发布新日志前可运行：

```bash
bash scripts/check_public_repo.sh
```

## 项目定位

本项目是独立作品集任务，遵循 Harbor 和 Terminal-Bench-Science 的任务格式，但不是已经正式合并进 Terminal-Bench-Science 的官方题目。

代码使用 [Apache License 2.0](LICENSE)。
