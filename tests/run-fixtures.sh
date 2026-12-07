#!/usr/bin/env bash
# Runs validate-report.py on every fixture. valid-* must pass, invalid-* must fail.
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
fail=0
for f in "$ROOT"/tests/fixtures/*.md; do
  name=$(basename "$f" .md)
  out=$(python3 "$ROOT/scripts/validate-report.py" "$f" 2>&1); rc=$?
  if [[ $name == valid-* && $rc -ne 0 ]] || [[ $name == invalid-* && $rc -eq 0 ]]; then
    echo "WRONG  $name (exit $rc)"; echo "$out" | sed 's/^/       /'; fail=1
  else
    echo "ok     $name: $(echo "$out" | head -1)"
  fi
done
exit $fail
