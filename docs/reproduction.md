# 复现说明

## 环境要求

- Harbor CLI；
- Docker 或其他兼容运行时；
- 至少 10 GB 可用磁盘空间；
- 首次构建所需的网络访问；
- 一份获得授权的 `listedcompany_full.sql.gz`。

本次基线使用：

- Harbor 0.23.0；
- OrbStack 上的 Docker 29.4.0。

## 运行步骤

在仓库根目录执行：

```bash
docker pull ubuntu:24.04

harbor run -p task/text2sql-eval-forge -a oracle -n 1 -o jobs
harbor run -p task/text2sql-eval-forge -a nop -n 1 -o jobs
```

如果当前工作区已经存在以下两个文件，不需要执行数据安装脚本：

- `task/text2sql-eval-forge/environment/listedcompany_full.sql.gz`
- `task/text2sql-eval-forge/tests/listedcompany_full.sql.gz`

只有新克隆、换机器或文件缺失时，才先执行：

```bash
bash scripts/install_local_data.sh "$HOME/Downloads/listedcompany_full.sql.gz"
```

如果文件在其他位置，将路径替换为实际下载路径即可。

查看运行记录：

```bash
harbor view jobs
```

预期结果：

- Oracle：reward 1.0；
- Nop：reward 0.0。

## 关于首次超时

第一次运行 Oracle 时，`ubuntu:24.04` 尚未拉取，镜像下载消耗了 600 秒的环境启动时限，导致 `EnvironmentStartTimeoutError`。预先执行 `docker pull ubuntu:24.04` 后，Oracle 在 2 分 34 秒内完成。

这不是任务 verifier 或参考解失败。

## 主要产物

- 完整 job：`jobs/<时间>/`；
- trial 结果：`jobs/<时间>/<trial>/result.json`；
- 组件级 reward：`jobs/<时间>/<trial>/verifier/reward-details.json`；
- Oracle 输出：`jobs/2026-11-30__21-11-39/text2sql-eval-forge__KTwX5Dm/artifacts/app/output/eval_set.jsonl`。
