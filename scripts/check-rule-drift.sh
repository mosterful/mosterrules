#!/usr/bin/env bash
# Fail when a paired rules/ file and its template/ copy have different
# version front matter, unless that rules/ path is listed in the allowlist.
# Also fail when any rules/**/*.md file, at any depth, other than a
# README.md, is neither in the pair map nor listed in the allowlist.
#
# Pairing is explicit. template/ does not use the same relative paths as
# rules/. Each rules/ file below maps to one template/ copy:
#
#   rules/agentic/3PS.md                 -> template/adapters/3PS.md
#   rules/agentic/devbot.md              -> template/adapters/devbot.md
#   rules/agentic/first-principles.md    -> template/core/first-principles.md
#   rules/agentic/llm-wiki-harness.md    -> template/addons/llm-wiki-harness.md
#   rules/gitflow/github.md              -> template/adapters/github.md
#   rules/gitflow/skullcandy.md          -> template/adapters/skullcandy.md
#   rules/github/biome.md                -> template/adapters/biome.md
#   rules/github/ruleset.md              -> template/adapters/ruleset.md
#   rules/versioning/date.md             -> template/core/date.md
#
# A mapped pair fails when either file is missing or has no version front
# matter. A version mismatch fails unless the rules/ path is allowlisted.
# template/ files that are not a copy of a rules/ file (apply guide, VALUES,
# LICENSE, adr, release-gate) are ignored.
#
# Allowlist: scripts/rule-drift-allowlist.txt
# One rules/ path per line, optionally followed by whitespace and a # reason.
# Blank lines and comments are ignored. A listed pair may keep different
# version values. A listed unmapped rules/ file is allowed to have no
# template/ twin.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
allowlist=${root}/scripts/rule-drift-allowlist.txt

# rules_path|template_path
pairs=(
  "rules/agentic/3PS.md|template/adapters/3PS.md"
  "rules/agentic/devbot.md|template/adapters/devbot.md"
  "rules/agentic/first-principles.md|template/core/first-principles.md"
  "rules/agentic/llm-wiki-harness.md|template/addons/llm-wiki-harness.md"
  "rules/gitflow/github.md|template/adapters/github.md"
  "rules/gitflow/skullcandy.md|template/adapters/skullcandy.md"
  "rules/github/biome.md|template/adapters/biome.md"
  "rules/github/ruleset.md|template/adapters/ruleset.md"
  "rules/versioning/date.md|template/core/date.md"
)

front_matter_version() {
  local file=$1
  awk '
    BEGIN { fm = 0 }
    /^---[[:space:]]*$/ {
      fm++
      if (fm == 2) exit
      next
    }
    fm == 1 && /^version:[[:space:]]*/ {
      sub(/^version:[[:space:]]*/, "")
      sub(/[[:space:]]+$/, "")
      print
      exit
    }
  ' "$file"
}

is_allowlisted() {
  local rules_path=$1
  local line path
  [[ -f $allowlist ]] || return 1
  while IFS= read -r line || [[ -n $line ]]; do
    line=${line%$'\r'}
    [[ -z $line || $line == \#* ]] && continue
    path=${line%%[[:space:]]#*}
    path=${path%"${path##*[![:space:]]}"}
    if [[ $path == "$rules_path" ]]; then
      return 0
    fi
  done < "$allowlist"
  return 1
}

is_mapped() {
  local rules_path=$1
  local pair
  for pair in "${pairs[@]}"; do
    if [[ ${pair%%|*} == "$rules_path" ]]; then
      return 0
    fi
  done
  return 1
}

failed=0
checked=0
skipped=0

for pair in "${pairs[@]}"; do
  rules_path=${pair%%|*}
  template_path=${pair#*|}
  rules_file=${root}/${rules_path}
  template_file=${root}/${template_path}

  if [[ ! -f $rules_file || ! -f $template_file ]]; then
    echo "FAIL: missing mapped file ${rules_path} or ${template_path}"
    failed=1
    continue
  fi

  rules_version=$(front_matter_version "$rules_file")
  template_version=$(front_matter_version "$template_file")

  if [[ -z $rules_version || -z $template_version ]]; then
    echo "FAIL: missing version front matter in ${rules_path} (${rules_version:-none}) or ${template_path} (${template_version:-none})"
    failed=1
    continue
  fi

  checked=$((checked + 1))

  if [[ $rules_version == "$template_version" ]]; then
    echo "OK: ${rules_path} ${rules_version} == ${template_path} ${template_version}"
    continue
  fi

  if is_allowlisted "$rules_path"; then
    echo "ALLOW: ${rules_path} ${rules_version} != ${template_path} ${template_version}"
    skipped=$((skipped + 1))
    continue
  fi

  echo "FAIL: ${rules_path} ${rules_version} != ${template_path} ${template_version}"
  failed=1
done

if [[ -d ${root}/rules ]]; then
  while IFS= read -r -d '' rules_file; do
    rules_path=${rules_file#"${root}/"}
    [[ ${rules_path##*/} == README.md ]] && continue
    is_mapped "$rules_path" && continue
    if is_allowlisted "$rules_path"; then
      echo "ALLOW: ${rules_path} is unmapped"
      skipped=$((skipped + 1))
      continue
    fi
    echo "FAIL: ${rules_path} is not in the pair map or the allowlist"
    failed=1
  done < <(find "${root}/rules" -type f -name '*.md' -print0)
fi

if [[ $failed -ne 0 ]]; then
  echo "rule drift check failed"
  exit 1
fi

echo "rule drift check passed (${checked} pairs, ${skipped} allowlisted)"
