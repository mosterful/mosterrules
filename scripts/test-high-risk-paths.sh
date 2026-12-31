#!/usr/bin/env bash
# Assert the high-risk path gate matcher: bash [[ =~ ]] plus the .env exemption.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
regex_file="$root/scripts/high-risk-paths.regex"
match_file="$root/.github/workflows/high-risk-match.sh"

if [[ ! -f "$regex_file" ]]; then
  echo "FAIL: missing $regex_file" >&2
  exit 1
fi
if [[ ! -f "$match_file" ]]; then
  echo "FAIL: missing $match_file" >&2
  exit 1
fi
if [[ ! -s "$match_file" ]]; then
  echo "FAIL: $match_file is empty" >&2
  exit 1
fi

high_risk="$(<"$regex_file")"
if [[ -z "$high_risk" ]]; then
  echo "FAIL: $regex_file is empty" >&2
  exit 1
fi

# shellcheck source=/dev/null
if ! source "$match_file"; then
  echo "FAIL: could not source $match_file" >&2
  exit 1
fi
if ! declare -F high_risk_path_match >/dev/null; then
  echo "FAIL: $match_file does not define high_risk_path_match" >&2
  exit 1
fi

fail=0

expect_match() {
  local file=$1
  local rc=0
  high_risk_path_match "$file" "$high_risk" || rc=$?
  if [[ "$rc" -eq 0 ]]; then
    echo "PASS: matches $file"
  elif [[ "$rc" -eq 1 ]]; then
    echo "FAIL: expected match: $file" >&2
    fail=1
  else
    echo "FAIL: match error for $file (status $rc)" >&2
    fail=1
  fi
}

expect_no_match() {
  local file=$1
  local rc=0
  high_risk_path_match "$file" "$high_risk" || rc=$?
  if [[ "$rc" -eq 1 ]]; then
    echo "PASS: no match $file"
  elif [[ "$rc" -eq 0 ]]; then
    echo "FAIL: expected no match: $file" >&2
    fail=1
  else
    echo "FAIL: match error for $file (status $rc)" >&2
    fail=1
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
expect_match 'scripts/check-rule-drift.sh'
expect_match 'scripts/rule-drift-allowlist.txt'
expect_match '.env.local'
expect_match '.env.example.local'
expect_match '.env.examples'
expect_match '.github/workflows/high-risk-match.sh'
expect_match '.github/actionlint.yaml'
expect_match '.github/actionlint.yml'

expect_no_match '.github/pull_request_template.md'
expect_no_match 'README.md'
expect_no_match 'SECURITY.md'
expect_no_match 'scripts/open-pr.sh'
expect_no_match '.env.example'
expect_no_match '.env.sample'
expect_no_match 'a/.env.example'
expect_no_match 'auth/.env.example'
expect_no_match 'scripts/check-rule-drift.sh.md'
expect_no_match '.github/actionlint.yaml.bak'
expect_no_match 'docs/actionlint.yaml'

if [[ "$fail" -ne 0 ]]; then
  echo "FAIL: high-risk path regex assertions failed" >&2
  exit 1
fi

echo "PASS: high-risk path regex assertions"
