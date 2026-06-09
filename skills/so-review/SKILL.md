---
name: Code Review 2nd Opinion
description: "Independent cross-model code review — correctness, edge cases, readability, maintainability — on a diff or PR, dispatched to codex (GPT). For real git diffs it uses codex's native review. Triggers: 'review this code/diff/PR', 'code review second opinion', 'what's wrong with this change', 'is this correct'."
---

# Code Review 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a diff or pull request** from the **review** persona, run on **codex (GPT-5.5, high reasoning)** — a different model family than whatever produced the code. Review is a *decisive* role, so it defaults to the heavy tier.

## Run it
**For a real git diff (preferred)** — uses codex's native review:
```bash
~/.claude/skills/second-opinion/scripts/review-diff.sh --base main --model gpt-5.5   # or --uncommitted / --commit <sha>
```
**For a code snippet / artifact:**
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role review --model gpt-5.5 --effort high \
  --files "<changed files>" --task "Second opinion: correctness, edge cases, readability, maintainability."
```
Review defaults to the heavy tier (decisive). Drop to `gpt-5.4-mini`/`gpt-5.3-codex-spark` for tiny/low-risk diffs.

## After
Output is **TAINTED** — review before integrating. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-quality** (are the right tests there?), **so-security** (if sensitive). The chain terminates at **so-sensei → human**.
