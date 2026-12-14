Review the branch changes since `{{REVIEW_BASE}}`.

## Intent

Prevent broken code from reaching production. Surface every real issue introduced or exposed by this change so nothing slips through. Understand what the system did before and why this change exists before looking for bugs.

## Lenses

Inspect through all three lenses (plus any serious defect outside them):
- **Correctness & Blast Radius** — *Where can this leave invalid state, break an invariant, or silently break something downstream?*
- **Timing, Lifecycle & Failure Modes** — *What breaks when things start up, tear down, run concurrently, arrive out of order, happen twice, or fail halfway?*
- **Security, Trust Boundaries & Runtime Readiness** — *How can this be abused across trust boundaries, and is everything it assumes about the runtime/infra actually ready?*

## Approach

1. **Understand the change first.** Inspect the full diff, untracked files, commit messages, and surrounding code to establish **Before**, **After**, **Intent**, and **Drift** (anything changed outside the stated intent).
2. **Cover every changed surface across all three lenses.** Walk through every changed file — along with the callers, contracts, config, and infra it touches — until you have inspected the entire change. Give every distinct issue its own separate finding.

## Report Format

Include a brief **What changed** summary (Before, After, Intent, Drift) and note any **Coverage limits** (areas not inspected and why, or `None`).

Then list each finding separately (or `No supported findings identified`):

<finding-template>
### N. <Specific trigger causes observable failure>

- **Location:** `<path>:<start>-<end>` (plus any related locations)

- **Diff:** Before/after side-by-side diff

- **Type:** `State/Logic | Regression | Concurrency | Security | Infra`

- **How to trigger:** A set of 1 to n Given/When/Then scenarios to reproduce the issue.

- **Description** /explain the issue.

- **Why it happens:** Causal chain from the code to the failure, naming the violated invariant, contract, or infra assumption.


- **Assumptions & uncertainty:** What must be true for this to happen and anything unverified.
</finding-template>
