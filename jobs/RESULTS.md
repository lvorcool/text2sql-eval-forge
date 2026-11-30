# 结果汇总

本文件只做结果汇总。原始日志和 verifier 明细始终保存在 `jobs/<时间>/<trial>/` 下。

## 基线结果

当前修正版任务的 checksum 为：

```text
dfadd8c6ef035c6d5750aae9e6708f2f09c290379e5c7f39294f2ff2575f7c2f
```

| 基线 | Job | Reward | 结构 | 正确性 | 多样性 | 耗时 |
|---|---|---:|---:|---:|---:|---:|
| Oracle | `2026-11-30__21-11-39` | 1.0 | 1.0 | 1.0 | 1.0 | 2 分 34 秒 |
| Nop | `2026-11-30__21-14-20` | 0.0 | 0.0 | 0.0 | 0.0 | 36 秒 |

原始结果：

- Oracle：[result.json](2026-11-30__21-11-39/text2sql-eval-forge__KTwX5Dm/result.json)
- Oracle 组件明细：[reward-details.json](2026-11-30__21-11-39/text2sql-eval-forge__KTwX5Dm/verifier/reward-details.json)
- Nop：[result.json](2026-11-30__21-14-20/text2sql-eval-forge__J9jC29U/result.json)
- Nop 组件明细：[reward-details.json](2026-11-30__21-14-20/text2sql-eval-forge__J9jC29U/verifier/reward-details.json)

Oracle 生成了 100 条参考评测集，并满足全部 verifier 组件。Nop 没有生成有效提交，所有维度均为 0。

## 历史 Agent trial

| 项目 | 内容 |
|---|---|
| Job | `2026-10-23__14-37-48` |
| Agent | Claude Code + GLM-5.3 |
| 步数 | 约 143 步 |
| 耗时 | 30 分 09 秒 |
| 输入 token | 19,468,959 |
| 缓存输入 token | 19,187,072 |
| 输出 token | 159,995 |
| 记录成本 | 15.002846 美元 |
| 最终 reward | 0.0 |
| 历史 task checksum | `95cfa791b17f035d9783751017d31cfa710b01696b59a57716fabd10f4958a52` |

历史记录入口：

- [Trial 总结](2026-10-23__14-37-48/text2sql-eval-forge__YZ7fEQV/SUMMARY.md)
- [版本来源与修复说明](2026-10-23__14-37-48/text2sql-eval-forge__YZ7fEQV/PROVENANCE.md)
- [原始 result.json](2026-10-23__14-37-48/text2sql-eval-forge__YZ7fEQV/result.json)
- [组件级 reward-details.json](2026-10-23__14-37-48/text2sql-eval-forge__YZ7fEQV/verifier/reward-details.json)
- [完整轨迹 trajectory.json](2026-10-23__14-37-48/text2sql-eval-forge__YZ7fEQV/agent/trajectory.json)
- [原始 Agent 日志 claude-code.txt](2026-10-23__14-37-48/text2sql-eval-forge__YZ7fEQV/agent/claude-code.txt)

### 组件结果

| 检查组 | 通过 | 失败 |
|---|---:|---|
| 结构 | 3/4 | `difficulty_shape` |
| 正确性 | 4/5 | `filter_effective` |
| 多样性 | 4/6 | `question_jaccard`、`sql_ast_diversity` |

## 结果解读

历史 trial 在数据探索和 SQL 可执行性方面表现较好：所有金标 SQL 均可执行、结果非空，并通过三项 data-aware 检查；关键词覆盖、库表覆盖、唯一性和投影多样性也达标。

同时暴露了三类 Agent 侧问题：

- 没有逐个移除全部 WHERE/HAVING 条件检查过滤有效性；
- 使用的问题相似度算法与 verifier 不一致；
- 没有直接控制 SQL AST 级结构重复。

另外发现一个 verifier 侧误判：旧版 `difficulty_shape` 要求同时出现 `GROUP BY` 和 `HAVING`，而题面要求是二者满足其一。当前任务已修正。

因此，历史日志应作为负结果和调试材料阅读，不能作为当前修正版任务的成绩。
