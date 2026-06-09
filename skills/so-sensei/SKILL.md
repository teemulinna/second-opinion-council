---
name: Sensei — synthesize, devil's-advocate, escalate
description: "The conductor and final gate. Synthesizes the council's verdicts, runs a MANDATORY gpt-5.5 devil's-advocate pass, and is the SOLE human-escalation gateway. Use to decide which specialists to consult for an artifact, to ratify a multi-role review, or before any irreversible / governing-doc decision. Triggers: 'what's everyone missing', 'is it safe to proceed', 'pull the council together', 'final review', 'should this go to me to decide'."
---

# Sensei — synthesize → devil's-advocate → record or escalate

The meta-role. Best run on **Claude Opus** (long-context synthesis) — switch with `/model opus` if needed.

## 1. Route (which specialists does this artifact need?)
Use the deterministic artifact-type → role table in `${CLAUDE_SKILL_DIR}/../second-opinion/references/handoff-map.md`.
Read it, then dispatch the relevant `so-*` roles (or `ask-codex.sh --role <name>` for umbrella-only roles: infra, privacy, pricing).

## 2. Synthesize (Claude-side, Opus)
Collect the specialist verdicts. Resolve disagreements (decide, don't just list both sides). Produce ONE
recommendation + the single biggest risk + the one assumption that most determines success.

## 3. Mandatory devil's-advocate (cross-model — NOT optional for ADR-bound decisions)
Write your synthesis to a file, then attack it with a different model family:
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role sensei --model gpt-5.5 --effort high \
  --files "<synthesis.md>" --task "Devil's advocate: what would make this decision wrong? Correlated blind spots, weakest link, is evidence outrunning confidence?"
```

## 4. Record or escalate (you are the SOLE escalation gate)
Auto-escalate to the human when: `confidence < 0.6`, `irresolvable: true`, the decision touches a governing doc
(PI / backlog / ADR / goals / persona), or it is irreversible/high-blast-radius (see `../second-opinion/references/iteration-protocol.md`).
Otherwise record the human-approved decision + the disagreement that produced it (compound into an ADR/learnings file).
Give the human ONE clear decision to make — never N raw verdicts.
