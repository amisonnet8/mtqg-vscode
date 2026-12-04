#!/usr/bin/env bash
# Build after a TypeScript or package file is changed by the file editing tool of
# the AI (Claude Code: Edit / Write / MultiEdit; Codex: apply_patch), and report
# failures back to it. Shared by both; changed-paths.sh reads either input.
set -euo pipefail

root=""
changed=false
while IFS= read -r line; do
  if [ -z "$root" ]; then
    root=$line
    continue
  fi
  case "$line" in
    *.ts | *package.json | *tsconfig.json) changed=true ;;
  esac
done < <(bash "$(dirname "$0")/changed-paths.sh")

if [ "$changed" = false ]; then
  exit 0
fi

cd "$root"
if ! output=$(qsoku build 2>&1); then
  echo "$output" >&2
  exit 2
fi
