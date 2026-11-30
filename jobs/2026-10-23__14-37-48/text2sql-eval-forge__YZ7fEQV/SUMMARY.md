# Trial summary

| Field | Value |
|---|---|
| Agent | Claude Code + GLM-5.3 |
| Steps | approximately 143 |
| Runtime | 30m 09s |
| Input tokens | 19,468,959 |
| Cached input tokens | 19,187,072 |
| Output tokens | 159,995 |
| Cost | USD 15.002846 |
| Final reward | 0.0 |

## Passed components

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

## Failed components

- `difficulty_shape` (historical verifier mismatch, fixed in the current task)
- `filter_effective`
- `question_jaccard`
- `sql_ast_diversity`

The agent reported that its own self-check passed. The divergence shows that a
self-verifier must reuse the authoritative metric definitions rather than a
nearby proxy.

