---
name: Customer Voice 2nd Opinion
description: "Cross-model second opinion on whether a REAL target user wants, understands, and would choose this — a JTBD, persona, problem statement, or research synthesis — via codex (GPT) as a skeptical customer/voice-of-user advocate. Triggers: 'would users actually want this', 'validate the need', 'who is this for', 'customer/JTBD review'."
---

# Customer Voice 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a JTBD / persona / problem-statement or user-research synthesis** from the **customer** persona, run on **codex (GPT, gpt-5.4)** — a different model family than the Claude draft.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role customer --model gpt-5.4 --effort medium \
  --files "<customer/problem files>" --task "Second opinion: is this a real, urgent user need?"
# the artifact may also be piped on stdin
```
Optionally load the same lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/customer.md`

**Optional Fable-5 companion (Claude-side):** before the GPT critique, ask **Fable-5** for 2–3 alternative framings of the need (other jobs-to-be-done / segments), then send the original AND the alternatives to codex. "Is the need real?" (GPT) + "whose need might this really be?" (Fable-5). Opt-in; A/B it first (see model-routing.md).

## After
Output is **TAINTED** — review before integrating; never auto-write to PI / backlog / ADR / goals / persona. Escalate to `gpt-5.5 --effort high` for irreversible/high-stakes calls. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-behaviour** (will they actually adopt?), **so-analytics** (how to measure the need?), or back to **so-product** to validate the bet. The chain terminates at **so-sensei → human**.
