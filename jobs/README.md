# Job 与结果目录

历史运行结果、Oracle/Nop 基线和原始日志都放在本目录。

| Job | 用途 | 最终 reward |
|---|---|---:|
| `2026-10-23__14-37-48` | Claude Code + GLM-5.3 历史 trial | 0.0 |
| `2026-11-30__21-11-39` | Oracle 正基线 | 1.0 |
| `2026-11-30__21-14-20` | Nop 负基线 | 0.0 |

结果汇总见 [RESULTS.md](RESULTS.md)。

每个 trial 的原始记录位于 `jobs/<时间>/<trial>/`，主要文件包括：

- `result.json`：最终结果；
- `verifier/reward.json`：聚合 reward；
- `verifier/reward-details.json`：各组件得分；
- `agent/`：Agent 轨迹或原始日志；
- `artifacts/`：Agent 产物。

使用 Harbor 查看：

```bash
harbor view jobs
```

历史日志已进行最小化脱敏：本机用户目录和个人临时目录替换为占位符。模型消息签名、session UUID 和校验和属于溯源标识，不是认证凭据。
