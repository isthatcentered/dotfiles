---
name: adversarial-review-3
description: Use when invoked by the user
disable-model-invocation: true
---

# Adversarial Review

Single-pass reviews either stop at the first obvious bug or drown the author in noise. This workflow splits **exhaustive discovery** (Stage 1: 3 parallel reviewers on orthogonal failure surfaces) from **reality filtering & rating** (Stage 2: 1 skeptic proving or clearing every claim against the real repo and rating only what survives) so the user spends attention only on real shipping risk.

As orchestrator, preserve that separation:
- Compute `{{REVIEW_BASE}}` once (merge-base with target/default branch) so every agent reviews the exact same diff.
- Read each prompt file and dispatch it **verbatim** — substitute only `{{REVIEW_BASE}}`, `{{FOCUS_LENS}}`, and `{{STAGE_1_FINDINGS}}`.
- Read-only: do not edit repository files.
- If Stage 1 returns zero findings across all reviewers, skip Stage 2 and report clean.

## Stage 1 — 3 Parallel Reviewers (Neon High)

Read [REVIEW-PROMPT.md](./REVIEW-PROMPT.md) and dispatch 3 parallel read-only Neon High subagents with it, substituting `{{REVIEW_BASE}}` and one **Focus Lens** (`{{FOCUS_LENS}}`) per agent:

1. **State, Logic & Blast Radius** — invalid states, broken invariants, regressions, implicit contracts beyond grep (schemas, wire/persisted data, downstream consumers, dependency behavior).
2. **Concurrency, Lifecycle & Failure Modes** — races, ordering, shared state, teardown, retries/idempotency, partial failures.
3. **Security, Boundaries & Infra Readiness** — trust boundaries, auth, data exposure, and unready runtime/infra prerequisites (env/config, migrations, permissions, provisioning, rollout skew, external limits).

## Stage 2 — Skeptic / Filter (1 × Neon High)

Read [SKEPTIC-PROMPT.md](./SKEPTIC-PROMPT.md) and dispatch 1 read-only Neon High subagent with it, substituting `{{REVIEW_BASE}}` and all Stage 1 outputs into `{{STAGE_1_FINDINGS}}`.

## Output

- If zero findings survive, report clean in text (include the 1-line Filtered Out reasons; no HTML needed).
- Otherwise write one `/show-me` HTML file in `/tmp/` containing **all data** for every surviving finding (title, `file:line`, Type, Impact & Likeliness + rationale, Confidence, 1-sentence summary, visual "how it happens" diagram + steps, Blast Radius, Assumptions, minimal fix) and a 1-line "Filtered out (and why)" appendix at the bottom.
- Stop and wait for the user's decision on which findings to fix.
