# Run evidence

This directory contains Harbor job records used as evidence for the task.

| Job | Role | Final reward |
|---|---|---:|
| `2026-10-23__14-37-48` | Historical Claude Code + GLM-5.3 trial | 0.0 |
| `2026-11-30__21-11-39` | Oracle positive baseline | 1.0 |
| `2026-11-30__21-14-20` | Nop negative baseline | 0.0 |

Open the complete interactive view with:

```bash
harbor view jobs
```

The historical logs are minimally redacted: user and temporary workspace path
components are replaced with placeholders. Model message signatures, session
UUIDs, and checksums remain because they are provenance identifiers rather than
credentials.

See `docs/results.md` for the component-level interpretation.

