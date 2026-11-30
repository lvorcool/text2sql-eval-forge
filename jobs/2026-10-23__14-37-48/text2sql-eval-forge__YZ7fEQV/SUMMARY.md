# 历史 trial 摘要

| 项目 | 内容 |
|---|---|
| Agent | Claude Code + GLM-5.3 |
| 步数 | 约 143 步 |
| 耗时 | 30 分 09 秒 |
| 输入 token | 19,468,959 |
| 缓存输入 token | 19,187,072 |
| 输出 token | 159,995 |
| 成本 | 15.002846 美元 |
| 最终 reward | 0.0 |

## 通过的组件

- `files_exist`
- `json_schema_valid`
- `difficulty_distribution`
- `sql_executable`
- `data_aware_selectivity`
- `data_aware_dispersion`
- `data_aware_column_coverage`
- `keyword_coverage`
- `no_duplicates`
- `schema_coverage`
- `select_field_diversity`

## 失败的组件

- `difficulty_shape`：旧版 verifier 与题面不一致，当前版本已修复；
- `filter_effective`；
- `question_jaccard`；
- `sql_ast_diversity`。

Agent 侧自检曾报告全部通过，但正式 verifier 未通过。这说明自检工具必须复用权威 verifier 的度量定义，而不是使用相近但不一致的替代算法。
