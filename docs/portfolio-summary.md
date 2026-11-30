# Portfolio summary

## Project description

Built a long-horizon Text2SQL benchmark environment on Harbor and
Terminal-Bench-Science conventions. The environment asks an agent to install a
database, explore a 95-table A-share company corpus, and synthesize a
multi-dimensional Text2SQL evaluation set under executable-SQL, filtering,
coverage, difficulty, and diversity constraints.

## Selected engineering outcomes

- Designed a three-dimensional all-pass verifier spanning structure,
  correctness, and diversity.
- Added data-aware checks for selectivity, dispersion, and column coverage so
  valid SQL cannot pass merely by using templates.
- Built independent agent and verifier images, keeping verification offline and
  reproducible.
- Established Oracle `reward=1.0` and Nop `reward=0.0` baselines.
- Analyzed a 143-step Claude Code + GLM-5.3 trial and separated agent-side
  failures from an instruction-verifier mismatch.
- Preserved component-level failures and full execution evidence instead of
  presenting only an aggregate score.

## Resume-ready bullets

- Designed and validated a long-horizon Harbor/Terminal-Bench environment for
  Text2SQL evaluation-set synthesis over a 95-table MySQL corpus, with
  deterministic Oracle and Nop baselines.
- Implemented a three-dimensional all-pass reward covering structural
  constraints, SQL execution/filter effectiveness, data-aware distribution
  checks, and question/schema/AST diversity.
- Analyzed a 143-step, $15 GLM-5.3 agent trial; identified verifier-instruction
  inconsistency and agent self-check/metric-alignment gaps, then corrected and
  revalidated the task to Oracle reward 1.0.

## Careful wording

Use "designed a verifiable environment suitable for RL/agent evaluation" unless
the repository later includes actual policy training or a multi-seed reward
optimization experiment. Do not claim that the included runs trained an RL
model.
