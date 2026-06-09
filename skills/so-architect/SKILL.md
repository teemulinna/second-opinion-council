---
name: Architecture 2nd Opinion
description: "Cross-model critique of a design or ADR — trade-offs, NFRs, failure modes, coupling, reversibility — dispatched to codex (GPT-5.5, high reasoning) as a skeptical staff architect. The original 'second-opinion architect'. Triggers: 'review this ADR/design', 'architecture second opinion', 'what breaks at scale', 'is this the right design'."
---

# Architecture 2nd Opinion — cross-model review via codex (GPT-5.5)

Independent second opinion on **an ADR / design doc / system diagram** from the **architect** persona, run on **codex (GPT-5.5, high reasoning)** — the heavy tier, because architecture decisions are often one-way doors.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role architect --model gpt-5.5 --effort high \
  --files "<adr/design files>" --task "Second opinion: trade-offs, NFRs, failure modes, coupling, reversibility, build-vs-buy."
# the artifact may also be piped on stdin
```
Optionally load the same lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/architect.md`

## After
Output is **TAINTED** — review before integrating; never auto-write to PI / backlog / ADR / goals / persona. Architecture decisions usually qualify for the debate loop AND human ratification — see `../second-opinion/references/iteration-protocol.md`. Model rationale: `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-review** (implementation), **so-security** (attack surface), **so-infra** (run it). The chain terminates at **so-sensei → human** (ADRs are human-decided).
