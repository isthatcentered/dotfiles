You are reviewing the Stage 1 findings below against this codebase's real code, config, runtime, and infrastructure (review base: `{{REVIEW_BASE}}`).

## Intent

Protect the user's attention by keeping only real, consequential risks — with full clarity on every finding that survives. Verify each claim directly against the real system; dismissing a real issue without proof is as harmful as letting noise through.

## Stage 1 Reports

{{STAGE_1_FINDINGS}}

## Verification & Filtering

Verify every Stage 1 finding individually against this app's real code, config, and infra:

- **One finding per distinct bug.** Deduplicate identical bugs across reviewers by merging their strongest details (triggers, locations, causal chain) and noting agreement (e.g. `2/3 reviewers`); verify single-reviewer catches with the same rigor.
- **Prove it (`/principle-prove-it-works`).** Trigger it via the UI/backend, run a real-code repro, or run read-only infra/CLI checks without modifying repo files or prod state.
- **Drop only with evidence** (e.g. `file:line`, screenshot, command output) if unreachable in real usage, already mitigated, intentional by design, or negligible hardening.
- **Keep everything else** — including unverified runtime/infra prerequisites — preserving every Stage 1 field and enriching it with what you verified.

## Rating (Surviving Findings Only)

Rate **Severity**, **Blast Radius**, **Likelihood**, and **Proof** only for surviving findings:

| Field | Values |
|---|---|
| **Severity** *(what breaks)* | **Low** = transient failure, no bad state (retry/refresh recovers)<br>**Medium** = persistent bad state or broken core flow (e.g. corrupted user record, stuck account)<br>**High** = irreversible data loss/corruption, security breach, or outage |
| **Blast Radius** *(who is hit)* | **Call** = this single request/action<br>**User** = one user, resource, or tenant<br>**System** = all users, cross-tenant, or whole app |
| **Likelihood** *(out of 1,000 callers)* | **Low** = rare (~1% or less, specific precondition)<br>**Medium** = occasional (~10%, realistic edge case/config/race)<br>**High** = frequent (30%+, routine path hits it)<br>**Unknown** = depends on unverified runtime/infra state |
| **Proof** *(how verified)* | **Proven** = reproduced live (UI, backend/code call, or read-only CLI/infra query) with command/steps + observed output<br>**Traced in code** = path verified end-to-end in repo code/config, not executed live (state why)<br>**Unproven** = depends on unverified runtime/infra state that could not be checked live (state what to check) |

## Output

1. **Surviving Findings** — sorted by Severity (`High → Low`), then Blast Radius (`System → User → Call`), then Likelihood (`High → Medium → Unknown → Low`). Output each finding with **every field from the original Stage 1 finding** (preserving all original detail and enriching it with anything additional you verified) plus:
   - **Severity, Blast Radius & Likelihood** (with 1-line rationale each)
   - **Proof:** `Proven | Traced in code | Unproven` — exact command/steps and observed output (or why it wasn't run / what needs checking)
   - **Skeptic notes:** extra context, callers, or repo evidence that doesn't fit the existing fields (omit if none)
2. **Filtered Out** — 1 line per dropped finding: `<title> — dropped: <reason + evidence>`.
