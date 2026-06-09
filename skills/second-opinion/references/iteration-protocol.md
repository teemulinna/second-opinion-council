# Iteration protocol — how far to push a second opinion (kills the ping-pong)

The user's original pain was endless copy-paste between Claude and ChatGPT. This protocol bounds it.

## 0. Pre-filter — is a second opinion even worth it?
`skip` is a FIRST-CLASS verdict. Decline when the artifact is trivial, fully reversible, and low-stakes,
or when the 3-condition rule (see model-routing.md) isn't met. Saying "not worth a second opinion" is a win,
not a failure. Use a cheap model (`gpt-5.4-mini`/`spark`) or Claude-side judgment for the pre-filter.

## 1. One-shot (default for most work)
Well-scoped, reversible, low/medium stakes → ONE codex pass → Claude integrates the verdict → done.
Most code reviews, single-story requirements, small UX copy live here.

## 2. Debate — HARD CAP 3 rounds
Only for high-stakes, ambiguous, or where the two models genuinely disagree.
- **R1**: codex critiques Claude's draft (`--round 1`).
- **R2**: Claude rebuts/revises, recording for each point what it ACCEPTS vs REJECTS and WHY (`--round 2`).
- **R3**: codex returns a RESIDUAL-RISK list (NOT "do you now agree?" — that manufactures false convergence).
- Stop at round 3 no matter what. The schema carries `{round, session_id}` so the cap survives across sessions.
- If the disagreement is values-based (priorities, taste, risk-appetite), set `irresolvable: true` and skip
  straight to human — debating values between two models is wasted motion.

## 3. Auto-escalate to human (don't rely on the model noticing)
Escalate immediately when ANY trigger fires:
- `confidence < 0.6`, OR
- the decision touches a governing doc (PI / backlog / ADR / goals / persona), OR
- `irresolvable: true`, OR
- blast-radius is large / the decision is irreversible (security, money, legal/privacy, product identity).
`so-sensei` is the SOLE escalation gateway — route all escalations through it so the human gets one clear,
synthesized decision to make, not N raw verdicts.

## 4. Compound (a second opinion only pays off if recorded)
When a decision is reached, record BOTH the decision AND the disagreement that produced it into an
ADR / learnings file (human-approved). Next time, that becomes context. This is the compounding loop.

## The rule of thumb
Cheap pre-filter → one good pass → at most 3 rounds → human decides the hard/irreversible calls → write it down.
