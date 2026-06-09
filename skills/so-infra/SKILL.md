---
name: Infra, Ops & Supportability 2nd Opinion
description: "Cross-model second opinion on whether something runs reliably, affordably, and SUPPORTABLY in production — CI/CD, IaC, deploy/rollback, observability, SLOs, cost, plus operability, maintenance burden, on-call/incident response, and runbooks — via codex (GPT) as an SRE/DevOps lead. Triggers: 'review this pipeline/deploy/IaC', 'will this be reliable in prod', 'ops/SRE review', 'how supportable is this', 'maintenance/on-call burden'."
---

# Infra, Ops & Supportability 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a CI/CD pipeline / IaC / runbook / deployment plan / day-2 ops design** from the **infra** persona (DevOps/SRE + supportability & maintenance), run on **codex (GPT, gpt-5.4)**.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role infra --model gpt-5.4 --effort medium \
  --files "<pipeline/IaC/runbook files>" --task "Second opinion: reliability, deploy/rollback, observability, SLOs, cost, operability, support & maintenance burden."
# the artifact may also be piped on stdin
```
Use `gpt-5.5 --effort high` for production-critical or irreversible operational changes.
Optionally load the lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/infra.md`

## After
Output is **TAINTED** — review before integrating; never auto-write to PI / backlog / ADR / goals / persona. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-security** (runtime/attack surface), **so-architect** (if a redesign is needed), **so-data** (data pipelines). The chain terminates at **so-sensei → human**.
