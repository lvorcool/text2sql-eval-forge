# Reproduction

## Requirements

- Harbor CLI
- Docker or a Docker-compatible runtime
- At least 10 GB free disk space
- Network access for the first image build
- An authorized copy of `listedcompany_full.sql.gz`

The recorded baseline used:

- Harbor 0.23.0
- Docker 29.4.0 on OrbStack

## Commands

Run from the repository root.

```bash
bash scripts/install_local_data.sh /path/to/listedcompany_full.sql.gz
docker pull ubuntu:24.04

harbor run -p task/text2sql-eval-forge -a oracle -n 1 -o jobs
harbor run -p task/text2sql-eval-forge -a nop -n 1 -o jobs
```

Inspect either job:

```bash
harbor view jobs
```

The Oracle command should finish with reward 1.0. Nop should finish with reward
0.0.

## Clean-run note

The first Oracle attempt in this workspace timed out while pulling
`ubuntu:24.04` during the 600-second environment startup window. After
pre-pulling the image, Oracle completed in 2m 34s. This is why the recommended
procedure includes `docker pull ubuntu:24.04`.

## Artifact locations

- Full job records: `jobs/<timestamp>/`
- Per-trial result: `jobs/<timestamp>/<trial>/result.json`
- Component reward breakdown: `jobs/<timestamp>/<trial>/verifier/reward-details.json`
- Oracle output: `jobs/2026-11-30__21-11-39/text2sql-eval-forge__KTwX5Dm/artifacts/app/output/eval_set.jsonl`
