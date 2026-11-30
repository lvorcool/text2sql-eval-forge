# 作品集摘要

## 项目描述

构建了一个遵循 Harbor 和 Terminal-Bench-Science 规范的长程 Text2SQL 评测环境。任务要求 Agent 自行安装数据库，探索约 95 张 A 股上市公司数据表，并在 SQL 可执行性、过滤有效性、覆盖度、难度和多样性约束下合成多维度 Text2SQL 评测集。

## 主要工作

- 设计覆盖结构、正确性和多样性的三维全通过式 verifier；
- 加入选择性、离散度和列覆盖等数据感知检查，使模板化 SQL 无法仅靠可执行性通过；
- 分别构建 Agent 与 Verifier 镜像，保持验收环境离线、独立和可复现；
- 建立 Oracle `reward=1.0`、Nop `reward=0.0` 的正负基线；
- 分析 143 步 Claude Code + GLM-5.3 trial，区分 Agent 自身问题与 verifier/题面不一致；
- 保留组件级失败记录和完整执行证据，而不是只展示一个聚合分数。

## 可直接用于简历的描述

- 设计并验证基于 Harbor/Terminal-Bench 的长程 Text2SQL 评测环境，覆盖约 95 张 MySQL 数据表，并建立确定性的 Oracle/Nop 正负基线。
- 实现结构、正确性和多样性三维全通过 reward，覆盖 SQL 执行、过滤有效性、数据分布检查，以及问题、schema 和 AST 多样性。
- 分析 143 步、约 15 美元的 GLM-5.3 Agent trial，定位 verifier 与题面不一致及 Agent 自检度量偏差，修正后重新验证至 Oracle reward 1.0。

## 表述注意事项

在仓库尚未加入实际策略训练或多随机种子 reward 优化实验前，建议表述为“设计了可用于强化学习/Agent 评估的可验证环境”。不要声称当前结果训练了强化学习模型。
