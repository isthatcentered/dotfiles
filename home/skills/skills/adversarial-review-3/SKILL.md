---
name: adversarial-review-3
description: Use when invoked by the user
disable-model-invocation: true
---

# Adversarial Review

Single-pass reviews either stop at the first obvious bug or drown the author in noise. This workflow separates **discovery** (3 parallel reviewers, each on a distinct lens) from **reality filtering** (1 skeptic checking every finding against the real application) so you only spend attention on real, well-explained risks.

## Workflow

1. **Determine the review base** (`{{REVIEW_BASE}}` — merge-base with the target/default branch) so every reviewer inspects the same change.
2. **Stage 1 — Parallel Discovery (3 × Neon High)**
   Read [REVIEW-PROMPT.md](./REVIEW-PROMPT.md) and dispatch 3 parallel Neon High subagents with it, filling in `{{REVIEW_BASE}}` and one lens (`{{FOCUS_LENS}}`) per agent:
   - **Correctness & Blast Radius** — *Where can this leave invalid state, break an invariant, or silently break something downstream?*
   - **Timing, Lifecycle & Failure Modes** — *What breaks when things start up, tear down, run concurrently, arrive out of order, happen twice, or fail halfway?*
   - **Security, Trust Boundaries & Runtime Readiness** — *How can this be abused across trust boundaries, and is everything it assumes about the runtime/infra actually ready?*
   If all 3 return zero findings, report clean and stop.
3. **Stage 2 — Skeptic Filter & Rating (1 × Neon High)**
   Read [SKEPTIC-PROMPT.md](./SKEPTIC-PROMPT.md) and dispatch 1 Neon High subagent (with command/network access to run live proofs) with `{{REVIEW_BASE}}` and all Stage 1 reports (`{{STAGE_1_FINDINGS}}`).
   If zero findings survive, report clean in text (include the filtered-out reasons) and stop.

## Presenting the Findings

Present each finding ordered by likelihood then severity. For each finding, /explain
