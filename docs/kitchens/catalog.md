# Proposed chef catalog

This is a design input to the [supplier contract](chef-skills-design.md), not an active installation list. Inspection covered all 16 top-level skill folders in the current file view. The factory base record identifies `c2139f49d0858b5aa281d7acd4195ebe9718aeab`; [source-inventory.json](source-inventory.json) records file hashes so the inspected bytes can be compared independently of that record.

The proposal makes 13 skills available to both agents without model selection at hand-in. Twelve use reusable sources, with the adaptations below, and one is a separate chef verification form. Installed folder names equal skill names. In this document `C` means `<home>/.claude/skills` and `X` means `<home>/.agents/skills`. Every row maps to both `C/<name>/` and `X/<name>/`.

| Installed name and inspected source                                   | Inclusion rationale                                                | Complete source files and proposed adaptations                                                                                                                           |
| --------------------------------------------------------------------- | ------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| [behavioral-testing](../../behavioral-testing/SKILL.md)               | Behavior-focused test boundaries and focused checks                | `SKILL.md`, `references/dagger.md`. Replace the latter with [the neutral Dagger draft](drafts/dagger.md).                                                                |
| [debugging](../../debugging/SKILL.md)                                 | Reproduction and root-cause diagnosis                              | `SKILL.md`, `LICENSE`, `ATTRIBUTION.md`.                                                                                                                                 |
| [design-sketch](../../design-sketch/SKILL.md)                         | Shape choices for substantial work                                 | `SKILL.md`, `LICENSE`, `ATTRIBUTION.md`.                                                                                                                                 |
| [handoff-reports](../../handoff-reports/SKILL.md)                     | Written responses a reader can understand without the conversation | `SKILL.md`.                                                                                                                                                              |
| [lint-discipline](../../lint-discipline/SKILL.md)                     | Fix check findings rather than weakening checks                    | `SKILL.md`, `LICENSE`.                                                                                                                                                   |
| [no-comments](../../no-comments/SKILL.md)                             | Ownership of comment and internal-doc policy                       | `SKILL.md`, `LICENSE`.                                                                                                                                                   |
| [no-deltas](../../no-deltas/SKILL.md)                                 | Behavior-oriented docs and tests                                   | `SKILL.md`.                                                                                                                                                              |
| [pr-review](../../pr-review/SKILL.md)                                 | Optional assessment of requirements and repository standards       | `SKILL.md`, `LICENSE`, `ATTRIBUTION.md`. Apply the helper-choice paragraph below. Its review format applies when selected for review, not as an order completion schema. |
| [pr-writing](../../pr-writing/SKILL.md)                               | Accurate PR scope and evidence throughout branch changes           | `SKILL.md`, `LICENSE`, `ATTRIBUTION.md`, plus [the order PR draft](drafts/pr-order.md) as `references/order.md`. Add the routing paragraph below to `SKILL.md`.          |
| [simple-code](../../simple-code/SKILL.md)                             | Language-independent design and boundary discipline                | `SKILL.md`, `LICENSE`.                                                                                                                                                   |
| [typescript-best-practices](../../typescript-best-practices/SKILL.md) | Concrete TypeScript forms for those principles                     | `SKILL.md`, `references/patterns.md`, `LICENSE`.                                                                                                                         |
| [unslop](../../unslop/SKILL.md)                                       | Plain prose for documentation and PRs                              | `SKILL.md`, `LICENSE`.                                                                                                                                                   |
| [verification](drafts/verification/SKILL.md)                          | Real-product checks with inspectable evidence and disclosed limits | Copy the draft's `SKILL.md`. It has no additional resources and is written in our own words. Do not copy the root workstream form or its references.                     |

## Exact proposed content adaptations

Copy each selected source folder completely, preserving file bytes and executable modes where present. Apply only the documented content adaptations while preparing the proposed payload. The current selected sources contain no scripts or assets beyond the files enumerated above. Future added resources would be copied as part of their complete folder and audited with the approved catalog revision. Do not omit a resource merely because it is not Markdown.

The neutral Dagger draft uses the same installed relative path, `behavioral-testing/references/dagger.md`, so the existing link from `SKILL.md` resolves. The inspected resource contains Osmia-specific focused-command examples. Those examples are not in the proposed chef payload. Its neutral replacement preserves lifecycle, focused-selection and evidence guidance without naming a service or requiring one.

For `pr-writing/SKILL.md`, insert this paragraph immediately after its opening paragraph:

```markdown
For an assigned order, read [Carry the order through PR review](references/order.md). The order includes normal git and GitHub actions needed to create and maintain appropriate PRs, including CI, conflicts and review feedback. Only the owner merges.
```

The index and this paragraph establish authorization for the existing skill's "Acting on the PR" section. Its requirement to use available ordinary host tools stays applicable. It does not grant merge or automatic merge, authorize unrelated publication, or require a supplier tool. This is a content composition proposal, not an edit to the reusable root skill in this unit.

For `pr-review/SKILL.md`, replace the first paragraph under "Run the axes in sequence" with this chef paragraph:

> Assess Standards and Spec independently, keeping the reasoning for one out of the other so neither colours the findings of the other. Choose your review approach and any helpers useful to the task. Read the change with each axis's question.

This removes the source paragraph's prohibition on subagents while retaining the two review questions. Preserve the remaining content and attribution. The chef chooses whether to use this review skill; it is not a required order gate.

The same [index draft](drafts/index.md) supplies the complete contents of `<home>/.claude/CLAUDE.md` and `<home>/.codex/AGENTS.md`. The index routes every installed name. Both native paths are included in its routing text. The whole draft is user guidance; this catalog, the contract, source inventory and validation notes are not installed.

## Excluded inventory and repository material

| Inspected source                                                                                                          | Disposition and reason                                                                                                                                               |
| ------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [osmia-factory](../../osmia-factory/SKILL.md) and its four support files                                                  | Exclude the entire folder. Factory connection, hand-in, progress and overlap operations do not belong in chef guidance.                                              |
| [hill-climb-evaluator](../../hill-climb-evaluator/SKILL.md) and `references/dang-evaluators.md`                           | Exclude the entire folder. The chef receives its goal without the evaluator workflow.                                                                                |
| [spoken-replies](../../spoken-replies/SKILL.md) and `LICENSE`                                                             | Exclude the entire folder. This catalog supports written work.                                                                                                       |
| [root verification](../../verification/SKILL.md), `references/report-example.md` and `references/feature-map-template.md` | Exclude this form from the chef payload. It requires service-recorded runs, declared invocations and factory reports. It remains the workstream verification source. |
| `scenarios/`, `.dagger/`, repository metadata, `setup-global.sh` and supplier design notes                                | Supplier development and inspection material. They are not skill payloads or chef instructions.                                                                      |

## References, permissions and attribution audit

Name references resolve within the proposed catalog: debugging selects simple-code and behavioral-testing; TypeScript selects simple-code, no-comments, lint-discipline and behavioral-testing; prose and reports select no-deltas and unslop; lint and comments select each other and simple-code; PR writing selects pr-review and the prose skills; the chef verification draft selects behavioral-testing, pr-review and handoff-reports. No selected name reference requires the excluded verification form.

Local resource references are Dagger orchestration, TypeScript patterns, PR order guidance, licences and attribution. Preserve their relative paths. External documentation and upstream attribution links are citations, not local copy dependencies. The link to Anthropic's writing guidance in handoff-reports is background, not a requirement to contact a service.

The reusable pr-review text mentions a supplied review run, optional verdict tools and formats when provided. It can review ordinary diffs and does not require those tools or a factory. The handoff-reports and behavioral-testing text defer to a format only if the task supplies one. Nothing in the chef index supplies a completion schema or mandates a reviewer, verifier, fixed work approach or service evidence.

Nine selected source folders have MIT `LICENSE` files. Four also have `ATTRIBUTION.md`: debugging, design-sketch, pr-review and pr-writing. Preserve all nine licences, all four attribution files, and the attribution passages already in the skills. The pr-writing licence contains both upstream notices. Some other adapted skills record attribution only in `SKILL.md` plus `LICENSE` in this inspected inventory; this proposal preserves those existing records and does not claim absent attribution files exist. No new third-party text is introduced by the neutral drafts.

The resulting proposed tree has 29 regular files per agent: 13 skill entry points, nine licences, four attribution files, two existing reference paths (one with neutral content), and the added PR order reference. This count describes the inspected proposal, not a future hard-coded installer limit.
