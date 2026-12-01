# 任务架构

## 环境设计

Harbor 启动的 Ubuntu 环境包含：

- `/app/data/listedcompany_full.sql.gz`；
- `/app/output/`，用于存放 Agent 提交的评测集；
- Agent 阶段允许公网访问，以便安装数据库和探索数据。

Verifier 在独立、无网络的容器中运行，并预先把数据库 bake 进镜像。这样验收不依赖 Agent 在考场中安装的服务，提升可重复性。

## Agent 工作流

```mermaid
flowchart TD
    A["安装数据库"] --> B["导入约 95 张表的数据"]
    B --> C["探索 schema 和数据分布"]
    C --> D["按 2:4:3:1 生成不同难度的问题"]
    D --> E["验证 SQL 执行和过滤条件"]
    E --> F["检查问法、库表和 AST 多样性"]
    F --> G["修复失败项"]
    G --> H["写入 /app/output/eval_set.jsonl"]
```

题目故意不替 Agent 准备数据库。环境搭建本身属于长程任务的一部分，而不是隐藏的前置条件。

## Reward 结构

Verifier 包含三个检查组。

### 结构

检查输出是否存在、JSONL 是否合法、样本数量、难度分布和 SQL 形态。

### 正确性

检查 SQL 是否可执行、结果是否非空、过滤条件是否有效，以及三项数据感知指标：

- 选择性；
- 结果与数据库的相对离散度；
- 引用列覆盖。

### 多样性

检查问题与 SQL 唯一性、Jieba 问题相似度、关键词覆盖、库表覆盖、SELECT 投影多样性和 SQL AST 形态多样性。

每个组都采用 `all-pass` 聚合：任意组件失败，该组得分为 0；任意组为 0，最终 reward 为 0。

## 设计取舍

全通过 reward 的判定严格且便于机器验证，但也会让标量 reward 隐藏部分进展。因此，`reward-details.json` 中的组件级结果必须与最终结果一起保留，才能分析 Agent 的真实行为。
