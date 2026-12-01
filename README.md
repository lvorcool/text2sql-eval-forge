# Text2SQL Eval Forge

一个基于 Harbor / Terminal-Bench 风格构建的长程 Agent 评测环境，用来评估智能体能否把真实关系型数据库转化为高质量的 Text2SQL 评测集。

智能体需要自行安装并导入 MySQL、探索约 95 张 A 股上市公司数据表、分析数据分布、生成包含不同难度层次的 JSONL 评测集，并通过结构、正确性和多样性三个维度的全通过式验收。

## 为什么做这个任务

高质量 Text2SQL 评测集不只是“写出能执行的 SQL”。它还需要同时满足：

- 难度层次和 SQL 形态匹配；
- 问题与金标 SQL 语义一致；
- SQL 可执行且结果非空；
- WHERE / HAVING 条件真正影响结果；
- 题目贴合数据库的真实分布；
- 问法、字段、表覆盖和 SQL AST 具有足够多样性。

本项目把这些要求实现为一个长程 Agent 环境：

- 初始环境没有数据库服务，Agent 必须自行搭建和导入数据；
- 数据库包含公司档案、治理、股东、ESG/CSR、业绩说明会和多种财报结构；
- Agent 有 5 小时预算，需要自主分配探索、生成、验证和修复时间；
- Verifier 使用 `all-pass` 聚合，产生稀疏但可机器验证的 reward。

## 验收架构

```mermaid
flowchart LR
    A["智能体"] --> B["Harbor 环境"]
    B --> C["MySQL dump<br/>约 95 张表"]
    A --> D["/app/output/eval_set.jsonl"]
    D --> E["结构检查"]
    D --> F["正确性检查"]
    D --> G["多样性检查"]
    E --> H{"全部通过"}
    F --> H
    G --> H
    H --> I["reward: 0 或 1"]
```

| 维度 | 主要检查 |
|---|---|
| 结构 | JSONL 合法、`N >= 100`、难度比例 2:4:3:1、难度形态匹配 |
| 正确性 | SQL 可执行且有结果、过滤条件有效、数据感知的选择性/离散度/列覆盖 |
| 多样性 | ID/问题/SQL 去重、Jieba 相似度、关键词与库表覆盖、SELECT 与 AST 多样性 |

精确阈值放在任务 README 和 verifier 配置中，不直接写进 Agent 题面。这样既保留探索空间，也保证评分可重复。

## 基线结果

| 运行 | Agent | Reward | 耗时 | 说明 |
|---|---|---:|---:|---|
| `2026-11-30__21-11-39` | Oracle | **1.0** | 2 分 34 秒 | 三个维度均为 1.0，生成 100 条参考评测集 |
| `2026-11-30__21-14-20` | Nop | **0.0** | 36 秒 | 未提交有效结果，三个维度均为 0.0 |
| `2026-10-23__14-37-48` | Claude Code + GLM-5.3 | **0.0** | 30 分 09 秒 | 历史 143 步 trial，15 个组件通过 11 个 |

历史 Agent trial 作为负结果和诊断材料保留。它暴露了旧版 `difficulty_shape` 检查与题面不一致的问题，该问题后来已经修复。当前版本可以通过 Oracle，并正确拒绝 Nop。

所有结果汇总在 [jobs/RESULTS.md](jobs/RESULTS.md)，原始运行记录位于 `jobs/<时间>/<trial>/`。

可直接用于简历的项目描述见 [docs/portfolio-summary.md](docs/portfolio-summary.md)。

## 快速复现

环境要求：

- Docker，至少 10 GB 可用空间；
- Harbor CLI；
- 约 2 GB 内存；
- 一份获得授权的 `listedcompany_full.sql.gz` 数据副本。

数据库 dump 来自公开数据平台，但公开可下载不等同于允许再分发，因此默认不提交到 Git。

如果当前工作区中的下面两个文件已经存在，就不需要执行安装脚本：

- `task/text2sql-eval-forge/environment/listedcompany_full.sql.gz`
- `task/text2sql-eval-forge/tests/listedcompany_full.sql.gz`

只有在新克隆仓库、更换机器或文件缺失时，才需要准备数据并执行：

```bash
bash scripts/install_local_data.sh "$HOME/Downloads/listedcompany_full.sql.gz"
```

如果文件在其他位置，将路径替换为实际下载路径即可。

然后运行基线：

```bash
docker pull ubuntu:24.04

harbor run -p task/text2sql-eval-forge -a oracle -n 1 -o jobs
harbor run -p task/text2sql-eval-forge -a nop -n 1 -o jobs

harbor view jobs
```

首次运行时预先拉取 Ubuntu 镜像，可以避免基础镜像下载占满 600 秒的环境启动窗口。

## 目录结构

```text
.
├── README.md
├── task/text2sql-eval-forge/   # Harbor 任务、环境、测试和参考解
├── jobs/                       # 基线结果、历史 trial 和原始日志
├── docs/                       # 架构、复现和数据说明
├── scripts/                    # 数据安装与公开前检查脚本
├── CITATION.cff
├── LICENSE
└── NOTICE
```

## 与强化学习的关系

本项目提供结构化提交、确定性 verifier 和稀疏全通过 reward，适合用于 Agent 评估，也可以作为后续 RL rollout、偏好比较或课程学习实验的环境基础。

当前仓库没有训练强化学习策略。现有结果证明的是环境和奖励设计、Oracle/Nop 基线以及长程 Agent 行为分析，不应表述为“完成了强化学习训练”。

## 安全与数据发布

历史 job 已完成公开前脱敏：

- 本机绝对路径替换为占位符；
- 未发现已验证的 API Key、Bearer token、密码或私钥；
- session ID、消息签名和校验和属于溯源信息，不是认证凭据。

发布新日志前请阅读 [SECURITY.md](SECURITY.md)，并运行：

```bash
bash scripts/check_public_repo.sh
```

数据库使用限制见 [docs/data.md](docs/data.md)。

## 项目定位

这是一个独立作品集任务，遵循 Harbor 和 Terminal-Bench-Science 的任务格式，但不是已经正式合并进 Terminal-Bench-Science 的官方题目。

## 作者

Xia.wang，独立研究者
联系邮箱：[wang.nlqf@163.com](mailto:wang.nlqf@163.com)
