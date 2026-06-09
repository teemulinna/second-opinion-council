---
name: Requirements & Acceptance 2nd Opinion
description: "Cross-model second opinion on a spec — finds ambiguity, missing edge cases, hidden NFRs, and untestable acceptance criteria in user stories or a functional spec — via codex (GPT) as a requirements analyst. Triggers: 'review these requirements/stories', 'are the acceptance criteria good', 'what edge cases am I missing', 'spec review'."
---

# Requirements & Acceptance 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **user stories / acceptance criteria / a functional spec** from the **requirements** persona, run on **codex (GPT, gpt-5.4)** — a different model family than the Claude draft.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role requirements --model gpt-5.4 --effort medium \
  --files "<spec/story files>" --task "Second opinion: ambiguity, missing edge cases, hidden NFRs, testability."
# the artifact may also be piped on stdin
```
Optionally load the same lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/requirements.md`

## After
Output is **TAINTED** — review before integrating; never auto-write to PI / backlog / ADR / goals / persona. Escalate to `gpt-5.5 --effort high` for irreversible/high-stakes calls. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-architect** (is it buildable?), **so-quality** (is it testable?). The chain terminates at **so-sensei → human**.
