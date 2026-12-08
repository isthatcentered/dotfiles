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
   - **State, Logic & Blast Radius** — invalid states, broken invariants, regressions, implicit contracts beyond direct callers (schemas, persisted/wire data, downstream consumers, dependency behavior).
   - **Concurrency, Lifecycle & Failure Modes** — races, ordering, shared state, teardown, retries/idempotency, partial failures.
   - **Security, Boundaries & Infra Readiness** — trust boundaries, auth, data exposure, and unready runtime/infra prerequisites (env/config, migrations, permissions, provisioning, rollout skew, external limits).
   If all 3 return zero findings, report clean and stop.
3. **Stage 2 — Skeptic Filter & Rating (1 × Neon High)**
   Read [SKEPTIC-PROMPT.md](./SKEPTIC-PROMPT.md) and dispatch 1 Neon High subagent with `{{REVIEW_BASE}}` and all Stage 1 reports (`{{STAGE_1_FINDINGS}}`).
   If zero findings survive, report clean in text (include the filtered-out reasons) and stop.

## Presenting the Findings

Write one standalone HTML report in `/tmp/` (inspired by `/show-me`) and share its full path, then stop and wait for my decision on which findings to fix.

Preserve **every detail** of every surviving finding — never summarize away code excerpts, reproduction steps, or assumptions, and never merge distinct bugs into one entry.

For the HTML report:
- **Scannable overview**: list each surviving finding with its title, `file:line`, Type, Impact, Likeliness, Confidence, and "What goes wrong".
- **Full detail per finding** (visible or expandable without losing context):
  - **Before / After code excerpts** (syntax-highlighted; clearly label added or deleted code when one side is absent)
  - **Visual "how it happens" diagram** alongside the step-by-step causal chain (**Why it happens**)
  - **How to trigger / reproduce** (prerequisites, concrete steps, expected vs actual)
  - **Blast radius**, **Assumptions / uncertainty**, **Impact & Likeliness rationale**, and **Skeptic notes** (if any)
  - **Minimal fix** (code sketch or infra/ops action)
- **Interactive triage**:
  - Mark each finding as **done** or **rejected** — marked findings move to a separate resolved list at the bottom (reversible).
  - Add a **comment** on any finding.
  - **Copy full finding** button per finding that copies all its fields (title, `file:line`, Type, Impact/Likeliness + rationale, Confidence, Before/After code, explanation, trigger steps, blast radius, assumptions, Skeptic notes, minimal fix, and my comment if any).
- **Filtered-out appendix** at the bottom: 1 line per dropped finding (`<title> — dropped: <reason + evidence>`).
