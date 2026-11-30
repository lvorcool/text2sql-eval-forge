# Architecture

## Environment

Harbor starts an Ubuntu environment containing:

- `/app/data/listedcompany_full.sql.gz`
- `/app/output/` for the evaluation-set submission
- Public network access during the agent phase, allowing database
  installation and exploration

The verifier runs in a separate, network-isolated environment with its own
database image. This prevents the verifier from depending on services installed
by the agent.

## Agent workflow

```mermaid
flowchart TD
    A[Install database engine] --> B[Import 95-table dump]
    B --> C[Explore schema and distributions]
    C --> D[Generate 2:4:3:1
        mixed-difficulty questions]
    D --> E[Validate SQL execution and filters]
    E --> F[Measure diversity and coverage]
    F --> G[Repair failures]
    G --> H[Write /app/output/eval_set.jsonl]
```

The environment intentionally leaves database setup to the agent. This makes
environment construction part of the long-horizon task instead of a hidden
precondition.

## Reward structure

The verifier has three groups:

### Structure

Checks output presence, JSONL validity, sample count, difficulty distribution,
and SQL shape.

### Correctness

Checks SQL executability, non-empty results, effective filters, and three
data-aware properties:

- selectivity;
- result-to-database dispersion;
- referenced-column coverage.

### Diversity

Checks unique questions and SQL, Jieba question similarity, keyword coverage,
schema coverage, select-projection diversity, and AST-shape diversity.

Each group uses all-pass aggregation. A single failed component makes its group
zero, and any zero group makes the final task reward zero.

## Design trade-off

All-pass rewards make the environment strict and easy to validate, but they also
hide partial progress in the scalar reward. The component-level
`reward-details.json` artifacts are important for diagnosing agent behavior and
should be retained alongside any aggregate result.
