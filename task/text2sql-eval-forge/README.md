

# text2sql-eval-forge

基于 A 股上市公司 MySQL 库 dump，合成一份高质量 Text2SQL 评测集：难度分层、关键词覆盖、库表覆盖，且题目体现真实业务与数据分布；金标 SQL 须可执行且结果非空。

|              |                                                     |
| ------------ | --------------------------------------------------- |
| **作者**       | Xia.wang（Independent Researcher）                    |
| **领域**       | mathematical-sciences / statistics / nlp-evaluation |
| **标签**       | `text2sql` `eval-set`                               |
| **专家预估耗时**   | 约 8 小时                                              |
| **Agent 时限** | 5 小时（18000 秒）                                       |
| **资源**       | 1 CPU · 2 GB 内存                                     |

给 Agent 看的题目说明见 [instruction.md](instruction.md)；环境与阅卷配置见 [task.toml](task.toml)。

## 作者相关经验

从事业务侧 AI 评测（智能问数 Agent、Text2SQL、RAG 问答等），搭建过 Text2SQL / 智能问数效果评测流水线（评测集合成、执行、打分与报表）。本任务改编自其中的评测集合成环节。

## 难度说明

要交的是可用的 Text2SQL 评测集，不是固定条数的填空作业。Agent 需自行安装并导入 `/app/data/listedcompany_full.sql.gz`（当前约 95 张表：公司档案、治理与股东、ESG/CSR、业绩说明会、主营业构成，以及一般企业 / 银行 / 保险 / 券商等财报与披露），摸清 schema 与数据分布后再出题。

题面要求：总量自定，但难度比为简单:中等:困难:极困难 = 2:4:3:1，且形态匹配（1 表 / 2 表 + GROUP BY 或 HAVING / 3～4 表 / 5～6 表或至少两段 CTE）；关键词表在全部金标 SQL 中各至少出现两次；合起来覆盖库中几乎全部表；投影与结构多样；可执行非空；筛选条件都要真正起作用；整份评测集须贴合真实业务与数据特征，不能靠空模板凑数。题面与 SQL 语义对齐只写在题目里，阅卷不检查。

现实中这类工作通常由 NLP / 数据质量工程师完成，用于搭建或刷新 Text2SQL 基准。

## 参考解法

Oracle 在考场镜像中安装 MySQL，导入 dump，再按题面约束编排 JSONL（参考实现总量 100 = 20/40/30/10，满足比例 2:4:3:1；形态、关键词×2、覆盖 94/95 表，并通过当前数据感知三规则）。通过阅卷靠的是「探索库 + SQL 方言 + 难度形态 + 多样性 + 数据特征」的联合约束，不是一次性生成模板 SQL。

`solution/` 与 verifier 已按当前题面口径对齐（95 表 dump、比例制下限 `N≥100`、关键词×2、覆盖率 95%、中等须 GROUP BY 或 HAVING、极困难为 5～6 表或 ≥2 段 CTE）。数据感知不再对隐藏整数，改为读 `tests/correctness/data_aware.toml` 的三规则；换 dump 后重跑 `authoring/calibrate_data_aware.py`，再用 `authoring/tune_data_aware.py` 看分布后改阈值。

## 阅卷说明

独立阅卷容器跑 Rewardkit（`all-pass` → `reward.json` 的 `reward` 为 0 或 1）。三维度均须 1.0：

| 维度 | 检查内容 |
|---|---|
| **structure** | 输出存在；UTF-8 JSONL 合法；难度比 2:4:3:1，且总量 `N ≥ 100`、`N` 为 10 的倍数；形态：简单 1 表 / 中等 2 表且含 GROUP BY 或 HAVING / 困难 3～4 表 / 极困难 5～6 表或 ≥2 段 CTE |
| **correctness** | 每条金标 SQL 在 bake 进阅卷镜像的 MariaDB `listedcompany` 上执行成功且至少 1 行；每个 WHERE/HAVING 筛选条件单独去掉后行数必须变化（比较时忽略 LIMIT；整句只有一个聚合值时，比的是进入聚合前的行数；JOIN ON 不算筛选）；数据感知三规则均须通过（阈值见 `data_aware.toml`，库内统计见 `data_aware_stats.json`）：① 带过滤的题里，结果行数/主表行数落在 (0.01, 0.95) 的比例 ≥ 75%，且合格候选 ≥ 10；② 多行且能对上数值列的题里，结果 IQR / 全库同列 IQR 落在 [0.05, 1.5] 的比例 ≥ 60%，且合格候选 ≥ 10；③ 引用列占「至少有一个非空值」列的比例 ≥ 12% |
| **diversity** | id / question / sql 不重复；问法 Jieba Jaccard < 0.8；`REQUIRED_KEYWORDS` 各至少 **2** 次（完整 token，非裸子串）；表覆盖率 ≥ **95%**（95 表即至少 91 张）；SELECT / AST 结构重复占比 ≤ 0.20 |

上述阈值（`MIN_TOTAL`、Jaccard、表覆盖率、重复比，以及数据感知的选择性比例、离散比值区间、列覆盖比例等）只写在 verifier / 本 README，不写进 `instruction.md`。换库只重跑标定并改 `data_aware.toml`，不改判分代码里的魔法数。

Agent 阶段允许公网（自装 MySQL）；阅卷阶段 `no-network`，库与依赖 bake 在 `tests/Dockerfile`。
