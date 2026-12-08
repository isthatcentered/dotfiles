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

- **Location:** `<path>:<start>-<end>` (plus any related locations)

- **Diff:** Before/after side-by-side diff

- **Type:** `State/Logic | Regression | Concurrency | Security | Infra`

- **What goes wrong:** /explain the issue and observable consequences.

- **Why it happens:** Causal chain from the code to the failure, naming the violated invariant, contract, or infra assumption.

- **How to trigger:** /show-me Prerequisites, concrete steps/inputs, and expected vs actual behavior.

- **Assumptions & uncertainty:** What must be true for this to happen and anything unverified.
</finding-template>
