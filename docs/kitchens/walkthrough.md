# Connected source-to-home design walkthrough

These are future observations for a separate implementation assignment after the owner's release. No command in this walkthrough was executed and no expected tree is an observed installation. Current evidence is the [catalog audit](catalog.md), [hashed input inventory](source-inventory.json), concrete drafts and the [consumer contract](chef-skills-design.md).

## Follow one complete catalog

The inspected source base is `c2139f49d0858b5aa281d7acd4195ebe9718aeab`. It has no chef installer. Call a future approved implementation revision `A`; it would include an actual installer and the catalog/content approved for that release. The example below assumes `A` preserves this package's proposed 13-name catalog. A consumer must use the actual full approved commit for `A`, not the inspected base commit, a moving branch or an unmerged proposal.

1. Osmia selects a persistent, separate home, here `/srv/kitchens/main/home`, and acquires the intended approved source checkout. It verifies the source identity locally and retains that identity with the setup result. Selecting the home, native environment, credentials and machine is outside the supplier installer.
2. The proposed invocation is `/approved/skills/setup-chef.sh --home /srv/kitchens/main/home --expect-revision A`. Here `A` stands for a full commit identity. The command is illustrative and does not exist in this design package. It reads its own checkout and performs no network access, model selection or credential operation.
3. The proposed catalog copies the twelve selected root folders completely. It substitutes the neutral Dagger reference at the same relative path, adapts the review paragraph to leave helpers to the chef, composes the PR routing paragraph and reference, and copies the separate chef verification source as the sole installed `verification`. All nine licences and four attribution files remain in each agent tree.
4. The index draft becomes both native user instruction files. Missing directories are created. Each user skill tree contains the complete 29-file catalog below. Metadata records the home, approved revision, catalog digest, owned paths and completion state.
5. Only after validation of both trees and both indices would a zero result permit Osmia to launch a new chef. Osmia separately arranges the compatible native CLI/helper environment and validates discovery. A file-installation success alone would not demonstrate native loading.

## Expected file layout

The following relative subtree `S` occurs in full at each of these two distinct locations:

- Claude `S = /srv/kitchens/main/home/.claude/skills`.
- Codex `S = /srv/kitchens/main/home/.agents/skills`.

Each file is an independent regular copy. There are no links between these trees or to the source checkout.

```text
S/
  behavioral-testing/
    SKILL.md
    references/dagger.md
  debugging/
    SKILL.md
    LICENSE
    ATTRIBUTION.md
  design-sketch/
    SKILL.md
    LICENSE
    ATTRIBUTION.md
  handoff-reports/
    SKILL.md
  lint-discipline/
    SKILL.md
    LICENSE
  no-comments/
    SKILL.md
    LICENSE
  no-deltas/
    SKILL.md
  pr-review/
    SKILL.md
    LICENSE
    ATTRIBUTION.md
  pr-writing/
    SKILL.md
    LICENSE
    ATTRIBUTION.md
    references/order.md
  simple-code/
    SKILL.md
    LICENSE
  typescript-best-practices/
    SKILL.md
    LICENSE
    references/patterns.md
  unslop/
    SKILL.md
    LICENSE
  verification/
    SKILL.md
```

Additional expected managed files:

```text
/srv/kitchens/main/home/
  .claude/CLAUDE.md
  .codex/AGENTS.md
  .chef-skills/<ownership and recovery metadata>
```

Both instruction files contain exactly the [index draft](drafts/index.md). The proposed state format is undecided; the placeholder above is not a committed filename. `kitchen-notes/`, native configuration, authentication, cache and session directories may coexist but are not managed payload.

## Trace routing and supporting resources

A request to fix a TypeScript product bug gives this concrete path through the proposed content. It illustrates choices available to a chef, not a required sequence:

| Choice from the installed index | Actual source and proposed composition                                                          | Expected installed resolution for both agents                                                                                                                                            |
| ------------------------------- | ----------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Diagnose a fault                | `debugging/SKILL.md`                                                                            | `S/debugging/SKILL.md` selects simple-code and behavioral-testing by name; all three are present. Its licence and attribution are beside it.                                             |
| Shape code or types             | `simple-code/SKILL.md` and `typescript-best-practices/SKILL.md`                                 | `S/typescript-best-practices/references/patterns.md` resolves from its entry point. `S/simple-code/SKILL.md` and the referenced comment/check skills are present.                        |
| Choose tests                    | `behavioral-testing/SKILL.md` with `docs/kitchens/drafts/dagger.md` replacing its support file  | `S/behavioral-testing/references/dagger.md` contains neutral lifecycle and focused-check guidance. The source's service-specific example is not installed.                               |
| Exercise the product            | `docs/kitchens/drafts/verification/SKILL.md`                                                    | `S/verification/SKILL.md` supports actual-product evidence and limits. There is no root workstream verification text or its report template to select accidentally in this managed tree. |
| Create and maintain a PR        | `pr-writing/SKILL.md` plus the catalog's exact insertion and `docs/kitchens/drafts/pr-order.md` | `S/pr-writing/SKILL.md` links to `references/order.md`. The PR lifecycle and owner-only merge rule resolve from either tree without the source checkout.                                 |
| Explain readiness               | `handoff-reports/SKILL.md`, `no-deltas/SKILL.md`, `unslop/SKILL.md`                             | All are routed by the index; ordinary evidence and limits can be explained without a completion schema.                                                                                  |

The remaining catalog routes are explicit in the same index: design-sketch for scope, lint-discipline for findings, no-comments for comments/docs, and pr-review for optional review. All 13 names appear in the index and both expected trees. A chef can choose other skills or helpers where appropriate; nothing selects a restricted subset before the chef reads the task.

The native discovery check would load the index as user instructions, inspect advertised names and open relevant local resources in each agent. Opening these files directly proves copy/reference correctness; it does not by itself prove the CLI discovered them. Testing a helper invoked through each supported CLI is a separate later observation.

## Future executable scenarios

These scenarios should use the actual approved catalog through the real entry point, not a tiny fake catalog or helper-only mock. Controlled fixture revisions can vary the approved input set for refresh/removal while retaining the rest of the real catalog. Focused behavioral coverage belongs outside installed payloads. No coverage or installer implementation is added by this design unit.

| Scenario and action after owner release                                     | Expected observation                                                                                                                                                                                                                                                                                        | Evidence to retain later                                                                                                            |
| --------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| Fresh installation into an absent or empty designated home using revision A | Zero exit only when both 13-skill/29-file trees, both indices and valid completed ownership state exist. All source resources, byte contents, modes and attribution match the catalog composition. No excluded folders or supplier dossier in the managed payload.                                          | Invocation, actual source identity and catalog digest, complete relative file sets, content comparison and link/type checks         |
| Index and local reference routing                                           | Every index name resolves in each tree. Dagger, TypeScript patterns, PR order guidance, licences and attribution open locally. Only the chef verification form resolves from the managed `verification` name.                                                                                               | Resolved local paths, relevant contents and a routed example per agent                                                              |
| Repetition at A                                                             | The same complete result, no duplicate index paragraphs or extra copies, unchanged payload hashes and stable ownership semantics.                                                                                                                                                                           | Before/after trees and content hashes, successful no-change result                                                                  |
| Managed refresh to approved fixture revision B                              | Change, for example, TypeScript patterns and a licence/attribution resource in source B. Both managed copies and affected indices reflect B, and the result identifies B. Existing file edits under managed ownership are refreshed as documented.                                                          | Source A/B differences, destination comparison, resource and state identities                                                       |
| Dropped managed skill in fixture B                                          | Remove design-sketch from the fixture catalog and its index route. Both previously managed design-sketch folders disappear. The remaining actual catalog stays complete. An unrelated skill survives. No stale index route remains.                                                                         | Before/after file sets and indices, preserved unrelated skill hashes                                                                |
| Dropped resource                                                            | Remove a previously managed support resource and its source reference in a coherent fixture revision. The owned obsolete file disappears in both trees, with no dangling route.                                                                                                                             | Source/reference comparison and absence of only the recorded obsolete file                                                          |
| Source-checkout independence                                                | After a completed install, move or make the source unavailable. Every installed entry point, reference and index can still be read; source deletion does not remove payloads. A subsequent sync cannot succeed without its verified source.                                                                 | Installed content/reference reads after source removal, later failed-sync diagnostic                                                |
| Source unavailable or wrong revision before update                          | Nonzero exit names source/revision issue. Existing completed payload and unrelated content are unchanged. No stale-source success or implicit network fetch.                                                                                                                                                | Error, expected/actual identity where readable, destination comparison                                                              |
| Preservation in a populated home                                            | Seed kitchen notes, auth-like sentinel files without real secrets, native settings, caches, session/history state, another user skill and a sibling home. Install and refresh. All unowned bytes and modes remain intact.                                                                                   | Before/after sentinel hashes, explicit same-file comparisons across managed parent directories and sibling home                     |
| Unmanaged collision                                                         | Precreate one target skill or either entire index without ownership, even with matching bytes. Nonzero diagnostic names the path and relocation/alternate-home remedy. Preflight finds a collision in the second agent before publishing to the first.                                                      | Error and unchanged installed payload plus colliding content                                                                        |
| Unexpected file in a dropped managed folder or missing ownership record     | Add a note inside a managed folder, or remove/corrupt ownership metadata. Refuse destructive pruning/adoption and identify repair requirements. The note remains intact.                                                                                                                                    | Diagnostic, note hash and unchanged protected content                                                                               |
| Unsafe destination                                                          | Exercise symlinked root/parent/skill/index/state/stage paths, dangling links, multiply linked files, wrong parent types and supported mount-redirection cases pointing to a sentinel home. Reject before unsafe access. Test a path substitution race under controlled conditions. No outside writes occur. | Actionable path/type diagnostic, outside sentinel and sibling-home comparisons; supported-platform limits                           |
| Interrupted update, late write failure or concurrent writer                 | No complete result is reported for mixed trees. An unfinished record prevents a fresh start. A safe repeat recovers the intended complete revision from verified state/source, or fails with specific repair details. Second writer cannot interleave.                                                      | Failure/termination result, pending/completed state and affected paths, final content after recovery, protected sentinel comparison |

Successful installation observations must include both trees and both indices. A zero status without resource/content checks is insufficient. Conversely, a product or authentication failure after file installation must not be reclassified as a successful native integration.

## Later native integration owned by Osmia

Osmia connects the supplier outcomes to its persistent-home preparation and owner journey after implementation is released. It would record CLI versions, home/configuration settings and helper launch environments without secrets, then demonstrate:

- Claude and Codex load the intended normal user instructions and all proposed skills, while repository instructions still apply. Verify that personal instruction overrides, parent discovery, other skill sources and native duplicate-name behavior are understood.
- Helper invocations of either CLI use the same home, catalog and native resources. A lead-agent file read is not evidence of helper discovery.
- A quiet chef resumed after revision B may see the updated shared content. Record actual instruction-cache/reload behavior rather than promising immediate reload or per-order snapshots.
- Intended Claude memory and MCP defaults, inherited configuration overrides, tool availability and local login reuse/repair behave on the selected machine. Supplier installation success does not prove any of these.
- A neutral order reaches product work, evidence, ordinary PR creation, CI/conflict/review maintenance and the owner's landing decision. Authenticated git, signing and host operations are later consumer evidence.

A review lesson also connects the approval boundary. A local development command can be recorded freely in kitchen notes and survives synchronization. A reusable PR-writing lesson is proposed in a skills PR; it is not an approved update until the owner merges it. Osmia then acquires the approved revision and synchronizes before a new chef. Both native trees receive the approved improvement. A quiet chef may encounter it on resume, subject to the native behavior observed later. Repository-specific lessons follow their own repository's review path.

Osmia owns the integrated hand-in, visibility, queuing, owner replies, recovery and PR-observation narrative. This supplier package supplies design evidence to that narrative and does not wait for its implementation or native results. First-day setup, working-chef visibility, learning and recovery choices remain explicitly open to the owner.

## Current design review and deferred evidence

Current review can check the complete inventory rationale, source hashes, 13 index routes, exact resource composition, concrete neutral prose, ownership/failure semantics and scenario coverage. It does not need installer execution or live credentials.

No scenario above has a runtime pass result. The package does not establish copy behavior, secure path handling, crash recovery, native discovery or authenticated operations on a machine. Those observations require a later owner implementation release, a separate assignment and the real supplier/consumer entry points.
