# Evaluation — keeping the council honest (anti-theater)

GPT-5.5's sharpest warning: *"an impressive multi-role council that produces higher-confidence opinions
without better evidence."* A second opinion that never changes a decision, or only adds noise, is pure cost.
This doc is the owner's check that the tool earns its place.

## The bar
NOT "a review happened." The bar is **decision quality improved enough to justify the cost and friction.**

## What every verdict must do (enforced by the personas + schema)
- Prefer **evidence over confidence**: surface *what evidence would change this decision* (in `open_questions`).
- Populate `what_the_author_likely_missed` — the cross-model delta. If it's empty or generic, the opinion added nothing.
- Be falsifiable and specific to THIS artifact. Platitudes = theater.

## Track these per role (a tiny log is enough — even a notes file)
1. **Change rate**: how often did the second opinion actually change the decision/draft? (≈0% over many uses → cut or downgrade that role.)
2. **Hindsight hit rate**: of the changes it caused, how many were right? (Spot-check later.)
3. **Noise rate**: share of findings dismissed as wrong/irrelevant. (High → tighten the persona or model.)
4. **Cost/latency**: is `gpt-5.5 --effort high` buying enough over `gpt-5.4` to justify it?

## Kill criteria (pre-commit to cutting, so sunk cost doesn't keep theater alive)
- A role that, after ~10 real uses, has near-zero change rate OR a noise rate that wastes more time than it saves → demote to umbrella-only or delete.
- The heavy tier (`gpt-5.5/high`) that doesn't beat `gpt-5.4` on the hindsight hit rate → stop defaulting to it.

## Calibrate the two low-confidence bets
- **fable-5** (innovation divergence): run 5–10 head-to-heads vs gpt-5.4/opus on real artifacts before trusting it.
- **`so-innovation` / `so-behaviour`**: the weakest roles by design — keep them only while their strict output
  contracts (option `{segment, mechanism, tradeoff, kill-criteria}`; behaviour requires a real funnel) keep them sharp.
