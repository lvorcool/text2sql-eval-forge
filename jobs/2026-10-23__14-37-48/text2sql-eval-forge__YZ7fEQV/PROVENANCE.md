# Historical trial provenance

- Original job: `2026-10-23__14-37-48`
- Trial: `text2sql-eval-forge__YZ7fEQV`
- Agent: Claude Code with GLM-5.3
- Historical task checksum: `95cfa791b17f035d9783751017d31cfa710b01696b59a57716fabd10f4958a52`
- Current corrected task checksum: `dfadd8c6ef035c6d5750aae9e6708f2f09c290379e5c7f39294f2ff2575f7c2f`

This job predates the correction to `difficulty_shape`. The original verifier
required both `GROUP BY` and `HAVING` for intermediate questions, while the
instruction allowed either. The historical result therefore must not be treated
as an evaluation of the current task version.

Publication redaction:

- The personal home path was replaced with `/Users/<user>`.
- Personal `T` directories below `/private/var/folders/` were replaced with
  `/private/var/folders/<redacted>/T`.
- No credential values were found.
