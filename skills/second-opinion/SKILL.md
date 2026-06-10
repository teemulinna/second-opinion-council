---
name: Second-Opinion Council
description: Get an independent CROSS-MODEL critical review of any SDLC artifact by dispatching it to codex (GPT-5.x) wearing an expert persona — product, customer, behaviour, UX, analytics, requirements, PM, architecture, patterns, data, code review, quality, security/red-team, infra, compliance, or a final sensei devil's-advocate. Use when you want a "second opinion", "sanity check", "what am I missing", "red team this", or critical review of a draft (PRD, ADR, spec, diff, threat model, plan) — especially before an irreversible or governing-doc decision. Replaces copy-pasting between Claude and ChatGPT. Routes to the right specialist, picks the model tier, runs a bounded debate, and escalates to the human when it matters.
---

# Second-Opinion Council

A council of expert personas that gives you an **independent, cross-model** second opinion. Claude (here)
drafts; **codex (GPT-5.x)** critiques wearing a chosen expert hat. The value is *model diversity* — a
different model family has decorrelated blind spots — plus **independent framing + constrained evidence**.

This exists to replace the manual Claude↔ChatGPT copy-paste loop with a programmatic, bounded, recorded one.

## When to use
- "Give me a second opinion / sanity check on this <PRD | ADR | spec | diff | plan | threat model>."
- "What am I missing here?" · "Red-team this." · "Is this the right thing to build?"
- Before any irreversible decision, or anything touching a governing doc (PI / backlog / ADR / goals / persona).

## The engine (no copy-paste)
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role <role> --model <gpt-5.4|gpt-5.5|gpt-5.4-mini|gpt-5.3-codex-spark> \
  --effort <low|medium|high> --files "path1 path2" --task "what to review" [--round N] [--session id]
# artifact may also be piped on stdin. For real git diffs use scripts/review-diff.sh.
```
It isolates the artifact in a throwaway dir, sanitizes injection, injects the persona from
`references/roles/<role>.md` **plus the cross-cutting thinking lenses** from `references/thinking-lenses.md`
(first principles · state of the art · elegance & simplicity · patterns/antipatterns · strategic challenge:
follow-the-data, second-order effects, inversion/pre-mortem, steelman, evidence-grading), and returns a
structured verdict (schema: `references/schema/verdict.schema.json`).
**Output is TAINTED** — review it before integrating; never auto-write it into a governing doc.

## Role catalog (dispatch any of these — `so-*` skills are shortcuts)
| Phase | Role | Answers | Default |
|---|---|---|---|
| Product | `product`★ `customer` `behaviour` `ux` `innovation` `analytics` | right thing? real need? real behaviour? intuitive? 10x alternative? how measured? | 5.4 · **product 5.5/high** |
| Define | `requirements` `pm` | unambiguous? deliverable? | gpt-5.4 |
| Design | `architect`★ `patterns`★ | right design / right structure / what breaks? | **gpt-5.5 / high** |
| Data | `data` | modeled, flowing & governed right? | gpt-5.4 |
| Build/Q | `review`★ `quality`★ | correct code? verified quality? | **gpt-5.5 / high** |
| Security | `security`★ (+`--redteam`) | how attacked / what's exposed? | **gpt-5.5 / high** |
| Operate | `infra` `compliance` | reliable & supportable? lawful & governable (GDPR/EU AI Act)? | gpt-5.4 |
| Meta | `sensei` | safe to act, or escalate? | opus + gpt-5.5 devil's-advocate |

★ **decisive role** → defaults to `gpt-5.5 --effort high`; everything else `gpt-5.4`, escalated per-call when a decision is irreversible. Fable-5 (Claude-side) is an optional divergent companion on `product`/`customer`/`ux` and the generator for `innovation` — see `references/model-routing.md`.

All 17 personas now have a standalone `so-*` skill. You can still dispatch any persona directly via this
umbrella with `ask-codex.sh --role <name>` — handy for a one-off or a role you'd rather keep out of the skill list.

## Picking the model — see `references/model-routing.md`
Two axes: **(A) diversity** — the reviewer must be a *different family* than the author (Claude drafted ⇒
codex reviews); **(B) tier→stakes** — `gpt-5.4` is the default reviewer, `gpt-5.5 --effort high` for
hardest/irreversible (architecture, security, red-team, strategy pivots). `fable-5`/`opus` are **Claude-side
only** (not codex-callable) — used for `so-innovation` divergent generation, not for codex critique.
**3-condition rule** to spend a heavy second opinion (else `skip`): reviewer≠author family AND
irreversible/high-blast-radius AND domain specific enough that the models actually diverge.

## How far to push it — see `references/iteration-protocol.md`
Pre-filter (`skip` is a valid verdict) → one-shot → debate (**≤3 rounds, hard cap**) → escalate to human.
Auto-escalate on `confidence < 0.6`, a governing-doc touch, or `irresolvable: true`. `so-sensei` is the
**sole** human-escalation gateway. Record the decision + the disagreement that produced it (compounding).

## Don't let it become theater — see `references/evaluation.md`
The bar is **"decision quality improved enough to justify the cost,"** not "a review happened." Every
verdict must prefer **evidence over confidence** and surface *what evidence would change the decision*.

## Composition
Call these roles from inside `ce-plan`/`ce-work` review phases, or standalone. Feed the user's governing md
files as context so codex critiques against THIS project's goals, not generic best practice.
