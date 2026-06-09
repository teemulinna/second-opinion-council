#!/usr/bin/env bash
# review-diff.sh — wrap codex's NATIVE code review for git diffs.
# Use for so-review / so-security on actual changes (not free-text artifacts).
# Usage: review-diff.sh [--base <branch> | --commit <sha> | --uncommitted] [--model gpt-5.4]
set -euo pipefail
MODEL="gpt-5.4" ; SEL=( --uncommitted )
while [[ $# -gt 0 ]]; do
  case "$1" in
    --base)       SEL=( --base "${2:?}" ); shift 2;;
    --commit)     SEL=( --commit "${2:?}" ); shift 2;;
    --uncommitted) SEL=( --uncommitted ); shift;;
    --model)      MODEL="${2:?}"; shift 2;;
    -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0;;
    *) echo "review-diff: unknown arg: $1" >&2; exit 2;;
  esac
done
case "$MODEL" in gpt-5.5|gpt-5.4|gpt-5.4-mini|gpt-5.3-codex-spark) ;; \
  *) echo "review-diff: model '$MODEL' not codex-callable" >&2; exit 2;; esac
# Runs in the real repo (diffs need git history); still ignore the broken user config.
exec codex review "${SEL[@]}" -c "model=$MODEL" -c approval_policy=never \
  "Give an INDEPENDENT cross-model second opinion. Lead with the most serious correctness, security, and maintainability issues. Be concrete (file:line). Flag anything that looks like a blind spot a same-family reviewer would share."
