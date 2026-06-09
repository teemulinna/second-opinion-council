---
name: Project & Delivery 2nd Opinion
description: "Cross-model second opinion on deliverability — prioritization, sequencing, dependencies, risk, and estimates in a plan, roadmap, backlog, or RAID log — via codex (GPT) as a delivery/project manager. Triggers: 'review this plan/roadmap', 'is this prioritized right', 'delivery/risk review', 'RICE/WSJF sanity check'."
---

# Project & Delivery 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a plan / roadmap / backlog / RAID log** from the **pm** persona, run on **codex (GPT, gpt-5.4)** — a different model family than the Claude draft.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role pm --model gpt-5.4 --effort medium \
  --files "<plan/roadmap files>" --task "Second opinion: prioritization, sequencing, dependencies, risk, estimate sanity."
# the artifact may also be piped on stdin
```
Optionally load the same lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/pm.md`

## After
Output is **TAINTED** — review before integrating; never auto-write to PI / backlog / ADR / goals / persona. Escalate big irreversible trade-offs to `gpt-5.5 --effort high`. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-architect** (feasibility of the sequence); escalate big irreversible trade-offs to **so-sensei**. The chain terminates at **so-sensei → human**.
