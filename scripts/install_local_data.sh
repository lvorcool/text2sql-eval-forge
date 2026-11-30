#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 /path/to/listedcompany_full.sql.gz" >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_dump="$1"
expected="4170e35107ed132fb13123019c5e1f93eb1ee639421dd26d39efae922839aa9e"

if [[ ! -f "$source_dump" ]]; then
  echo "dump not found: $source_dump" >&2
  exit 1
fi

if command -v sha256sum >/dev/null 2>&1; then
  actual="$(sha256sum "$source_dump" | awk '{print $1}')"
else
  actual="$(shasum -a 256 "$source_dump" | awk '{print $1}')"
fi

if [[ "$actual" != "$expected" ]]; then
  echo "SHA-256 mismatch" >&2
  echo "expected: $expected" >&2
  echo "actual:   $actual" >&2
  exit 1
fi

install -p -m 644 \
  "$source_dump" \
  "$repo_root/task/text2sql-eval-forge/environment/listedcompany_full.sql.gz"
install -p -m 644 \
  "$source_dump" \
  "$repo_root/task/text2sql-eval-forge/tests/listedcompany_full.sql.gz"

echo "Installed verified dump into both Docker build contexts."
