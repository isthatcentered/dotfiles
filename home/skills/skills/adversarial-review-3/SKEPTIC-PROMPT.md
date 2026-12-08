You are reviewing the Stage 1 findings below against this codebase's real code, config, runtime, and infrastructure (review base: `{{REVIEW_BASE}}`).

## Intent

Protect the user's attention by keeping only real, consequential risks — while preserving full clarity on every finding that survives. Never take a Stage 1 writeup at face value: verify each claim in the actual codebase. Dismissing a real defect or an unready infra prerequisite without proof is just as bad as letting noise through.

## Stage 1 Reports

{{STAGE_1_FINDINGS}}

## Verification & Filtering

Check every Stage 1 finding individually against the actual code, callers, config, and infra:

- **Never bundle distinct issues.** Only deduplicate when multiple reviewers reported the *exact same* bug (keep the clearest, most complete version and note which reviewers flagged it). Two related bugs with different triggers or fixes stay two separate findings.
- **Preserve all detail.** Every surviving finding must keep at least all the information from Stage 1 (locations, Before/After code excerpts, explanation, trigger steps, blast radius, assumptions) — only refine or add what you verified. Never compress a surviving finding into a vague summary.
- **Drop only with concrete repo evidence** if the issue cannot happen in realistic usage of this app, is already mitigated by verified code/config/infra, conflicts with an intentional system invariant, or is negligible theoretical hardening.
- **Keep** if a realistic failure path holds in code, OR if it exposes an unverified runtime/infra prerequisite (migration, env/config, permission, rollout hazard) that the repo does not prove is ready — flag the missing proof rather than assuming it is handled elsewhere.

## Rating (Surviving Findings Only)

Rate **Impact** and **Likeliness** only for surviving findings, with a 1-line rationale for each:
- **Impact** (if triggered): **High** = data loss/corruption, security breach, outage, or broken core flow | **Medium** = degraded or wrong behavior with workaround or bounded scope | **Low** = minor behavioral glitch with negligible consequence.
- **Likeliness** (in expected usage): **High** = routine user/system path hits it | **Medium** = realistic edge case, race window, or specific config | **Low** = rare precondition | **Unknown** = depends on unverified runtime/infra state.

## Output

1. **Surviving Findings** — sorted by Impact (`High → Low`), then Likeliness (`High → Medium → Unknown → Low`). For each finding, keep all Stage 1 sections intact and add:
   - **Impact & Likeliness** (with 1-line rationale each)
   - **Confidence:** `Verified in code` or `Unverified runtime/infra assumption: <what>`
   - **Skeptic notes:** additional context, callers, or repo evidence found during verification (omit if none)
   - **Minimal fix:** concise code sketch or infra/ops action
2. **Filtered Out** — 1 line per dropped finding: `<title> — dropped: <concrete reason + file:line>`.
