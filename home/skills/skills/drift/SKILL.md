---
name: drift
description: Review a given slice of code and identify drift
---
The code in scope was built one step at a time, by many hands, none of whom saw the whole feature. Now that the feature's behavior is known, ask: "If we were writing this from scratch to do exactly what it does today, what would we build?"

The gap between that design and the current code is drift: leftovers from earlier behavior, accidental structure, and complexity the feature doesn't need. Propose refactorings (changes in structure, not behavior) that close the gap without changing behavior. Flag any valuable behavior-changing ideas separately and say so explicitly.

Present findings by priority.
