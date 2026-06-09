---
name: Innovation 2nd Opinion
description: "Generate genuinely DIFFERENT strategic options (not feature variants), then stress-test them cross-model. Claude diverges first; codex (GPT) critiques market/customer/behaviour viability, feasibility last. Triggers: 'what's the non-obvious approach', 'give me radical alternatives', 'are we being too incremental', 'innovation/ideation second opinion', 'what 10x option are we missing'."
---

# Innovation 2nd Opinion — diverge (Claude) → critique (codex/GPT)

This is the ONE inverted role: ideation is *generative*, so Claude generates and codex critiques.

## Step 1 — Diverge (Claude-side; use Opus, or fable-5 if you've enabled it)
Generate **3–5 genuinely orthogonal strategic options** — not feature variants. Each MUST carry:
`{ target_segment, mechanism (how it creates value), key_tradeoff, kill_criteria (what would make us abandon it) }`.
If two options differ only cosmetically, collapse them and find a real alternative.

## Step 2 — Critique cross-model (codex/GPT)
Write the option set to a file, then:
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role innovation --model gpt-5.4 --effort medium \
  --files "<options.md>" --task "Critique these strategic options: which are genuinely different bets, which survive market/customer/behaviour scrutiny, feasibility last. Reject any missing segment/mechanism/tradeoff/kill-criteria."
```

## After
Output is **TAINTED** — review before integrating. This is a weak/low-confidence role by design (anti-theater): keep it only while the `{segment, mechanism, tradeoff, kill-criteria}` contract keeps it sharp (see `../second-opinion/references/evaluation.md`). fable-5 vs gpt-5.4/opus for Step 1 is unvalidated — A/B it before trusting it.

## Handoff
Next: **so-product** (turn the winning bet into a PRD), **so-customer** (validate the need). The chain terminates at **so-sensei → human**.
