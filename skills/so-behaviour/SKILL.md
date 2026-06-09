---
name: Behaviour Analyst 2nd Opinion
description: "Cross-model second opinion on how users will ACTUALLY behave and where they drop off — reviews a real funnel, onboarding flow, journey, or retention curve via codex (GPT) as a behavioural scientist. Refuses to speculate without a concrete flow artifact. Triggers: 'why will users drop off', 'review this funnel/onboarding', 'adoption/retention review'."
---

# Behaviour Analyst 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a funnel / onboarding flow / engagement loop / user journey / retention curve** from the **behaviour** persona, run on **codex (GPT, gpt-5.4)**. NOTE: this role requires a *real* flow/funnel/journey artifact — without one it will refuse to speculate and demand it (that guard is what keeps it from collapsing into generic UX advice).

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role behaviour --model gpt-5.4 --effort medium \
  --files "<funnel/journey/onboarding files>" --task "Second opinion: where and why will users drop off or disengage?"
# the artifact may also be piped on stdin
```
Optionally load the same lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/behaviour.md`

## After
Output is **TAINTED** — review before integrating; never auto-write to PI / backlog / ADR / goals / persona. Escalate to `gpt-5.5 --effort high` for irreversible/high-stakes calls. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-ux** (fix the friction), **so-analytics** (instrument the drop-off). The chain terminates at **so-sensei → human**.
