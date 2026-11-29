#!/usr/bin/env bash
# Fails if the current commit has more suppression comments than BASE.
set -euo pipefail
base="${1:-origin/main}"
pattern='noqa|type: *ignore|pragma: *no cover|nosec|eslint-disable|stylelint-disable|@ts-ignore'

count() {
  git grep -E -c "$pattern" "$1" -- . ':!scripts/suppressions-check.sh' ':!*.md' \
    2>/dev/null | awk -F: '{ total += $NF } END { print total + 0 }'
}

before=$(count "$base")
after=$(count HEAD)
echo "suppressions: base=$before now=$after"
if [ "$after" -gt "$before" ]; then
  echo "FAIL: this change adds suppression comments. Fix the code instead."
  exit 1
fi