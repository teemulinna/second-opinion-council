---
name: Data Architecture & Flows 2nd Opinion
description: "Cross-model second opinion on data modeling, data flows & lineage, pipelines/ETL, schema evolution, and data quality in a data model, ER/flow diagram, or pipeline design — via codex (GPT) as a principal data engineer. Complements so-analytics (which asks what to measure). Triggers: 'review this data model/schema', 'data flow/lineage review', 'pipeline/ETL review', 'is this schema right', 'data quality/migration risk'."
---

# Data Architecture & Flows 2nd Opinion — cross-model review via codex (GPT)

Independent second opinion on **a data model / schema / data-flow diagram / pipeline / lineage map** from the **data** persona, run on **codex (GPT, gpt-5.4)**. Asks whether the data *foundation* is correct (vs `so-analytics`, which asks what to measure).

## Run it
```bash
~/.claude/skills/second-opinion/scripts/ask-codex.sh \
  --role data --model gpt-5.4 --effort medium \
  --files "<schema / pipeline / flow files>" --task "Second opinion: data model, flows & lineage, pipeline integrity, schema evolution, data quality, scale."
# the artifact may also be piped on stdin
```
Optionally load the lens Claude-side first: `Read ${CLAUDE_SKILL_DIR}/../second-opinion/references/roles/data.md`

## After
Output is **TAINTED** — review before integrating. Bound the loop via `../second-opinion/references/iteration-protocol.md`; pick models via `../second-opinion/references/model-routing.md`.

## Handoff
Next: **so-analytics** (instrument it), **so-compliance** (PII flows), **so-architect** (if it forces a design change). The chain terminates at **so-sensei → human**.
