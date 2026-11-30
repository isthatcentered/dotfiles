---
name: babysit-pr
description: Use when invoked by the user
---

Monitor the PR until all checks pass. If any fail, investigate, fix the issues, validate locally, push the changes, and wait for the new check results. Allow at most four rounds of fixes.

If checks still fail after the fourth round, stop and report the remaining failures and fixes attempted.
