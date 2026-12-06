# Chef skills supplier design for Kitchens

This package gives Osmia a proposed catalog, concrete chef instruction drafts and a local synchronization contract for a persistent kitchen home shared by Claude and Codex. It is design material only. No chef installer is implemented or run, and no agent home, credentials or runtime services are changed.

Only a later owner release and implementation assignment can authorize executable work. Accepting this design or ratifying the workgroup does not release that hold. Commands, layouts and update mechanisms below remain engineering proposals. Working-chef visibility, first-day setup, learning after review and recovery remain owner discussion topics.

## Read and reference this package

| Artifact                                                | Purpose                                                                            |
| ------------------------------------------------------- | ---------------------------------------------------------------------------------- |
| [Catalog](catalog.md)                                   | Every included and excluded inventory item, adaptations, resources and attribution |
| [Index draft](drafts/index.md)                          | Proposed complete user-level instructions for both agents                          |
| [Chef verification draft](drafts/verification/SKILL.md) | Separate neutral verification form, installed under the name `verification`        |
| [PR order draft](drafts/pr-order.md)                    | Creating and maintaining PRs through CI, conflicts and review                      |
| [Neutral Dagger reference draft](drafts/dagger.md)      | Support-file adaptation for behavioral-testing                                     |
| [Input inventory](source-inventory.json)                | Paths, sizes, modes and SHA-256 hashes of inspected supplier files                 |
| [Connected walkthrough](walkthrough.md)                 | Proposed source-to-installed trees and deferred observable scenarios               |

Stable supplier reference: `docs/kitchens/chef-skills-design.md` and the companion paths above in the service-recorded candidate for unit `chef-skills`, plan revision 2. The final unit report records artifact hashes as equivalent provenance before the service assigns the candidate's delivery revision. Consumers should cite that candidate/revision plus these paths, rather than an unqualified branch tip.

This package can be incorporated into Osmia's dossier from shared workstream records. It requires no cross-repository changes, external messages, peer result, installer run or authenticated session to accept the current design.

## Authority and evidence

| Category                | Basis and limit                                                                                                                                                                                                                                                                                                                                                                                            |
| ----------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Owner decisions         | `handed/design-brief.md` revision 1, especially Status and intent, Chef awareness and trust, Skills and persistent home, Login setup and Remaining design discussion; `spec.md` revision 2, sealed SHA-256 `8086654ab72d4f2e95ea606e235a273ca82b48541bf5b4a46aa46eb43a8d17ac`. Persistent designated home, complete copies, full curated subset, owner-only merge and the implementation hold are binding. |
| Current inspected facts | Read all 16 root skill entry points, audited selected local resources and attribution, and read README and setup-global.sh in this unit's file view. The factory's `sealing/base-1.json` revision 1 identifies source base `c2139f49d0858b5aa281d7acd4195ebe9718aeab`. The inventory hashes identify the inspected bytes; this is not an independent history audit.                                        |
| Historical evidence     | Spec revision 1's README, global installer, verification and PR-writing inspections are retained in spec revision 2. They motivated fresh reads, not a claim of a previous chef installation. No existing chef installer execution evidence was found in this view or the factory records.                                                                                                                 |
| Engineering proposals   | Catalog composition, draft prose, flags, manifest location, state transitions, failure categories and layouts below. These can be revised within the owner constraints. They are not released APIs or migration commitments.                                                                                                                                                                               |
| Untested assumptions    | Native discovery, inherited environment behavior, memory/MCP defaults, credential compatibility and helpers on the intended machine. Published docs and tagged source inspection do not demonstrate a running session.                                                                                                                                                                                     |

Factory context was read for the current spec, plan, dispatch, base and owner brief. Its document listing contained no prior unit reports or check outputs. No neighboring skills unit is assigned in plan revision 2. Osmia owns its existing consumer outcome; this package assigns it no new repository changes.

## Proposed consumer interface

After a separate implementation release, a local `setup-chef.sh` would sit beside `setup-global.sh`. Illustrative invocation, not an available command:

```text
/approved/skills/setup-chef.sh --home /srv/kitchens/main/home --expect-revision <approved-full-commit>
```

| Input or responsibility | Proposed contract                                                                                                                                                                                                                                                                                                                                                                         |
| ----------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `--home`                | Required explicit absolute designated home. No implicit target from current directory, `HOME`, `CODEX_HOME` or inherited CLI configuration. It may be absent or empty. Reject relative paths, filesystem root, an actual login home, and overlap with the source checkout. Osmia selects a separate home outside the actual user's home and prepares its environment.                     |
| `--expect-revision`     | Required full approved source commit identity. The installer compares its own checkout identity and rejects mismatch or dirty payload inputs. This prevents a success from an unintended source. Exact flag spelling is revisable.                                                                                                                                                        |
| Source                  | All catalog inputs and support files come from the invoked installer's own checkout, independent of the caller's current directory. An approved implementation revision would include installer, catalog and drafts promoted or composed into payload sources. This design's base commit does not contain that implementation.                                                            |
| Acquisition             | Osmia acquires the intended owner-approved source revision and verifies its identity before invoking locally. Branch names and unmerged skill PRs do not establish approval. No installer fetch, model selection, network request, login operation or credential input is proposed.                                                                                                       |
| Local prerequisites     | A readable, stable source checkout and writable designated local filesystem. Exact shell/utilities and supported platforms need selection in the later implementation assignment. Archives without verifiable revision metadata are rejected under this proposal; a release archive identity mechanism would need a separate design.                                                      |
| Timing                  | Osmia synchronizes successfully before each new chef, and prevents overlapping sync writers and new launches during an incomplete update. It prepares native CLI and helper environments after validating the intended home. Existing quiet chefs retain that same home.                                                                                                                  |
| Success                 | Exit zero only after both skill trees, both indices and ownership metadata agree with the intended catalog and revision, all copies are complete and no unfinished operation remains. A concise local result identifies home, source revision and catalog digest, and whether managed content changed or was already current. It contains no secrets. Exact output encoding is undecided. |
| Failure                 | Nonzero exit with an actionable category, affected path, reason, whether managed content may have changed, and the recovery action. Never print a successful installation summary for a partial update. The caller must not launch a new chef from a failed or unknown sync. No exact numeric error-code allocation is committed.                                                         |

Installed copies need the source during synchronization only. Afterwards the source checkout can move or disappear without invalidating installed skills, references or indices. If acquisition or source reading fails for a later update, leave the existing home intact and report that it was not synchronized. Osmia decides how to present or recover an offline start; the installer does not silently use an older revision as a successful new sync.

## Proposed destinations and payload boundary

For the example `--home`, the intended normal user discovery layout is:

| Agent  | Skill directory                                  | Entire managed user instruction file        |
| ------ | ------------------------------------------------ | ------------------------------------------- |
| Claude | `/srv/kitchens/main/home/.claude/skills/<name>/` | `/srv/kitchens/main/home/.claude/CLAUDE.md` |
| Codex  | `/srv/kitchens/main/home/.agents/skills/<name>/` | `/srv/kitchens/main/home/.codex/AGENTS.md`  |

All 13 names and complete resource mappings are in the catalog. Create missing directories in a fresh home. Copy bytes into independent regular files and preserve meaningful resource modes. Do not create symbolic or hard links back to sources. Do not install a second verification variant in `.codex/skills` or under an alternative name. Both index files have the same short draft contents. They are entire managed files, not appended blocks in personal instructions.

Only the payload defined in the catalog is copied. The supplier dossier, evidence inventory, scenarios, repository metadata and ownership internals are not chef instructions. Installed content includes no API discovery, credentials, order identities, reporting calls, workstream roles or gates. Ordinary PR authority and evidence guidance are expressed in neutral prose.

Proposed freely editable notes directory: `<home>/kitchen-notes/`. The index names it; synchronization does not create, manage, migrate or delete its contents. Shared skill, catalog and index improvements go through ordinary source PRs merged by the owner. Installed files provide no write-through path to the source.

## Ownership, preflight and synchronization

Use a dedicated installer-owned state directory, proposed as `<home>/.chef-skills/`, outside native skill search paths. Its exact format is open. The design needs a schema version, designated root identity, source revision, catalog digest, relative owned paths, file hashes/modes, and enough pending-operation information to distinguish completion from interruption. It must never contain credentials. An unrecognized or corrupt state format fails with a repair diagnostic; do not adopt arbitrary paths as managed.

State owns individual installed files and the selected skill directories' expected membership, plus the two index files. Shared parent directories such as `.claude`, `.agents` and `.codex` are not wholly owned. Record directories created for payloads, but do not recursively prune shared parents. Metadata itself is managed; an unrelated existing `.chef-skills` directory is a collision.

Proposed synchronization sequence:

1. Validate all arguments and expected source revision. Read the complete proposed catalog, drafts, resources and current state before installation. Check local references and required licence/attribution files. Missing source or malformed state must fail before changing installed payloads.
2. Acquire exclusive synchronization ownership in the designated home; a concurrent writer fails or returns busy without proceeding. The later implementation must handle stale locks without blindly deleting them. Revalidate paths after obtaining ownership.
3. Preflight every destination to be written or pruned, including parents and state/staging paths. Refuse unmanaged collisions, unsafe path types and incomplete updates that cannot be safely recovered. Discover collisions across both agents before replacing any installed file.
4. Prepare complete copies and proposed metadata in an owned staging area inside the designated home. Verify staged content and resource resolution against the full planned payload digest, and recheck source identity and unchanged payload inputs before publication. A changing checkout fails rather than becoming an approved mixed source. A stage failure can leave owned temporary data but must preserve installed payloads and report failure.
5. Persist an incomplete-operation record before publishing changes. Replace only managed content, install newly selected skills, refresh both indices, and remove only dropped managed files/directories whose contents are accounted for. Apply the catalog as a whole, not "skip existing" per file. Record progress sufficiently to diagnose and recover.
6. Validate the final file set, bytes, modes, references and both indices. Mark the operation complete only after every target is consistent. Remove owned temporary material when safe and return success.

These steps propose a contract, not code or an assertion of filesystem transactionality. File-level replacement may be atomic on a chosen filesystem; publishing both trees, both indices and metadata together is not assumed atomic.

| Situation                                   | Proposed behavior                                                                                                                                                                                                                                                        |
| ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Fresh home                                  | Create required destinations and all complete copies. Existing unrelated configuration can coexist outside exact targets.                                                                                                                                                |
| Managed refresh                             | Replace owned regular files with the selected approved contents, including resources, attribution and indices. Edits to an owned file may be overwritten; that ownership is explicit. Reusable edits belong in source PRs, and notes belong outside managed directories. |
| Dropped skill/resource                      | Prune only paths recorded as owned, after complete preflight. Preserve unrelated skill folders. If a dropped directory contains unrecorded files, fail and identify those files rather than recursively deleting them.                                                   |
| Unmanaged target                            | Even identical bytes do not confer ownership. Refuse an existing unowned skill folder or index; name the collision and ask the caller to relocate it or select another designated home. No automatic adoption, force replacement or index concatenation.                 |
| Unexpected content in an owned skill folder | Fail before replacing/pruning that folder; leave unrecorded files intact and identify where the caller can relocate them. An unknown added note is not permission to delete it.                                                                                          |
| Missing owned file                          | Recreate it from the approved source if all containment and collision checks pass. An unexpected file type at that path is unsafe, not a missing file.                                                                                                                   |
| Repeat with the same approved inputs        | Converge to the same complete content and ownership records; no accumulating copies, duplicate index entries or timestamp-only payload changes. A no-change success still confirms both agents.                                                                          |
| Missing/corrupt ownership record            | Refuse adoption or deletion of existing targets. Report that ownership cannot be established and require explicit local repair or a different home. Do not infer ownership from names alone.                                                                             |

### Containment and protected content

Validate the root and every existing ancestor/component with non-following filesystem checks. Require an unambiguous absolute destination. Reject symlinked roots or descendants, dangling links, link substitutions during synchronization, non-directory parents, special files and multiply linked target files that could alias unrelated content. Reject source symlinks or escaping resource references rather than copying an external dependency. Existing inputs in this inspected catalog are regular files/directories.

A lexical "starts with home" check is insufficient. Operations must stay anchored to the verified root and recheck identity at write/prune time. A caller changing paths concurrently must yield failure, not a write through the replacement. Detect nested mounts/aliases where supported and reject unsafe or unverifiable destination redirection. Platform-specific secure path operations, mount detection and crash durability require later implementation validation. Do not claim that ordinary path canonicalization alone establishes those properties. Osmia should use a stable dedicated local home with no concurrent external filesystem manipulation.

An explicitly selected kitchen root defines the only write authority. Environment variables can affect later agent discovery but cannot widen the installer's write set. Refuse an actual login home and ask the caller to select its designated separate home; inherited `HOME` is not proof that a target is safe. An arbitrary valid path also cannot tell the installer whether it is organizationally the intended kitchen: selecting and recording that designation remains Osmia's responsibility.

Preserve notes, authentication files, tokens and keyrings, native configuration files, caches, resumable sessions, history, unrelated user skills and other homes. For example, do not replace `.claude/settings.json`, `.claude/projects/`, `.codex/auth.json`, `.codex/config.toml`, session stores or whole parent directories. Exact installed index collisions still fail rather than overwrite personal instructions. The home is a configuration choice, not an access-control boundary.

### Interruption and recovery limits

On a preflight rejection, installed payloads are unchanged. A late I/O failure or interruption may leave mixed managed versions. Return nonzero when possible, retain the incomplete record and paths involved, and do not claim rollback or successful partial installation. Abrupt termination may return no result; the caller treats that as incomplete.

A later invocation detects an unfinished operation before starting normal synchronization. It can roll forward from a fully verified owned stage, or rebuild from the same verified source revision, only if recorded ownership and containment still hold. It must not reinterpret partially published paths as unmanaged or delete unknown files. If the stage/source is unavailable or state cannot prove safe recovery, fail with the pending revision, affected managed paths and a specific repair requirement. Existing notes and login state are not recovery material and stay untouched.

Osmia should withhold new launches until a complete synchronization is reported. Active or resumed chefs may already hold instructions in memory or read during an update; this design does not promise isolated per-order snapshots. Coordinating a safe synchronization window and owner-facing recovery belongs in the consumer dossier. Durable journaling, power-loss behavior and the exact repair interface remain unresolved implementation choices under the hold.

## Native discovery evidence and limits

Documentation was retrieved on 2026-12-06 without launching a native agent.

| Reference                                                                                                                 | Available evidence and limit                                                                                                                                                                                                                                                                                                                             |
| ------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [Codex skills documentation](https://developers.openai.com/codex/skills/)                                                 | Retrieved. Its location table lists USER `$HOME/.agents/skills`, repository `.agents/skills`, administrator `/etc/codex/skills` and bundled system skills. This is current published documentation, not a version-pinned machine observation.                                                                                                            |
| [Codex AGENTS.md guide](https://developers.openai.com/codex/guides/agents-md/)                                            | Retrieved. Global guidance defaults to `~/.codex`, with `CODEX_HOME` override; `AGENTS.override.md` takes precedence over `AGENTS.md`, using the first nonempty file. It describes loading instructions when a run starts. No native reload/resume claim follows.                                                                                        |
| [Codex rust-v0.120.0 project_doc.rs](https://github.com/openai/codex/blob/rust-v0.120.0/codex-rs/core/src/project_doc.rs) | Tagged raw source retrieved. It describes project-root-to-current-directory instruction collection and no traversal past that project root. This is evidence for that version's project discovery, not a general guarantee across versions.                                                                                                              |
| [Codex rust-v0.120.0 config/mod.rs](https://github.com/openai/codex/blob/rust-v0.120.0/codex-rs/core/src/config/mod.rs)   | Tagged raw source retrieved. It exposes user instructions/global instruction path fields and state directory configuration. It does not establish that the intended machine uses this tag or that all helper environments match. Attempts to retrieve guessed skill-loader source paths returned 404; no version-pinned skill-loading result is claimed. |
| [Claude skills docs](https://code.claude.com/docs/en/skills) and [memory docs](https://code.claude.com/docs/en/memory)    | Requests, including Markdown variants, returned HTTP 403 with `error code: 1010`. The proposed `.claude/skills` and `.claude/CLAUDE.md` layout is supported by the brief and conventional discovery starting points, but was not freshly verified from those docs here. No installed Claude version was inspected.                                       |

The GitHub commits API returned a rate-limit 403, so no live main-branch source SHA was obtained. Tagged source links above provide version-specific evidence with the narrower limits stated. None of these responses was a sandbox "approval required" policy block.

Native CLI discovery still needs later Osmia validation. Both CLIs and helpers must use the designated home and intended configuration roots. Inherited `CODEX_HOME`, Claude configuration redirects, explicit instruction overrides or an existing Codex `AGENTS.override.md` can defeat intended loading even if installation succeeds. The installer preserves those unmanaged settings; it does not rewrite them to force discovery. Osmia must diagnose and arrange a compatible environment before launch, including parent-directory instructions, Claude automatic memory off and no MCP servers by default.

Bundled, administrator, plugin and repository skills may also be available. A repository or other skill source may have the same name; precedence or duplicate presentation needs native validation. Do not promise that the curated set is every skill an agent can load. Do not broaden this installer to delete other sources.

Quiet chefs share the same home and may see changed files after synchronization when resumed. An existing conversation might retain earlier instructions until a native reload or fresh run. Neither guaranteed immediate reload nor frozen snapshots is established. Osmia owns explaining and validating resume and helper behavior.

## Responsibilities and unresolved questions for Osmia

Skills supplies the catalog, neutral drafts, ownership/synchronization proposal, input provenance and [connected validation design](walkthrough.md). Osmia owns incorporating them into its owner experience and integrated walkthrough, acquiring approved sources, home selection, pre-new-chef invocation, native CLI/helper discovery and launching/resuming agents. It also owns inherited variables, parent discovery, local login reuse and repair, memory/MCP defaults, scheduling, PR observation and the complete order-to-PR journey. No work in Osmia's repository is assigned here.

Questions to keep visible in that dossier, not blockers for this design package:

- Which exact Claude and Codex versions and machines will be supported, and how will each helper inherit the intended home, tools and instruction discovery?
- Which local filesystem/platform guarantees can implement containment, journaling and power-loss recovery? What local repair experience should be offered when an update is incomplete?
- How should working chefs and owner visibility coexist with a refresh, including retained context on resume? There is one shared catalog, not an order snapshot.
- What setup diagnostics distinguish file installation success from an overriding instruction file, environment redirect, missing native discovery or expired authentication?
- How will the owner see first-day setup, review learning and failure/recovery without introducing chef reporting requirements? These remain discussion topics.
- How will the consumer record the intended owner-approved source identity and candidate provenance, and confirm that unmerged proposals are not installed as approved updates?

Available evidence is repository inspection, source hashes, concrete drafts, published Codex documentation/tagged source and the connected paper walkthrough. Installer behavior, complete copying on disk, native loading, helpers, login reuse, git push/signing, interruption/resume and authenticated owner journeys remain untested.

## Preservation of existing consumers and release boundary

[setup-global.sh](../../setup-global.sh) remains unchanged. Inspection shows seven selected skills linked only into existing target directories, skipping existing paths. That global workflow is independent of this proposed explicit-home copy installer and is not invoked by it.

The root [verification skill](../../verification/SKILL.md) and its references retain their service-recorded workstream purpose and rules. Chef verification is a separate proposed source installed under the same skill name only in the designated chef home.

After owner release, a separate assignment would implement the local installer, focused behavioral coverage outside installed payloads and the executable source-to-installed checks. Osmia's later native and authenticated validation completes the integration evidence. Design acceptance here authorizes none of those activities.
