---
name: principle-foundational-thinking
description: Use when invoked by the user
---
# Foundational thinking

Most messy logic and recurring bugs are symptoms of the wrong data shape. Get the types, data structures, and ownership boundaries right before writing logic—when the model matches the domain and makes invalid states unrepresentable, the code that operates on it becomes obvious and defensive patches disappear.

- **Shape the data first.** Define core types early and trace every access pattern so structures fit the dominant paths and rule out invalid states by construction. DRY the structure, not every line.
- **Isolate shared state.** Before sharing state between actors (components, requests, jobs, or hooks), ask what happens if another actor modifies it concurrently. If the answer is not "nothing", isolate it or make ownership explicit.
- **Build the foundation first.** Remove dead code and put shared types, schemas, and scaffolds in place before layering feature logic on top. Keep commits small and single-purpose.

Judge your design by one check: if you need defensive checks, special-case flags, or patch-on-patch fixes to keep behavior valid, the data shape or boundary is wrong—fix the foundation, not the symptoms.
