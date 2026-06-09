---
name: UX & Intuitiveness 2nd Opinion
description: "Cross-model second opinion on whether something is intuitive, learnable, accessible, and clearly worded — a UI flow, wireframe, screen, or microcopy — via codex (GPT) as a UX/interaction designer. Triggers: 'is this intuitive', 'UX/usability review', 'accessibility check', 'review this copy/wireframe'."
---

# UX & Intuitiveness 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a UI flow / wireframe description / screen / microcopy** from the **ux** persona, run on **codex (GPT, gpt-5.4)** — a different model family than the Claude draft.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role ux --model gpt-5.4 --effort medium \
  --files "<ui/wireframe/copy files>" --task "Second opinion: is this intuitive, learnable, accessible, and clearly worded?"
# the artifact may also be piped on stdin
```
Optionally load the same lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/ux.md`

**Optional Fable-5 companion (Claude-side):** Fable-5 is genuinely strong at creative UX/copy variation — ask it for 2–3 *radically different* layouts/flows/microcopy, then send them with the original to codex for the usability/accessibility critique. "Is this intuitive?" (GPT) + "what other shapes could this take?" (Fable-5). Opt-in; A/B it first (see model-routing.md).

## After
Output is **TAINTED** — review before integrating; never auto-write to PI / backlog / ADR / goals / persona. Escalate to `gpt-5.5 --effort high` for irreversible/high-stakes calls. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-requirements** (turn it into a spec), **so-behaviour** (predict adoption). The chain terminates at **so-sensei → human**.
