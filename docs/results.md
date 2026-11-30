# Results

All new baseline runs use the corrected task version with checksum
`dfadd8c6ef035c6d5750aae9e6708f2f09c290379e5c7f39294f2ff2575f7c2f`.

## Baseline matrix

| Baseline | Job | Reward | Structure | Correctness | Diversity | Runtime |
|---|---|---:|---:|---:|---:|---:|
| Oracle | `2026-11-30__21-11-39` | 1.0 | 1.0 | 1.0 | 1.0 | 2m 34s |
| Nop | `2026-11-30__21-14-20` | 0.0 | 0.0 | 0.0 | 0.0 | 36s |

The Oracle run generated 100 evaluation examples and satisfied every verifier
component. Nop produced no valid submission and failed all dimensions.

These baselines verify that the task is solvable by the reference solution and
does not grant credit to an empty submission.

## Historical agent trial

| Field | Value |
|---|---|
| Job | `2026-10-23__14-37-48` |
| Agent | Claude Code + GLM-5.3 |
| Steps | approximately 143 |
| Runtime | 30m 09s |
| Input tokens | 19,468,959 |
| Cached input tokens | 19,187,072 |
| Output tokens | 159,995 |
| Recorded cost | USD 15.002846 |
| Final reward | 0.0 |
| Historical task checksum | `95cfa791b17f035d9783751017d31cfa710b01696b59a57716fabd10f4958a52` |

Component results:

| Group | Passed | Failed |
|---|---:|---|
| Structure | 3/4 | `difficulty_shape` |
| Correctness | 4/5 | `filter_effective` |
| Diversity | 4/6 | `question_jaccard`, `sql_ast_diversity` |

### Interpretation

The trial demonstrated strong data exploration and executable-SQL behavior:
all SQL ran, returned rows, and passed the three data-aware checks. It also
crossed keyword, schema, uniqueness, and projection-diversity thresholds.

The run exposed three agent-side gaps:

- filter removal checks did not cover every predicate;
- question similarity used a different metric from the verifier;
- AST-level structural duplication was not addressed directly.

One verifier-side false negative was also found: the original
`difficulty_shape` implementation required both `GROUP BY` and `HAVING`, while
the instruction described `GROUP BY or HAVING`. The current task corrects this.

The historical logs are intentionally retained as a negative result and should
not be interpreted as a score for the corrected task version.
