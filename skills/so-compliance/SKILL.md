---
name: Compliance & Governance 2nd Opinion
description: "Cross-model second opinion on whether something is lawful, governable, and auditable under GDPR, the EU AI Act, and internal policy — PII handling, data-protection, AI-risk classification, DPIA, consent, retention, data-subject rights, auditability — via codex (GPT) as a DPO/AI-governance counsel. Triggers: 'is this GDPR-compliant', 'EU AI Act risk', 'privacy/DPIA review', 'PII handling', 'compliance/governance review', 'is this lawful'."
---

# Compliance & Governance 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a data-flow / processing description / AI-system description / DPIA / privacy notice / governance policy** from the **compliance** persona (GDPR + EU AI Act + PII + governance), run on **codex (GPT, gpt-5.4)**. Not a substitute for qualified legal counsel — it flags where one is needed.

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role compliance --model gpt-5.4 --effort medium \
  --files "<data-flow / processing / AI-system files>" --task "Second opinion: GDPR lawful basis & rights, EU AI Act risk classification, PII flows, retention/consent, auditability."
# the artifact may also be piped on stdin
```
Use `gpt-5.5 --effort high` for high-risk AI-Act classification or anything that could be unlawful as designed.
Optionally load the lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/compliance.md`

## After
Output is **TAINTED** — review before integrating; legal exposure always warrants human (and often counsel) review. Bound the loop via `../second-opinion/references/iteration-protocol.md`.

## Handoff
Next: **so-security** (technical controls), **so-data** (data flows & lineage), **so-product** (if a feature is unlawful as conceived). Anything legal/irreversible routes to **so-sensei → human**.
