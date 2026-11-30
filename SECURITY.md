# Repository security and artifact handling

The included job logs are execution evidence and may contain paths, prompts,
model output, session identifiers, and generated code. Treat future logs as
potentially sensitive until reviewed.

## Scan status

On 2026-11-30, the repository was checked with:

- `detect-secrets` 1.5.0 across all non-binary files
- High-confidence scans for common cloud, GitHub, Slack, and private-key tokens
- Searches for local home directories and temporary workspace paths

No verified API keys, bearer credentials, passwords, or private keys were
identified. Local `/Users/<name>` and temporary directory components were
replaced with placeholders in the published copies.

High-entropy identifiers remain in some logs. These are model message
signatures, session UUIDs, content hashes, or task checksums and are retained
for traceability.

## Before publishing new runs

Run:

```bash
bash scripts/check_public_repo.sh
```

Review every finding rather than committing an unreviewed generated log.
Never publish a configuration file such as `~/.harbor/*-setting.json`.

To report a possible credential exposure, contact wang.nlqf@163.com.
