# Compare proposed local work with factory scopes

This is a read-only comparison made by the agent. No API request directly compares an unsubmitted local task with factory work. Do not submit the task to obtain an overlap result.

## Establish the proposed change and inspected set

Describe the proposed behavior, affected interfaces, likely paths and constraints from the user's request and available local files. Distinguish known paths from guesses. Identify the registered project using connection setup.

Use the inspection reads from the entry point's inspection guidance:

1. Read `GET /v1/status` and identify relevant active workstreams by project and group context. Search scope, not just titles. Adjacent projects in the relevant group may share an interface.
2. Read `GET /v1/documents/{workstream}` for each relevant candidate. The result is a map of trace documents with `id`, `path`, `revision` and `content`. Inspect available handed text, spec and plan; distinguish proposed/unsealed scope from sealed scope.
3. Use `GET /v1/trace/{workstream}` for seal/spec/plan references and coverage gaps, and `GET /v1/workgroups/{id}/feed` for available shared context. Inspect additional candidates if that evidence points to them.

Record which workstreams, document revisions and relevant sections or paths were actually read. Status discovery without task documents gives limited scope coverage. A project filter, incomplete listing, failed read, missing plan, unsealed spec or stale snapshot all reduce confidence. Missing or deleted trace cannot be treated as proof of empty scope.

## Compare behavior and ownership

For each candidate, compare:

- The requested behavior and acceptance criteria with the proposed local outcome.
- Interfaces, data ownership and shared or adjacent paths.
- Dependencies or sequencing that could make separate paths interact.

Shared paths are a concrete reason to coordinate, but different paths can still implement competing behavior. Explain the actual shared concern. For example: "The local proposal and the sealed factory spec both own upload retry policy; both name src/upload/client.ts. Coordinate ownership before implementing that policy locally."

Do not infer overlap solely from a matching word, or dismiss it because titles differ. When the scope is incomplete, state a possible overlap and the missing evidence needed to narrow it.

## Use advisories as supporting evidence

A workstream's status can include `advisories[]` with `workstream`, `seal`, `other_seal`, `entities`, `subsystems`, `paths` and `message`. These advisories compare sealed factory workstreams. Name the referenced workstream and relevant paths, then compare the inspected scope with the local proposal yourself.

An empty advisories array does not show that an unsubmitted local change is independent. An advisory is a useful lead, not a complete overlap check or a merge-conflict prediction.

## Report the comparison and coverage

Name the proposed change, inspected workstreams and evidence, shared scope/paths, and missing coverage. Link returned delivery evidence when it helps identify existing work. A useful bounded conclusion is:

"No shared paths were found in the two available sealed plans I inspected. A third relevant workstream has no readable spec, so overlap with it is unknown. This does not establish that the proposed change is conflict-free."

If a scope overlaps, recommend resolving ownership or sequencing with the user. Do not exercise lifecycle controls, change factory plans, answer owner questions or begin local implementation as part of the comparison.

## Contract evidence

Verified against kpenfound/osmia commit `42bd1df53c192515f4dcd8e52ad962f65e6d84d6`:

- [docs/openapi.json](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/docs/openapi.json), read routes, OverlapAdvisory, TraceSummary and TraceDocument.
- [internal/api/types.go](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/internal/api/types.go), workstream advisories and group membership.
