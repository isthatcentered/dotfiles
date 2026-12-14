---
name: adversarial-review-3
description: Use when invoked by the user
disable-model-invocation: true
---

# Adversarial Review

Single-pass reviews either stop at the first obvious bug or drown the author in noise. This workflow separates **discovery** (3 independent parallel reviewers casting a wide net) from **reality filtering** (1 skeptic checking every finding against the real application) so you only spend attention on real, well-explained risks.

## Workflow

1. **Determine the review base** (`{{REVIEW_BASE}}` — merge-base with the target/default branch) so every reviewer inspects the same change.
2. **Stage 1 — Parallel Discovery (3 × Neon High)**
   Read [REVIEW-PROMPT.md](./REVIEW-PROMPT.md) and dispatch 3 identical, independent Neon High subagents with `{{REVIEW_BASE}}` filled in.
   If all 3 return zero findings, report clean and stop.
3. **Stage 2 — Skeptic Filter & Rating (1 × Neon High)**
   Read [SKEPTIC-PROMPT.md](./SKEPTIC-PROMPT.md) and dispatch 1 Neon High subagent (with command/network access to run live proofs) with `{{REVIEW_BASE}}` and all 3 labeled Stage 1 reports (`{{STAGE_1_FINDINGS}}`).
   If zero findings survive, report clean in text (include the filtered-out reasons) and stop.

## Presenting the Findings

Present each finding ordered by likelihood then severity. For each finding, /explain
