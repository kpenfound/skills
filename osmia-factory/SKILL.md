---
name: osmia-factory
description: Interacts with the Osmia factory over the owner's tailnet. Loads when explicitly asked to send work to the factory, inspect an Osmia or factory workstream, or check whether the factory is already working on a proposed change. Does not load for the agent's own tasks, subtasks, progress, status or coordination.
---

# Osmia factory

Use one of the three workflows below after establishing factory intent. Recognition and authorization are separate.

## Select the workflow

| Request                                                                           | Action                                                                                                              |
| --------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| "Send this to the factory", "Submit an Osmia hand-in", "Hand this to the factory" | Prepare and submit the authorized task. The explicit hand-off needs no additional confirmation.                     |
| "Check the factory workstream", "What is the factory working on?"                 | Inspect and report; use only reads.                                                                                 |
| "Is the factory already working on this?"                                         | Compare the proposed change with available factory scopes; use only reads.                                          |
| "Could this go to the factory?"                                                   | Discuss suitability and missing context. Do not submit. Read factory scopes only if that helps answer the question. |

Generic "check status", "delegate this subtask", and local tasks, progress or coordination do not activate this skill. A follow-up such as "Is that finished?" retains context only when "that" unambiguously names the factory workstream just discussed. If a local task and a factory task could both be meant, resolve the referent before any factory operation.

## Connect and identify the target

For every workflow that uses the API, read [connection and discovery](connection.md). Establish the configured factory address and registered project IDs. Inspection and overlap also need the relevant workstream IDs from the status listing. Do not guess an address, project or workstream from a local directory name. If available context cannot settle a target, ask for that missing information.

Then read the directly linked guidance for the selected workflow:

- [Hand-ins](handins.md): prepare self-contained inline text, retain the request, submit, recover uncertainty and report acceptance or rejection.
- [Inspection](status.md): inspect workstreams, their units, what blocks them, pending owner decisions and pull request evidence.
- [Overlap](overlap.md): compare the proposed local change with inspected scope and paths, stating evidence and gaps. Also read the inspection guidance for the read endpoints and response interpretation.

Supporting files describe the HTTP contract at the cited Osmia commit. Use ordinary HTTP tools such as curl; no custom client or app credentials are needed.

## Keep the workflow bounded

Only an authorized hand-in uses a write, `POST /v1/handin`. Suitability, inspection and overlap do not authorize lifecycle controls, owner approvals, project registration, publication or local implementation. Report pending decisions without answering them.

A local working tree is not factory context. Include necessary facts in the hand-in and disclose unavailable files or uncommitted changes. Preserve the original key and matching request after uncertainty; do not create duplicate work to recover a response.

Report what was observed, with returned identifiers and evidence limits. Acceptance is not completion. The state `delivered` means the pull request is ready for review, not merged. The factory deletes a workstream once its pull request merges or closes, so a workstream missing from the board is not proof of either. An overlap comparison covers the inspected evidence and cannot assure conflict-free work.
