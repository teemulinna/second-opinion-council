# Second-Opinion Council

**A cross-model review council for Claude Code. Claude drafts; Codex (GPT) critiques — wearing the hat of whichever SDLC expert the work needs.**

You are building with Claude. Claude is good. But a reviewer drawn from the *same model family* as the author shares the author's blind spots — its mistakes are **correlated**. The fix isn't a smarter prompt; it's a **different brain**. This is a set of [Claude Code skills](https://code.claude.com/docs/en/skills) that dispatch any artifact — a PRD, an ADR, a diff, a threat model, a funnel — to **OpenAI's `codex` CLI** wearing a sharply-defined expert persona, and return a **structured, adversarial second opinion**. No copy-paste. Bounded iteration. Human-in-the-loop where it matters.

> It replaces the manual "paste Claude's spec into ChatGPT, paste the critique back" loop with one programmatic, recorded, decorrelated one.

```
You ──▶ Claude (drafts) ──▶ ask-codex.sh ──▶ Codex/GPT (critiques as a chosen expert) ──▶ structured verdict ──▶ you
                  ▲                                                                                  │
                  └───────────────────── integrate / debate (≤3) / escalate ◀───────────────────────┘
```

---

## Why a different model family (the one idea that matters)

Two frontier models trained by different labs have **partially decorrelated error distributions** — different training data mixes, different RLHF, different failure reflexes. When GPT reviews Claude's work, it catches a class of mistakes another Claude would wave through. That decorrelation is the entire source of value, so the system is built around one rule:

> **The reviewer must be a different model family than the author.** Claude drafted it ⇒ Codex/GPT reviews it.

The corollary, learned the hard way (see [the origin story](#how-this-was-built-it-reviewed-itself)): diversity is necessary but not sufficient. The real unit of value is **independent framing + constrained evidence**, which is why every persona is told to *prefer evidence over confidence* and to say *what evidence would change the decision* rather than produce a polished guess.

---

## Quickstart

```bash
# Prereqs: Claude Code + OpenAI `codex` CLI (https://github.com/openai/codex), logged in.
git clone https://github.com/teemulinna/second-opinion-council.git
cd second-opinion-council && ./install.sh        # symlinks skills into ~/.claude/skills/
```

Then, inside Claude Code, just ask in natural language — the right skill auto-triggers:

- *"Give me a second opinion on this PRD."* → `so-product`
- *"Red-team this auth flow."* → `so-security`
- *"What breaks in this ADR at scale?"* → `so-architect`
- *"Why will users drop off in this funnel?"* → `so-behaviour`

…or call the engine directly:

```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role architect --model gpt-5.5 --effort high \
  --files "docs/adr/012-event-bus.md" --task "Second opinion: trade-offs, failure modes, reversibility."
```

It returns a structured verdict:

```json
{ "verdict": "revise", "blockers": [...], "risks": [...], "recommendations": [...],
  "open_questions": ["what evidence would change this decision: ..."],
  "what_the_author_likely_missed": [...], "confidence": 0.72,
  "round": 1, "session_id": "...", "irresolvable": false }
```

---

## Usage example

Put any artifact in front of a role and get a structured critique back. Here is the full loop on a deliberately generic PRD ([`examples/sample-prd.md`](examples/sample-prd.md)):

> **PRD: CSV export for reports** — *"Users keep asking to 'get the data out.' Add an 'Export to CSV' button to every report page. Success = the button works and downloads a file. Ship to all users next sprint."*

In Claude Code you can simply say *"give me a second opinion on this PRD"* (the `so-product` skill auto-triggers), or call the engine directly:

```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role product --files examples/sample-prd.md \
  --task "Second opinion on this PRD."
```

A *different* model (GPT) reads it as a skeptical Head of Product and answers in one pass:

![Product second opinion: GPT rejects the PRD, lists blockers, what the author likely missed, and the evidence that would change the decision](docs/img/example-verdict.svg)

The same verdict is emitted as machine-readable JSON (validated against [`verdict.schema.json`](skills/second-opinion/references/schema/verdict.schema.json)), so Claude can act on it programmatically — integrate the blockers, open a debate round, or escalate:

![Structured verdict JSON conforming to verdict.schema.json](docs/img/example-json.svg)

Notice what makes it more than a rubber stamp: it refuses *"success = the button works"* (an output, not an outcome), it **demands the evidence that would change the decision**, and it surfaces **what the author likely missed** — the cross-model delta. Swap `--role product` for `security`, `architect`, `ux`, `data`, … to get the same treatment from a different expert. The sample is generic on purpose: point it at your own PRD, ADR, diff, threat model, or funnel.

<sub>Screenshots rendered from a real `ask-codex.sh` run (gpt-5.4-mini for the demo); your results will vary by model and artifact.</sub>

---

## The council — 17 sharply-differentiated roles

Each role is pinned to **one artifact + the single question it answers**, so they can't collapse into interchangeable "expert costume." Product and human-facing roles are first-class, not an afterthought — for a non-coder product owner, that's where a second opinion decorrelates most.

| Phase | Skill | The one question it answers |
|---|---|---|
| **Discovery** | `so-product` | Is this the **right thing** to build, and why? |
| | `so-customer` | Would a **real** target user want, understand & choose it? |
| | `so-behaviour` | How will users **actually behave** — where do they drop off? |
| | `so-ux` | Is it **intuitive**, learnable, accessible, clearly worded? |
| | `so-innovation` | What's the **non-obvious 10×** alternative we're not seeing? |
| | `so-analytics` | What must we **measure** to know it's working? |
| **Define** | `so-requirements` | Is it specified **unambiguously & testably**? |
| | `so-pm` | Can it be **delivered** — scope, sequence, risk? |
| **Design** | `so-architect` | Is this the **right design** — and what breaks? (incl. whole-system EA coherence) |
| | `so-patterns` | Are the **right patterns** used, the wrong ones avoided? |
| | `so-data` | Is the data **modeled, flowing & governed** correctly? |
| **Build / QA** | `so-review` | Is this code **correct, readable, maintainable**? |
| | `so-quality` | Is quality **adequately verified** — strategy + tests? |
| **Security** | `so-security` | How would this be **attacked**? (+ `--redteam` mode) |
| **Operate** | `so-infra` | Will it run **reliably, affordably & supportably**? |
| | `so-compliance` | Is it **lawful & governable** — GDPR, EU AI Act, PII, audit? |
| **Meta** | `so-sensei` | Synthesize the council → devil's-advocate → **escalate or record**. |

Each `so-*` skill is a thin entry point; the heavy persona content lives in `second-opinion/references/roles/*.md` and is injected into Codex by the engine. You can also dispatch *any* persona through the umbrella with `ask-codex.sh --role <name>`.

---

## Every reviewer reasons from first principles

On top of its domain persona, every dispatch injects a shared set of **cross-cutting thinking lenses** ([`thinking-lenses.md`](skills/second-opinion/references/thinking-lenses.md)) — so a reviewer behaves like a staff+ generalist, not a checklist:

- **First principles** — strip to irreducible truths; reject "best practice" that has no mechanism behind it.
- **State of the art** — measure against what the best practitioners do *now*, not five-year-old folklore.
- **Elegance & simplicity** — separate *essential* from *accidental* complexity. (A real line from a run: *"`no eviction` is not simplicity; it is deferred failure."*)
- **Patterns / antipatterns** — is the pattern *earning* its complexity, or cargo-culted? "Clever" ≠ "right."
- **Strategic challenge** — follow the data & find the seams, trace 2nd/3rd-order effects, **invert** (pre-mortem), **steelman then attack**, and grade evidence (*"names lie; code and data don't"*).

The lenses exist for one reason: to make the critique **decorrelated** from the author's own model. If a finding is something Claude would already have said, it added nothing.

---

## The routing algorithm — two axes

Picking the reviewer is a function of **two independent axes**:

**Axis A — diversity (who reviews):** reviewer family ≠ author family. Claude→Codex. (The one inversion: `so-innovation` *generates* with Claude/Fable-5, then Codex critiques — because ideation isn't a critique task.)

**Axis B — capability tier vs. stakes (how hard):**

```
trivial / tiny-diff ─▶ gpt-5.4-mini · gpt-5.3-codex-spark        (seconds)
everyday review     ─▶ gpt-5.4                                    (the practical default)
decisive / one-way  ─▶ gpt-5.5 + --effort high                   (15–45s, pay for depth)
Claude-side deep    ─▶ opus-4.8 (1M)   synthesis, long-context, sensei
Claude-side diverge ─▶ fable-5         generation only (see below)
```

**Decisive roles** — `product`, `architect`, `patterns`, `review`, `quality`, `security` — default to `gpt-5.5 --effort high`, because a wrong pass there is the most expensive. Everything else runs `gpt-5.4` and **escalates per-call** when a specific decision turns irreversible (a high-risk EU AI Act classification, a production-critical deploy). Reasoning effort is an explicit `--effort` flag, never silently baked into a role.

### Spend a *heavy* opinion only when all three hold (else `skip`)

`skip` is a first-class verdict. A council that can't decline becomes ceremony.

```
spend gpt-5.5/high  ⇔  reviewer ≠ author family
                    AND decision is irreversible / high-blast-radius
                    AND domain is specific enough that the two models actually diverge
```

### Where Fable-5 fits

Fable-5 is a **divergent generator**, not a critic, and it isn't callable through Codex — so it never replaces the GPT reviewer. It earns its place in exactly two spots:

- **Instead of GPT** — the *generation* step of `so-innovation` (produce radically different strategic options; GPT then critiques them).
- **Alongside GPT** — an optional reframe companion on the generative roles `so-product` / `so-customer` / `so-ux`: Fable-5 yields 2–3 reframings, then the original *and* the alternatives go to Codex. One pass answers both *"is this right?"* (GPT) and *"what else could it be?"* (Fable-5).

It's opt-in and explicitly low-confidence until you A/B it on real artifacts.

---

## The iteration protocol — bounded, never a ping-pong

The original pain was an *endless* copy-paste loop. So escalation is an algorithm with a hard cap:

```mermaid
flowchart TD
    A[Artifact] --> B{Pre-filter: worth a 2nd opinion?}
    B -- no --> S[verdict: skip]
    B -- yes --> C[One-shot: Codex critiques · Claude integrates]
    C --> D{High-stakes / models disagree?}
    D -- no --> DONE[Record decision]
    D -- yes --> E[Debate round n]
    E --> F{Converged · or round = 3 · or confidence < 0.6 · or governing-doc touched · or irresolvable?}
    F -- keep going, n<3 --> E
    F -- stop --> H[so-sensei: synthesize → gpt-5.5 devil's-advocate]
    H --> ESC[Escalate to human — the sole decision gate]
    ESC --> DONE
```

- **Hard cap of 3 debate rounds.** Round 3 elicits a *residual-risk list*, not "do you now agree?", to avoid manufacturing false convergence.
- **Auto-escalate** on `confidence < 0.6`, a governing-doc touch, `irresolvable: true` (values-based disagreement), or an irreversible blast radius. `so-sensei` is the **sole** human-escalation gateway, so you get one synthesized decision, not N raw verdicts.
- **Compound.** A second opinion only pays off if recorded: the resolved decision *and the disagreement that produced it* go into an ADR / learnings file.

---

## The hardened engine — and a security lesson worth your attention

`ask-codex.sh` is the whole system in ~150 lines. While building it, a dogfood test surfaced a finding that changed the design and is worth repeating:

> **`codex exec -s read-only` is _not_ a filesystem jail.** On macOS the read-only Seatbelt profile grants read access to the *entire* filesystem — a read-only Codex run happily read `~/.codex/auth.json`. `-C <dir>` sets the working directory, not a chroot. So "read-only = safe reviewer" is **false**: a prompt-injected artifact could exfiltrate secrets into the verdict.

The engine is hardened accordingly:

1. **Isolate** — each run gets a throwaway `mktemp -d`; only the explicitly allow-listed artifact files are copied in. Never `-C` a real project root or `/tmp`.
2. **Sanitize** — the artifact is scrubbed for injection patterns (`ignore previous…`, `cat …auth`, `read …json`) before it reaches the model.
3. **Constrain** — `--output-schema` forces a typed JSON verdict (`additionalProperties:false`, or Codex returns nothing); output is treated as **tainted** — never auto-written to a governing doc without a human gate.
4. **Survive the config** — the engine passes `--ignore-user-config` (and re-adds `-c model_reasoning_effort`) so a stray `service_tier` in `~/.codex/config.toml` can't break every call.

---

## Evidence over confidence (the anti-theater spine)

The sharpest critique this project received, from a real GPT-5.5 reviewer:

> *"The biggest risk is an impressive multi-role council that produces higher-confidence opinions without better evidence — structured theater."*

So every persona must: lead with disagreements, populate `what_the_author_likely_missed` (the cross-model delta — if it's empty, the opinion added nothing), and surface *what evidence would change the decision* instead of guessing when context is thin. `references/evaluation.md` defines kill criteria: track each role's change-rate and noise-rate, and **cut any role that doesn't earn its cost.**

---

## How this was built (it reviewed itself)

This council was designed by running an **early version of itself** on its own plan:

1. A 5-agent adversarial swarm stress-tested the v1 design (platform mechanics, role taxonomy, model routing, a live security probe, synthesis).
2. A **real GPT-5.5 second opinion** was dispatched on the plan via the very `codex exec` path the tool uses.
3. The cross-model review earned its keep:
   - **Engineering bias** — five engineering critics cut the product/customer/human roles; the human reviewer (a non-coder product owner) caught it. The correlated blind spot a second opinion exists to break.
   - **A missing role** — GPT flagged that there was no way to ask *"what must we measure?"* → `so-analytics` was born.
   - **The security hole** above — found by an actual exploit probe, not a guess.
   - **The "confidence ≠ evidence" risk** — which became the spine of every persona.

The artifact you're reading is the output of the loop it documents.

---

## Layout

```
skills/
  second-opinion/                 # umbrella skill + engine + shared knowledge
    SKILL.md
    scripts/ask-codex.sh          # the hardened engine
    scripts/review-diff.sh        # wraps native `codex review` for git diffs
    references/
      model-routing.md            # the two-axis routing + Fable-5 placement
      iteration-protocol.md       # pre-filter → one-shot → debate(≤3) → escalate
      handoff-map.md              # artifact-type → role table + the SDLC flow
      evaluation.md               # kill criteria (anti-theater)
      schema/verdict.schema.json  # the structured verdict contract
      roles/*.md                  # 17 expert personas (injected into Codex)
  so-*/SKILL.md                   # 17 thin role entry points
install.sh
```

## Status & calibration

- **Opt-in calibration:** A/B `fable-5` vs `gpt-5.4`/`opus` for `so-innovation` before trusting it.
- **Measure it:** log per-role change-rate / noise-rate per `evaluation.md`; demote theater roles to umbrella-only.
- **Not a lawyer:** `so-compliance` flags where qualified counsel is required — it is not a substitute for one.
- Verified against `codex` 0.130.x with `gpt-5.4` / `gpt-5.5`. Model names and CLI flags will drift; adjust the routing doc as they do.

## License

MIT © 2026 Teemu Linna. Built for [Claude Code](https://code.claude.com); critiques via OpenAI [`codex`](https://github.com/openai/codex).
