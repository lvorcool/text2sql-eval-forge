#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

failed=0

if rg -n -i \
  -e 'sk-[A-Za-z0-9_-]{16,}' \
  -e 'gh[pousr]_[A-Za-z0-9]{20,}' \
  -e 'AKIA[0-9A-Z]{16}' \
  -e 'xox[baprs]-[A-Za-z0-9-]{10,}' \
  -e 'BEGIN (RSA|OPENSSH|EC) PRIVATE KEY' \
  .; then
  echo "Potential credential pattern found." >&2
  failed=1
fi

if rg -n -e '/Users/[A-Za-z0-9._-]+' -e '/home/[A-Za-z0-9._-]+' . \
  --glob '!README.md' \
  --glob '!docs/**' \
  --glob '!SECURITY.md' \
  --glob '!scripts/check_public_repo.sh'; then
  echo "Unredacted local path found." >&2
  failed=1
fi

if command -v detect-secrets >/dev/null 2>&1; then
  scan_file="/tmp/text2sql-eval-forge-secret-scan.json"
  detect-secrets scan --all-files --exclude-files '\.(gz|png|jpg|jpeg|pdf)$' . \
    > "$scan_file"

  if jq -e '[.results[][] | select(.is_verified == true)] | length > 0' \
    "$scan_file" >/dev/null; then
    echo "detect-secrets found a verified credential." >&2
    failed=1
  fi

  echo "detect-secrets result: $scan_file"
else
  echo "detect-secrets is not installed; high-confidence checks completed." >&2
fi

if (( failed )); then
  exit 1
fi

echo "Public repository checks passed."
