---
name: retro
description: "Audit a completed session for hidden agent friction, slow commands, and environment/instruction gaps, ranked by impact."
disable-model-invocation: true
---

Conduct a **friction retrospective** on the completed work. Agents silently power through papercuts by improvising workarounds; your job is to surface what actually slowed you down, misled you, or broke so the user can fix the root cause.

Inspect the **entire session**—every tool call, command output, timing, retry, failed attempt, workaround, wrong turn, and instruction file consulted (default to the current session; if the user specifies another session, read its logs/transcript). Do not summarize the task—diagnose the friction.

Stay open-ended. Look for **anything** in the repo, environment, tooling, instructions, or workflow that created drag or forced a workaround (for example: failing or slow commands, environment quirks, stale or conflicting docs/`AGENTS.md`/skills, missing guardrails or visibility, awkward contracts). Treat those only as examples, not a closed list.

## Gate

Only report **durable, actionable friction** that will hurt future sessions. Drop normal task debugging, agent mistakes unrelated to the environment/instructions, and one-off session noise. An item passes only if it hits at least one condition:

- **Recurring drag (3+ times):** Repeated command failures, retries, environment/tooling quirks, workarounds, or navigation struggles.
- **Misleading source (even once):** Conflicting, stale, or wrong instructions (`AGENTS.md`, skills, docs, types, error messages) that caused a wrong turn or extra work.
- **Slow command (>15s):** Any command, script, or check that took over 15 seconds.
- **Major durable blocker (even once):** A broken harness, missing guardrail, or environment/contract gap that cost substantial time or forced an ugly workaround—only if future sessions will hit it too.

If nothing crosses the gate, say so briefly and stop. Never pad the report.

## Output

Report only—do not edit files until the user decides what to fix.

### 1. Friction findings (most handicapping first)

For each finding:
- **Title & cost:** Affected area + symptom, with concrete cost (frequency, time/retries lost, workaround used).
- **Observed:** What you wanted vs. what happened, backed by concrete evidence (exact commands, file paths, short excerpts) so a future agent can act without this transcript. Separate observed facts from suspected root causes—do not invent a root cause.
- **Proposed fix:** The smallest durable fix to the owning contract or environment. Prefer deterministic fixes (checks, scripts, tooling, better errors, concise pointers) over adding prose rules to always-loaded files like `AGENTS.md`.

### 2. Slow commands (>15s)

Include only if any command ran over 15s:
- Compact table: `Command | Runs | Duration (total / max) | Notes / Fix idea`
- When timings are observable, include a rough split between **agent work** (reading/editing/reasoning) and **waiting on commands/scripts/checks**.
