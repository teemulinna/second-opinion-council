# Model routing — when to use which brain

Two axes decide the model: **(A) cross-model diversity** and **(B) capability tier vs stakes.**

## Axis A — diversity (the reason a second opinion has value)
The reviewer must be a **different model family** than the author. Claude drafted the artifact ⇒ the second
opinion comes from **codex / GPT**. (And vice-versa: if GPT drafted, Claude reviews.) Reviewing Claude's work
with Claude gives correlated blind spots — the opposite of the point.

**Exception — `so-innovation`:** ideation is *generative*, not critique. Claude generates divergent options
(opus, or `fable-5` if you've enabled it), THEN codex critiques them (market/customer/behaviour → feasibility).

## Axis B — tier vs stakes (with EXPLICIT effort)
Reasoning effort is a flag (`--effort low|medium|high` → `-c model_reasoning_effort`), **not** baked into a role.

| Model | Callable from | Use for |
|---|---|---|
| `gpt-5.3-codex-spark`, `gpt-5.4-mini` | codex | trivial pre-filter, tiny diffs, lint-level checks |
| `haiku-4.5` | Claude-side | mechanical triage, summarize-before-dispatch |
| `sonnet-4.6` | Claude-side | the Claude workhorse (drafting, routine analysis) |
| **`gpt-5.4`** | codex | **DEFAULT cross-model second opinion** for most roles |
| `opus-4.8` (1M) | Claude-side | deep/long-context Claude work: `so-sensei` synthesis, whole-repo reads, `so-innovation` divergence |
| **`gpt-5.5` + `--effort high`** | codex | **DEFAULT for the decisive roles** — product, architect (incl. EA), patterns, review, quality, security — plus red-team, strategy pivots, big-trade-off PM, sensei devil's-advocate |
| `fable-5` | Claude-side ONLY | divergent generation behind `--fable`; **NOT codex-callable** (400 on ChatGPT account); see "Where fable-5 fits" below |

### Decisive vs practical (default tiers)
- **Decisive → `gpt-5.5 --effort high` by default:** `product`, `architect` (incl. EA), `patterns`, `review`, `quality`, `security`. A wrong pass here is the most expensive, so pay for the deepest reasoning.
- **Practical → `gpt-5.4` (medium):** `customer`, `behaviour`, `ux`, `analytics`, `requirements`, `pm`, `data`, `infra`, `compliance` — escalate to `gpt-5.5 --effort high` per-call when the *specific* decision is irreversible (e.g. high-risk EU AI Act classification, production-critical infra).
- Override either direction with `--model` / `--effort` on any call. For tiny/low-risk diffs even a decisive role can drop to `gpt-5.4-mini` / `gpt-5.3-codex-spark`.

### Where fable-5 fits (Claude-side only — it is NOT codex-callable)
Fable-5 is for *divergent generation*, not critique, so it NEVER replaces the GPT reviewer. Two placements:
- **INSTEAD of GPT — the generation step:** `so-innovation` step 1 (generate radically different strategic options). This is fable-5's home; GPT then critiques what it produced.
- **ALONGSIDE GPT — optional reframe companion** on the generative roles `so-product`, `so-customer`, `so-ux`: have fable-5 produce 2–3 *reframings* (alternative value-prop / segment / layout / copy), then send the original AND the alternatives to codex. One pass gives you "is this right?" (GPT) + "what else could it be?" (fable-5).
- **NOT fable-5:** the convergent/critique roles — `architect` (critique), `patterns`, `review`, `quality`, `security`, `compliance`, `data`, `requirements`, `pm`, `analytics` — and `so-sensei` synthesis (stays Opus 4.8). These want rigor, not divergence.
- **Status:** opt-in (`--fable` convention), low-confidence until you A/B it vs `gpt-5.4`/`opus` on real artifacts (see `evaluation.md`). Because fable-5 can't run in codex, the companion is a Claude-side step in the skill body, not an `ask-codex.sh` flag.

## The 3-condition rule (else `skip` — don't spend the opinion)
Spend a *heavy* (gpt-5.5/high) cross-model opinion only when ALL hold:
1. reviewer ≠ author family, AND
2. the decision is irreversible or high blast-radius, AND
3. the domain is specific enough that the two models' training distributions actually diverge.
Otherwise: use `gpt-5.4` once, or `skip`. The real unit of value is **independent framing + constrained
evidence**, not family diversity for its own sake. Cross-model pays off MORE on product/human artifacts
(hidden assumptions, founder bias) than on code (which has objective anchors), *if* the artifact carries
enough customer/market/business context.

## Cost/latency note
`gpt-5.5 --effort high` ≈ 15–45s on a real artifact (async-fine, not turn-by-turn chat). `gpt-5.4-mini`/`spark`
are seconds. Prefer the cheap tier for pre-filtering and small diffs; reserve `high` for the genuinely hard.
