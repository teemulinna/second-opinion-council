---
name: Patterns & Code Structure 2nd Opinion
description: "Cross-model second opinion on design patterns, anti-patterns, code smells, SOLID, DDD, and abstraction altitude in code, a module design, or an API — via codex (GPT) as a patterns-focused principal engineer. Distinguishes clever from right. Triggers: 'review the design patterns', 'is this over/under-engineered', 'anti-patterns/code smells', 'SOLID/DDD review', 'is this structured well'."
---

# Patterns & Code Structure 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **code / a module or component design / an API surface** from the **patterns** persona, run on **codex (GPT-5.5, high reasoning)** — a different model family than whatever produced the code. Structure mistakes compound, so this is a *decisive* role on the heavy tier.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role patterns --model gpt-5.5 --effort high \
  --files "<code / design files>" --task "Second opinion: pattern fit, anti-patterns/smells, SOLID, coupling/cohesion, abstraction altitude."
# the artifact may also be piped on stdin
```
Optionally load the lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/patterns.md`

## After
Output is **TAINTED** — review before integrating. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-review** (line-level correctness), **so-architect** (if it's really a design problem). The chain terminates at **so-sensei → human**.
