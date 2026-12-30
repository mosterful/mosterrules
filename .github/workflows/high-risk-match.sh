#!/usr/bin/env bash
# Shared high-risk path matcher for the gate and scripts/test-high-risk-paths.sh.
# Sourcing this file only defines high_risk_path_match. It has no other effect.
#
# high_risk_path_match FILE HIGH_RISK_REGEX
#   return 0  FILE is high-risk
#   return 1  FILE is empty, exempt, or not high-risk
# An invalid regex or other match error exits 1 so it cannot be read as
# "not high risk", including when the caller is an `if` and set -e is off.
#
# Only .env.example and .env.sample, in any directory, are exempt.

high_risk_path_match() {
  local file=${1-}
  local high_risk=${2-}
  local env_example='(^|/)\.env\.(example|sample)$'
  local rc=0
  local had_errexit=0

  if [[ -z "$file" ]]; then
    return 1
  fi
  if [[ -z "$high_risk" ]]; then
    echo "FAIL: high-risk path regex is empty" >&2
    exit 1
  fi

  case $- in
    *e*) had_errexit=1 ;;
  esac

  set +e
  [[ "$file" =~ $env_example ]]
  rc=$?
  if [[ "$had_errexit" -eq 1 ]]; then
    set -e
  fi
  if [[ "$rc" -eq 0 ]]; then
    return 1
  fi
  if [[ "$rc" -ne 1 ]]; then
    echo "FAIL: high-risk exemption match failed for ${file} (status ${rc})" >&2
    exit 1
  fi

  set +e
  [[ "$file" =~ $high_risk ]]
  rc=$?
  if [[ "$had_errexit" -eq 1 ]]; then
    set -e
  fi
  if [[ "$rc" -eq 0 ]]; then
    return 0
  fi
  if [[ "$rc" -eq 1 ]]; then
    return 1
  fi
  echo "FAIL: high-risk path match failed for ${file} (status ${rc})" >&2
  exit 1
}
