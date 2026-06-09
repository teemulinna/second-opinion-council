---
name: Product 2nd Opinion
description: "Cross-model second opinion on whether something is the RIGHT thing to build — a PRD, product brief, strategy, or feature idea — dispatched to codex (GPT) as a skeptical Head of Product. Triggers: 'second opinion on this PRD', 'is this worth building', 'are we building the right thing', 'product/strategy review'."
---

# Product 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a PRD, product brief, strategy note, or feature proposal** from the **product** persona, run on **codex (GPT-5.5, high reasoning)** — a different model family than the Claude draft. Product is a *decisive* call, so it defaults to the heavy tier.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role product --model gpt-5.5 --effort high \
  --files "<prd-or-strategy files>" --task "Second opinion on this product artifact."
# the artifact may also be piped on stdin
```
Optionally load the same lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/product.md`

**Optional Fable-5 companion (Claude-side):** before the GPT critique, ask **Fable-5** for 2–3 *reframings* (alternative segment / value prop / business model), then send the original AND the alternatives to codex — you get "is this right?" (GPT) + "what else could it be?" (Fable-5). Opt-in; A/B it first (see model-routing.md).

## After
Output is **TAINTED** — review before integrating; never auto-write to PI / backlog / ADR / goals / persona. Already on the heavy tier (gpt-5.5/high) because product is decisive; drop to `--model gpt-5.4` only for quick, low-stakes checks. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-customer** (is the need real?), **so-behaviour** (will they adopt?), **so-analytics** (how will we measure it?), then **so-requirements** → **so-pm** if greenlit. The chain terminates at **so-sensei → human**.
