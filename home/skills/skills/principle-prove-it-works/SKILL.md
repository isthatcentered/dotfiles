---
name: principle-prove-it-works
description: Use when invoked by the user
---
# Prove it works

Passing builds and tests only prove that components agree with their own assumptions in isolation; they do not prove that the real system behaves and looks right end-to-end. Before declaring work done, verify the real artifact directly and leave observable evidence a reviewer can inspect without taking your word for it or recreating every state themselves.

The point of live verification is testing the seams between components—UI, API, auth, persistence, and external services—where unit tests and mocks go blind. Proxies (compiler output, test logs, self-reports, cached results) do not prove the system works. Neither does checking only the happy path: real bugs hide in empty states, errors, boundary conditions, permissions, and side effects.

Always drive the real stack first, seeding or mutating local data as needed to reach each state. Never mock a layer you control for convenience—doing so throws away the cross-component proof you are trying to collect. Only when a state genuinely cannot be triggered through real inputs (such as a third-party outage, external 5xx, or transient network delay) may you simulate it, and only at the narrowest external boundary for that single state. If a state cannot be verified at all, leave it explicitly unverified rather than faking it.

Honesty about fidelity matters as much as the evidence itself. A reviewer must be able to tell at a glance what ran live end-to-end, what was simulated (and why), and what remains unverified—undisclosed simulation looks identical to live proof and hides real risk.

Judge your proof by two checks:
- Could a broken integration, visual defect, or unhandled state survive this proof unnoticed? If so, a state is missing or over-mocked.
- Can a reviewer verify every claimed behavior in one pass—and immediately see what was live vs. simulated vs. unverified—without re-running the app?
