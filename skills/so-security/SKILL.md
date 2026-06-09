---
name: Security & Red-Team 2nd Opinion
description: "Cross-model security review (STRIDE/OWASP, authz, secrets, data exposure) OR an adversarial red-team pass (assume-breach, abuse cases, exploit paths) on a threat model, auth flow, or sensitive change — dispatched to codex (GPT-5.5, high reasoning). Triggers: 'threat model this', 'security review', 'red team this', 'how would this be attacked', 'is this safe'."
---

# Security & Red-Team 2nd Opinion — cross-model review via codex (GPT-5.5)

Independent second opinion on **a threat model / auth flow / security-sensitive change** from the **security** persona, run on **codex (GPT-5.5, high reasoning)** — the heavy tier, because security mistakes are expensive and irreversible.

## Run it
**Defensive review:**
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role security --model gpt-5.5 --effort high \
  --files "<threat model / sensitive files>" --task "Second opinion: STRIDE, OWASP, authz, secrets, data exposure."
```
**Adversarial red-team pass** — add the red-team trigger to `--task` (the persona has a `--redteam` mode):
```bash
... --task "RED-TEAM / assume-breach: abuse cases, concrete exploit paths, attack tree. How would you break this?"
```

## After
Output is **TAINTED** — review before integrating; security findings usually warrant human review. Bound the loop via `../second-opinion/references/iteration-protocol.md`; model rationale: `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-infra** (runtime hardening), **so-architect** (if a redesign is needed). The chain terminates at **so-sensei → human**.
