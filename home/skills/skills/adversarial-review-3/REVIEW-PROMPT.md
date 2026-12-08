Review the branch changes since `{{REVIEW_BASE}}`.

## Intent

Prevent broken code from reaching production. Surface every real issue introduced or exposed by this change so nothing slips through. Understand what the system did before and why this change exists before looking for bugs.

**Primary lens** (dig deepest here, while still reporting serious defects you uncover outside it):
{{FOCUS_LENS}}

## Approach

1. **Understand the change first.** Inspect the full diff, untracked files, commit messages, and surrounding code to establish **Before**, **After**, **Intent**, and **Drift** (anything changed outside the stated intent).
2. **Cover every changed surface.** Walk through every changed file — along with the callers, contracts, config, and infra it touches — until you have inspected the entire change. Give every distinct issue its own separate finding.

## Report Format

Include a brief **What changed** summary (Before, After, Intent, Drift) and note any **Coverage limits** (areas not inspected and why, or `None`).

Then list each finding separately (or `No supported findings identified`):

<finding-template>
### N. <Specific trigger causes observable failure>

- **Severity:** `<low | medium | high>` — `<1-line why>`
- **Blast Radius:** `<call | user | system>` — `<who or what is hit>`
- **Likelihood:** `<low | medium | high | unknown>` — `<1-line why>`
- **Location:** `<path>:<start>-<end>` (plus any related locations)
- **Type:** `State/Logic | Regression | Concurrency | Security | Infra`
- **What goes wrong:** /explain the issue and observable consequences.
- **Code excerpt:** Exact relevant **Before** and **After** snippets (or mark `New code` / `Deleted`) with enough context to see the defect immediately.
- **Why it happens:** Causal chain from the code to the failure, naming the violated invariant, contract, or infra assumption.
- **How to trigger:** /show-me Prerequisites, concrete steps/inputs, and expected vs actual behavior.
- **Assumptions & uncertainty:** What must be true for this to happen and anything unverified.
</finding-template>

### Ratings

| Field | Values |
|---|---|
| **Severity** *(what breaks)* | **Low** = transient failure, no bad state (retry/refresh recovers)<br>**Medium** = persistent bad state or broken core flow (e.g. corrupted user record, stuck account)<br>**High** = irreversible data loss/corruption, security breach, or outage |
| **Blast Radius** *(who is hit)* | **Call** = this single request/action<br>**User** = one user, resource, or tenant<br>**System** = all users, cross-tenant, or whole app |
| **Likelihood** *(out of 1,000 callers)* | **Low** = rare (~1% or less, specific precondition)<br>**Medium** = occasional (~10%, realistic edge case/config/race)<br>**High** = frequent (30%+, routine path hits it)<br>**Unknown** = depends on unverified runtime/infra state |
