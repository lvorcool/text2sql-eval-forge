# 数据来源与再分发说明

任务依赖 `listedcompany_full.sql.gz`。这是一份约 95 张表的 A 股上市公司关系型数据库，用于 schema 探索和 Text2SQL 评测。

SHA-256：

```text
4170e35107ed132fb13123019c5e1f93eb1ee639421dd26d39efae922839aa9e
```

该文件由作者从公开数据平台下载。公开可下载不等同于允许公开再分发，因此原始 dump 默认被 Git 忽略，不进入公开提交历史。

如果当前工作区已经存在两份数据，不需要再次执行安装脚本。只有新克隆、换机器或文件缺失时，才需要将下载好的副本安装到 Agent 和 Verifier 两个 Docker 构建上下文中：

```bash
bash scripts/install_local_data.sh "$HOME/Downloads/listedcompany_full.sql.gz"
```

脚本会校验 SHA-256，并分别复制到：

- `task/text2sql-eval-forge/environment/listedcompany_full.sql.gz`
- `task/text2sql-eval-forge/tests/listedcompany_full.sql.gz`

## 改变发布策略前

必须先确认数据来源、所有权和再分发许可。

如果不能公开数据：

1. 继续保持两份 dump 被 Git 忽略；
2. 公开 SHA-256 和受控获取方式；
3. 确保 Verifier 统计文件对应同一份数据；
4. 在 README 中说明复现所需的数据限制。
