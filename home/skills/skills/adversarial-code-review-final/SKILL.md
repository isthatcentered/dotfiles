---
name: adversarial-code-review-final
description: Run an explicitly requested scripted code review of a repository branch with a supplied list of Antigravity CLI (agy) and Claude reviewers, returning all findings as a JSON array.
disable-model-invocation: true
---

Run the bundled script to execute the entire review workflow. Require a repository URL and a nonempty JSON array of reviewers. Each reviewer has an `agent` (`agy` or `claude`) and a nonempty `model` string. If the lineup is not provided, default to the lineup presented in the example below. The branch defaults to the current local branch; pass `--branch` to select another existing local branch.

Run from inside the source repository, or pass `--source /path/to/checkout`. The script pushes the selected local branch to the same branch name at `--repo` before cloning, creating the remote branch if needed. It publishes committed code only, reports excluded uncommitted changes, and leaves local files, the checked-out branch, upstream tracking, and Git settings unchanged. A missing local branch or failed push stops the review before any reviewers start; it never automatically commits, stashes, pulls, rebases, merges, or force-pushes. Detached HEAD requires an explicit `--branch`.

Reviewers review the commit retrieved by the subsequent clone, even if the remote branch advances after publication. The script logs both the published and cloned commit IDs.

Use Python 3.10+, Git, and the authenticated CLIs selected by the reviewer list. Resolve `scripts/review.py` relative to this skill directory, then run:

```sh
python3 /path/to/adversarial-code-review-final/scripts/review.py \
  --repo git@github.com:owner/repository.git \
  --branch feature/example \
  --reviewers '[{"agent":"agy","model":"gemini-4-neon-high"},{"agent":"agy","model":"gemini-4-neon-high"},{"agent":"claude","model":"claude-opus-5-5"},{"agent":"claude","model":"claude-fable-5-2"}]'
```

The script owns the workflow, you are only in charge of running the script with the correct branch and repository and reporting the findings once available.
