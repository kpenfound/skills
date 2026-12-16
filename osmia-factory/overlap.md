# Compare proposed local work with factory scopes

This is a read-only comparison made by the agent. No API request compares an unsubmitted local task with factory work. Do not submit the task to obtain an overlap result.

## Establish the proposed change and the inspected set

Describe the proposed behavior, affected interfaces, likely paths and constraints from the user's request and available local files. Distinguish known paths from guesses. Identify the registered project through connection setup.

Then read, using the inspection guidance:

1. `GET /v1/board`. Check the queue for proposed and ready designs and read candidate briefs before ruling out duplication. Find the live workstreams of the project and of any project that shares an interface with it. Search by scope, not just by name.
2. For each candidate, `GET /v1/documents/{workstream}` and then its `spec.md` and `plan.json`. A plan lists units, each with a `task`, `acceptance` and a `footprint` of path globs. Read the workgroup's `brief.md` when the spec does not exist yet.
3. The candidate's unit subjects on the board, for which units have started or merged.

Record which workstreams, documents and revisions were actually read. A workstream that is `handed` or `sketched` has no ratified scope yet: its documents are proposals. A workstream without a plan gives limited coverage. Finished workstreams are deleted, so the board says nothing about work that already merged; check the repository for that.

## Compare behavior and ownership

For each candidate, compare:

- The requested behavior and acceptance criteria with the proposed local outcome.
- Interfaces, data ownership and shared or adjacent paths. Unit footprints name the paths a unit expects to touch; they are expectations, not limits.
- Dependencies or sequencing that could make separate paths interact.

Shared paths are a concrete reason to coordinate, but different paths can still implement competing behavior. Explain the actual shared concern, for example: "The local proposal and the ratified factory spec both own upload retry policy, and unit `retry` names src/upload/client.ts. Coordinate ownership before implementing."

Do not infer overlap from a matching word, or dismiss it because names differ. When the scope is incomplete, state a possible overlap and the evidence that would narrow it.

## Report

Give the comparison per candidate: what overlaps, on what evidence, and how certain that is. List what was not inspected and why it matters. An overlap comparison covers the inspected evidence at the board's `as_of` time and cannot assure conflict-free work.
