# Text2SQL Eval Forge

A long-horizon Harbor / Terminal-Bench-style environment for assessing whether an
agent can turn a realistic relational database into a high-quality Text2SQL
evaluation set.

The agent must install and populate MySQL, inspect a 95-table A-share company
database, discover data distributions, synthesize a mixed-difficulty JSONL
evaluation set, and satisfy a three-dimensional all-pass verifier.

## Why this task

Generating a useful Text2SQL benchmark is more than writing executable SQL. A
credible evaluation set must combine difficulty calibration, schema coverage,
semantic diversity, executable gold SQL, effective filters, and evidence that
the author inspected the data rather than filling templates.

This task operationalizes those concerns as a long-horizon agent environment:

- The runtime starts without a database server, so the agent must build the
  environment and import the provided dump.
- The target has approximately 95 tables spanning company profiles, governance,
  ESG/CSR, earnings briefings, and multiple financial-statement formats.
- The agent has a 5-hour budget and must decide how to allocate exploration,
  generation, validation, and repair.
- The verifier aggregates structure, correctness, and diversity with all-pass
  semantics, producing a sparse but machine-checkable reward.

## Verifier design

```mermaid
flowchart LR
    A[Agent] --> B[Harbor environment]
    B --> C[MySQL dump<br/>95 tables]
    A --> D[/app/output/eval_set.jsonl]
    D --> E[Structure]
    D --> F[Correctness]
    D --> G[Diversity]
    E --> H{All-pass reward}
    F --> H
    G --> H
    H --> I[0 or 1]
```

| Dimension | Representative checks |
|---|---|
| Structure | Valid JSONL, `N >= 100`, 2:4:3:1 difficulty ratio, difficulty shapes |
| Correctness | Every gold SQL executes, returns rows, filters are effective, data-aware selectivity/dispersion/coverage |
| Diversity | Unique IDs/questions/SQL, Jieba Jaccard, keyword and schema coverage, AST diversity |

The exact thresholds live in the task README and verifier configuration rather
than the agent instruction. This preserves room for exploration while keeping
the reward deterministic.

## Evidence

| Run | Agent | Result | Runtime | Notes |
|---|---|---:|---:|---|
| `2026-11-30__21-11-39` | Oracle | **1.0** | 2m 34s | All dimensions 1.0; 100-sample reference output |
| `2026-11-30__21-14-20` | Nop | **0.0** | 36s | Negative baseline leaves no valid output |
| `2026-10-23__14-37-48` | Claude Code + GLM-5.3 | **0.0** | 30m 09s | Historical 143-step trial; 11/15 verifier components passed |

The historical agent trial is retained as a negative result and diagnostic
artifact. It exposed an instruction/verifier mismatch in the original
`difficulty_shape` check, which was subsequently corrected. The current task
passes Oracle and rejects Nop.

See [Results](docs/results.md) for component-level details and
[Jobs](jobs/README.md) for the artifact map. A concise
[portfolio summary](docs/portfolio-summary.md) provides project and
resume-oriented descriptions.

## Quick start

Prerequisites:

- Docker with at least 10 GB free disk space
- Harbor CLI
- Approximately 2 GB memory for the task environment
- The `listedcompany_full.sql.gz` research dump

The raw dump is intentionally excluded from Git pending provenance review.
Install an authorized local copy into both Docker build contexts:

```bash
bash scripts/install_local_data.sh /path/to/listedcompany_full.sql.gz
```

```bash
docker pull ubuntu:24.04

harbor run -p task/text2sql-eval-forge -a oracle -n 1 -o jobs
harbor run -p task/text2sql-eval-forge -a nop -n 1 -o jobs
harbor view jobs
```

The explicit Ubuntu pull avoids a cold-start image pull consuming the 600-second
environment setup window.

## Repository layout

```text
.
├── README.md
├── task/text2sql-eval-forge/   # Harbor task: environment, tests, solution
├── jobs/                       # Historical and baseline runs
├── docs/                       # Architecture, results, reproduction, data notes
├── scripts/                    # Public-repository validation helpers
├── CITATION.cff
├── LICENSE
└── NOTICE
```

## RL and agent-evaluation relevance

This repository provides an environment with a structured submission, a
deterministic verifier, and a sparse all-pass reward. It is suitable for agent
evaluation and future RL-style rollout or preference experiments.

No reinforcement-learning policy was trained in the runs included here. The
current evidence supports environment and reward engineering, not a claim of RL
training performance.

## Security and provenance

The historical job was copied from the original review pack and minimally
redacted before publication:

- Local absolute paths were replaced with placeholders.
- Raw credentials were not found by the repository scans.
- Session IDs, message signatures, and checksums may remain because they are
  provenance metadata rather than authentication secrets.

See [SECURITY.md](SECURITY.md) and [Data provenance](docs/data.md) before
obtaining or redistributing the database dump.

## Scope

This is an independent portfolio task following the Harbor and
Terminal-Bench-Science format. It is not presented as an officially merged
Terminal-Bench-Science benchmark task.

## Author

Xia.wang — Independent Researcher
Contact: [wang.nlqf@163.com](mailto:wang.nlqf@163.com)
