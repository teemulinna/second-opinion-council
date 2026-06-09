---
name: Analytics & Instrumentation 2nd Opinion
description: "Cross-model second opinion on what to MEASURE to know something is working — activation, retention, north-star + counter-metric, experiment design, and what evidence would change the decision — via codex (GPT) as an analytics lead. Turns opinions into evidence. Triggers: 'how will we measure this', 'what metrics', 'experiment/A-B design', 'instrumentation review'."
---

# Analytics & Instrumentation 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a metric plan / instrumentation spec / experiment design / dashboard** from the **analytics** persona, run on **codex (GPT, gpt-5.4)**. This is the role that forces *evidence over confidence*.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role analytics --model gpt-5.4 --effort medium \
  --files "<metric/experiment files>" --task "Second opinion: what must we measure, and what evidence would change this decision?"
# the artifact may also be piped on stdin
```
Optionally load the same lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/analytics.md`

## After
Output is **TAINTED** — review before integrating; never auto-write to PI / backlog / ADR / goals / persona. Escalate to `gpt-5.5 --effort high` for irreversible/high-stakes calls. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-product** (does the evidence support the bet?), **so-pm** (sequence the instrumentation). The chain terminates at **so-sensei → human**.
