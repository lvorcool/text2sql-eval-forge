# Data provenance and redistribution

The task depends on `listedcompany_full.sql.gz`, an approximately 95-table
A-share listed-company relational database used for schema exploration and
Text2SQL evaluation.

SHA-256:

```text
4170e35107ed132fb13123019c5e1f93eb1ee639421dd26d39efae922839aa9e
```

The raw dump is excluded from Git by default because its redistribution terms
are not established by the original archive. An authorized local copy must be
placed in both `environment/` and `tests/` so the agent and verifier images can
be built independently from their own Docker contexts:

```bash
bash scripts/install_local_data.sh /path/to/listedcompany_full.sql.gz
```

## Before public redistribution

The original archive and task documentation do not contain enough licensing
information to establish the dump's public redistribution terms. The raw dump
is therefore ignored by Git. Verify the source, ownership, and applicable
license before changing that policy.

If redistribution is not permitted:

1. remove both `listedcompany_full.sql.gz` files from the public tree;
2. publish the SHA-256 and a controlled download/preparation procedure;
3. keep the verifier statistics tied to that exact dump;
4. document any access restrictions in the README.

The code and historical run evidence can be published independently of the raw
data once those steps are complete.
