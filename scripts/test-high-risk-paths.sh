#!/usr/bin/env bash
# Assert scripts/high-risk-paths.regex matches the same way the gate does: bash [[ =~ ]].
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
regex_file="$root/scripts/high-risk-paths.regex"

if [[ ! -f "$regex_file" ]]; then
  echo "FAIL: missing $regex_file" >&2
  exit 1
fi

high_risk="$(<"$regex_file")"
if [[ -z "$high_risk" ]]; then
  echo "FAIL: $regex_file is empty" >&2
  exit 1
fi

fail=0

expect_match() {
  local file=$1
  if [[ "$file" =~ $high_risk ]]; then
    echo "PASS: matches $file"
  else
    echo "FAIL: expected match: $file" >&2
    fail=1
  fi
}

expect_no_match() {
  local file=$1
  if [[ "$file" =~ $high_risk ]]; then
    echo "FAIL: expected no match: $file" >&2
    fail=1
  else
    echo "PASS: no match $file"
  fi
}

expect_match '.github/workflows/x.yml'
expect_match '.github/workflows/shell.yml'
expect_match 'CODEOWNERS'
expect_match '.github/CODEOWNERS'
expect_match 'src/auth/x'
expect_match 'drizzle/x'
expect_match '.env'
expect_match 'a/.env.local'
expect_match 'scripts/high-risk-paths.regex'
expect_match 'scripts/test-high-risk-paths.sh'

expect_no_match '.github/pull_request_template.md'
expect_no_match 'README.md'
expect_no_match 'SECURITY.md'
expect_no_match 'scripts/open-pr.sh'

if [[ "$fail" -ne 0 ]]; then
  echo "FAIL: high-risk path regex assertions failed" >&2
  exit 1
fi

echo "PASS: high-risk path regex assertions"
