---
name: review-and-recommend
description: Use when the user says review and recommend or when investigating a bug, failure, or review finding to understand the root cause and weigh fix options before changing code.
---
# Review and recommend

1. Review the relevant data, issues, code, and git history.
2. Present real options (numbered) with associated effort (`Easy` · `Medium` ·
   `Hard`). Label each as a **one-way door** or a **two-way door**
   (hard-to-reverse vs reversible).
3. Make a **recommendation**.
4. Call out the **right fix**. If it differs from the recommendation, explain
   why.
5. Stop and wait for a choice; do not implement yet.

An option built on an unverified assumption wastes a decision. Before presenting options, check every assumption against the real system and surrounding components; state explicitly what remains unverified.
