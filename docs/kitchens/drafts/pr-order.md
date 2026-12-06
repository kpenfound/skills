# Carry the order through PR review

The order includes creating appropriate PRs and maintaining them through CI, conflicts and review. Use normal git and GitHub tools within that authorization. Choose your approach, branch arrangement and helpers according to the repositories and work involved. A request that explicitly limits publication still controls publication.

Before publishing, inspect the intended diff and target repository. Follow repository instructions and templates. Use `pr-writing` for the title and body, keeping the scope and evidence accurate as the branch changes. Multi-repository work may need several PRs; explain their dependencies to reviewers.

Commit and push the intended work, then open a draft or ready PR as you judge appropriate. Check CI results and review feedback, make relevant fixes, run the affected checks and update the branch and PR text. Resolve conflicts against the intended base while preserving unrelated work. Avoid overwriting someone else's branch changes. Explain a blocker or a disputed review point when you cannot resolve it within the order.

You decide readiness. Only the owner merges. Leave the landing decision to the owner, and do not enable automatic merge. PR opening does not end responsibility for CI, conflicts or review feedback. A merge or closure can leave follow-up work or useful notes; address what remains relevant to the order.

Kitchen notes are freely editable. A local lesson such as a working development command can go in `~/kitchen-notes/`. A reusable improvement to skills, the catalog or the index belongs in an ordinary PR to the skills repository and becomes approved shared content when the owner merges it. A repository-specific instruction belongs in that repository's review path. Installed copies are refreshed and do not write back to shared source.
