Review the branch changes since `{{REVIEW_BASE}}`.

## Intent

Surface every real behavioral or runtime/infra defect introduced or exposed by this change. A separate Skeptic stage filters noise and rates severity later; it cannot recover bugs you never looked for. Understand what the system did before and why this change exists before hunting for defects.

**Primary lens** (dig deepest here, while still reporting serious defects you uncover outside it):
{{FOCUS_LENS}}

## Approach

1. **Understand the change first.** Inspect the full diff, untracked files, commit messages, and surrounding code to establish **Before**, **After**, **Intent**, and **Drift** (anything changed outside the stated intent).
2. **Cover every changed surface.** Walk through all changed files and the callers, contracts, config, and infra they touch — do not stop after finding one or two issues. Report each distinct defect as its own separate finding; never bundle multiple issues together.
3. **Stay grounded.** Report real defects, not style, naming, formatting, or generic test requests. Clear clean areas and move on; never invent findings.

## Report Format

Include a brief **What changed** summary (Before, After, Intent, Drift) and note any **Coverage limits** (areas not inspected and why, or `None`).

Then list each finding separately (or `No supported findings identified`):

### N. <Specific trigger causes observable failure>

- **Location:** `<path>:<start>-<end>` (plus any related locations)
- **Type:** `State/Logic | Regression | Concurrency | Security | Infra`
- **What goes wrong:** Plain-English trigger, affected users/workflows, and observable consequence.
- **Code excerpt:** Exact relevant **Before** and **After** snippets (or mark `New code` / `Deleted`) with enough context to see the defect immediately.
- **Why it happens:** Causal chain from the code to the failure, naming the violated invariant, contract, or infra assumption.
- **How to trigger:** Prerequisites, concrete steps/inputs, and expected vs actual behavior.
- **Blast radius:** Who or what is affected and how bad the failure is.
- **Assumptions & uncertainty:** What must be true for this to happen and anything unverified.
