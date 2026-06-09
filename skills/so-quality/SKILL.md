---
name: Quality & Test 2nd Opinion
description: "Cross-model second opinion on whether quality is adequately verified — test strategy, pyramid balance, risk-based coverage, flaky smells, missing cases — on a test plan or test code, via codex (GPT) as a QA/test engineer. Triggers: 'review my tests', 'test strategy review', 'what cases am I missing', 'is coverage adequate', 'quality gate review'."
---

# Quality & Test 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a test plan / test code / coverage report** from the **quality** persona (QA + test engineering merged), run on **codex (GPT-5.5, high reasoning)** — quality is a *decisive* role, so it defaults to the heavy tier.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role quality --model gpt-5.5 --effort high \
  --files "<test plan / test files>" --task "Second opinion: pyramid balance, risk-based coverage, missing cases, flaky smells, quality gates."
# the artifact may also be piped on stdin
```
Optionally load the same lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/quality.md`

## After
Output is **TAINTED** — review before integrating. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-review** (the code itself), **so-pm** (test effort in the plan). The chain terminates at **so-sensei → human**.
