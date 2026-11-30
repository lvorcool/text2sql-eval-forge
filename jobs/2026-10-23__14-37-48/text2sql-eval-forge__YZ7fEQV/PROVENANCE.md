# 历史 trial 来源说明

- 原始 Job：`2026-10-23__14-37-48`
- Trial：`text2sql-eval-forge__YZ7fEQV`
- Agent：Claude Code + GLM-5.3
- 历史 task checksum：`95cfa791b17f035d9783751017d31cfa710b01696b59a57716fabd10f4958a52`
- 当前修正版 checksum：`dfadd8c6ef035c6d5750aae9e6708f2f09c290379e5c7f39294f2ff2575f7c2f`

本次运行早于 `difficulty_shape` 修复。旧版 verifier 要求中等题同时包含 `GROUP BY` 和 `HAVING`，而题面允许二者满足其一。因此，这份历史结果不能作为当前任务的评测成绩。

公开前进行了以下脱敏：

- 本机用户目录替换为 `/Users/<user>`；
- `/private/var/folders/` 下的个人临时目录替换为 `/private/var/folders/<redacted>/T`；
- 未发现凭据值。
