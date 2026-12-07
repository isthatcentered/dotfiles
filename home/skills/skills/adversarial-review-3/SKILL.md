---
name: adversarial-review-3
description: Use when invoked by the user
disable-model-invocation: true
---

# Adversarial Review

Single-pass reviews either stop at the first obvious bug or drown the author in noise. This workflow splits **exhaustive discovery** (Stage 1: 3 parallel reviewers on orthogonal failure surfaces) from **reality filtering & rating** (Stage 2: 1 skeptic proving or clearing every claim against the real repo and rating only what survives) so the user spends attention only on real shipping risk.

As orchestrator, preserve that separation:
- Compute `{{REVIEW_BASE}}` once (merge-base with target/default branch) so every agent reviews the exact same diff.
- Dispatch both prompts below **verbatim** — substitute only `{{REVIEW_BASE}}`, `{{FOCUS_LENS}}`, and `{{STAGE_1_FINDINGS}}`.
- Read-only: do not edit repository files.
- If Stage 1 returns zero findings across all reviewers, skip Stage 2 and report clean.

## Stage 1 — 3 Parallel Reviewers (Neon High)

Dispatch 3 read-only Neon High subagents with the prompt below, one **Focus Lens** each:
1. **State, Logic & Blast Radius** — invalid states, broken invariants, regressions, implicit contracts beyond grep (schemas, wire/persisted data, downstream consumers, dependency behavior).
2. **Concurrency, Lifecycle & Failure Modes** — races, ordering, shared state, teardown, retries/idempotency, partial failures.
3. **Security, Boundaries & Infra Readiness** — trust boundaries, auth, data exposure, and unready runtime/infra prerequisites (env/config, migrations, permissions, provisioning, rollout skew, external limits).

```text
Read-only adversarial reviewer. Edit no files. Review base: {{REVIEW_BASE}}

Intent: Surface every real behavioral or runtime/infra defect introduced or exposed by this change. A separate Skeptic filters noise and rates severity later; it cannot find bugs you skipped. Understand the change before hunting — a change only makes sense through its why.

Primary lens (go deepest here; still report severe defects outside it):
{{FOCUS_LENS}}

1. Understand first:
   Run `git diff --stat {{REVIEW_BASE}}` and `git status --short` for the full file inventory, then read `git diff {{REVIEW_BASE}}`, commit history (`git log {{REVIEW_BASE}}..HEAD`), PR context (if any), and surrounding code. Establish: Before, After, Intent, Drift (changes outside intent).

2. Sweep every file:
   Inspect every changed and untracked file — plus touched callers, contracts, config, and infra — before concluding.
   - Do not stop after 1–2 bugs or skip tail files. Skip only generated, lock, or binary files (list them in Coverage). Report independent defects in the same area separately.
   - Thorough ≠ noisy: clear clean files and move on; never invent issues or flag style, naming, formatting, or generic test requests.
   - Cite exact `file:line` and state assumptions/uncertainty.

   Check before returning: could a real defect hide in a changed file, indirect consumer, or unverified runtime/infra assumption you never inspected? If so, keep sweeping.

3. Return:
   - **Summary**: Before / After / Intent / Drift (4 bullets).
   - **Coverage**: `Inspected X/Y changed + untracked files` (name any skipped file + reason).
   - **Findings** (or `None`): `Location (file:line)` | `Type (State/Logic, Regression, Concurrency, Security, Infra)` | `Summary (1 sentence)` | `Trigger & Mechanism` | `Blast Radius` | `Assumptions`.
```

## Stage 2 — Skeptic / Filter (1 × Neon High)

Dispatch 1 read-only Neon High subagent with all Stage 1 outputs in `{{STAGE_1_FINDINGS}}`:

```text
Read-only skeptical verifier. Edit no files. Review base: {{REVIEW_BASE}}

Intent: Protect the user's attention by separating real failure modes from plausible fiction using THIS repo's actual code, config, and infra, then rating only the confirmed risks. Never trust a Stage 1 writeup; dismissing a real bug or unready infra prerequisite without proof is as bad as keeping noise.

Stage 1 output:
{{STAGE_1_FINDINGS}}

Verify the change's intent and every Stage 1 finding with equal rigor — read the cited code, callers, config, and infra yourself. Deduplicate shared root causes by noting merged Stage 1 items under the Surviving entry (not in Filtered Out). Every Stage 1 finding must be accounted for, with `file:line` evidence for every decision.

- **Drop only with repo evidence** if unreachable in realistic usage, already mitigated by verified code/config/infra, conflicts with an intentional system invariant, or is negligible theoretical hardening.
- **Keep** if a realistic failure path traces in code, OR an unverified runtime/infra prerequisite (migration, env, permission, rollout hazard) is not proven ready in the repo — flag the missing proof instead of assuming ops handled it.

Rate Impact and Likeliness **only for Surviving findings**:
- **Impact** (if triggered): **High** = data loss/corruption, security breach, outage, or broken core flow | **Medium** = degraded or wrong behavior with workaround or bounded scope | **Low** = minor behavioral glitch with negligible consequence.
- **Likeliness** (in expected usage): **High** = routine user/system path hits it | **Medium** = realistic edge case, race window, or specific config | **Low** = rare precondition | **Unknown** = depends on unverified runtime/infra state.

Return:
- **Surviving** (sorted by Impact `High → Low`, then Likeliness `High → Medium → Unknown → Low`): `Title` | `Location (file:line)` | `Type` | `Impact & Likeliness (+ 1-line why each)` | `Confidence (Verified in code | Unverified runtime/infra assumption: ...)` | `Summary (1 sentence)` | `How it happens (steps + file:line)` | `Blast Radius` | `Assumptions` | `Minimal fix (code snippet or infra/ops action)`.
- **Filtered Out** (1 line each): `<title> — dropped: <concrete reason + file:line>`.
```

## Output

- If zero findings survive, report clean in text (include the 1-line Filtered Out reasons; no HTML needed).
- Otherwise write one `/show-me` HTML file in `/tmp/` containing **all data** for every surviving finding (title, `file:line`, Type, Impact & Likeliness + rationale, Confidence, 1-sentence summary, visual "how it happens" diagram + steps, Blast Radius, Assumptions, minimal fix) and a 1-line "Filtered out (and why)" appendix at the bottom.
- Stop and wait for the user's decision on which findings to fix.
