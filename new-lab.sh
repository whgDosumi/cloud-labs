#!/usr/bin/env bash
# new-lab.sh - create a new lab folder under labs/
# Usage: bash new-lab.sh <lab-name>
# Run from the repo root in Git Bash.
# Example: bash new-lab.sh "CFN Lab 1 First Stack"
#   -> labs/2026-12-14-cfn-lab-1-first-stack/
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: bash new-lab.sh <lab-name>"
  exit 1
fi

name="$1"
slug="$(echo "$name" | tr '[:upper:]' '[:lower:]' | tr ' _' '--' | tr -cd 'a-z0-9-')"
dir="labs/$(date +%Y-%m-%d)-$slug"

if [ -z "$slug" ]; then
  echo "Lab name needs at least one letter or number."
  exit 1
fi
if [ -e "$dir" ]; then
  echo "Already exists: $dir"
  exit 1
fi

# Folders (.gitkeep so Git tracks them while empty)
mkdir -p "$dir/code" "$dir/screenshots"
touch "$dir/code/.gitkeep" "$dir/screenshots/.gitkeep"

# Raw notes
echo "Notes for $name" > "$dir/notes.txt"

# Polished write-up
cat > "$dir/README.md" <<README
# $name

## Goal
_What am I building or proving, and why?_

## Services Used
- _Service: what it does in this lab_

## Summary
_What I built:_

_What broke and how I fixed it:_

_What I learned:_
README

echo "Created $dir"