# Handoff map — who to call next (the SDLC chain)

`so-sensei` carries this as its deterministic **artifact-type → role-set** routing table. Every chain
terminates at `so-sensei → human`. Upstream loops are allowed (findings can reshape earlier decisions).

## Artifact-type → first role
| You have… | Start with |
|---|---|
| an idea / "should we build X" | `so-product` |
| a customer/problem claim | `so-customer` |
| a flow / funnel / onboarding / retention artifact | `so-behaviour` |
| a UI / wireframe / screen / copy | `so-ux` |
| a wide-open "what else could we do" | `so-innovation` (Claude generates → codex critiques) |
| a metric/instrumentation question | `so-analytics` |
| a spec / user stories | `so-requirements` |
| a plan / roadmap / backlog | `so-pm` |
| an ADR / design doc / whole-system architecture | `so-architect` |
| code structure / design patterns | `so-patterns` |
| a data model / schema / data flow | `so-data` |
| a diff / PR | `so-review` (or `review-diff.sh`) |
| a test plan / coverage | `so-quality` |
| anything security-sensitive | `so-security` (+`--redteam`) |
| a pipeline / IaC / deploy / day-2 ops | `so-infra` |
| personal data / GDPR / EU AI Act / governance | `so-compliance` |
| a synthesized decision to ratify | `so-sensei` |

## Forward chain (typical product → ship)
product ↔ customer ↔ behaviour  (discovery triad — loop until the need is real)
   → innovation (optional divergence)
   → analytics (how will we know?)
   → requirements → pm (sequence)
   → architect (+ patterns, + data) → { review, quality, security(+redteam), infra, compliance }
   → sensei (synthesize → devil's-advocate → record or escalate)

## Upstream loops (allowed — findings reshape earlier decisions)
- `requirements → product`  (a spec gap reveals the goal was unclear)
- `behaviour / analytics → product`  (the evidence says the bet is wrong)
- `security / infra → architect`  (an op constraint forces a redesign)
- `architect → pm`  (a design reality forces re-sequencing)

## Termination
All roads end at `so-sensei`, which either records a human-approved decision (→ compound into ADR/learnings)
or escalates to the human with the single specific decision they must make.
