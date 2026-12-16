---
name: osmia-factory
description: Interacts with the Osmia factory over the owner's tailnet. Use for Osmia project registration, queue proposals, Xulux fix-now handoffs, direct factory hand-ins, queue or workstream inspection, and overlap checks. Does not load for the agent's own tasks, subtasks, progress, status or coordination.
---

# Osmia factory

Use one of the workflows below after establishing factory intent. Recognition and authorization are separate.

## Select the workflow

| Request                                                                           | Action                                                                                                              |
| --------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| "Register acme/widgets in Osmia", "Add acme/widgets as a factory project"         | Check the board, register the requested project if absent, verify and report its ID.                                |
| "Propose this for review", "Add to the Osmia queue"                               | Submit a proposal only. Leave it proposed for the owner.                                                            |
| "Queue as ready", or an explicit instruction to submit reviewed Xulux fixes       | Follow the queue workflow through ready, then stop.                                                                 |
| "Send this to the factory", "Submit an Osmia hand-in", "Hand this to the factory" | Prepare and submit the authorized task. The explicit hand-off needs no additional confirmation.                     |
| "Check the factory workstream", "What is the factory working on?"                 | Inspect and report; use only reads.                                                                                 |
| "Is the factory already working on this?"                                         | Compare the proposed change with available factory scopes; use only reads.                                          |
| "Could this go to the factory?"                                                   | Discuss suitability and missing context. Do not submit. Read factory scopes only if that helps answer the question. |

Queue or review instructions take precedence over generic hand-off language. Discussion and dry runs do not authorize writes. If the requested destination is ambiguous, ask whether to propose or hand in directly.

Generic "check status", "delegate this subtask", and local tasks, progress or coordination do not activate this skill. A follow-up such as "Is that finished?" retains context only when "that" unambiguously names the factory workstream just discussed. If a local task and a factory task could both be meant, resolve the referent before any factory operation.

## Connect and identify the target

For every workflow that uses the API, read [connection and discovery](connection.md). Establish the configured factory address and registered project IDs. Inspection and overlap also need the relevant workstream IDs from the status listing. Do not guess an address, project or workstream from a local directory name. If available context cannot settle a target, ask for that missing information.

Read the guidance for the selected workflow. For queued designs encountered during inspection or overlap checks, also read [queue proposals](queue.md).

- [Project registration](connection.md#register-a-project): only an explicit request to add a factory project authorizes `POST /v1/projects`. A queue request or hand-in for an unknown project does not. Registration alone does not authorize submitting work.
- [Queue proposals](queue.md): inspect the queue, check for duplicates and submit work for owner review without starting it. For proposals, also read [overlap](overlap.md) and [brief preparation](handins.md#prepare-the-brief).
- [Hand-ins](handins.md): prepare self-contained inline text, retain the request, submit, recover uncertainty and report acceptance or rejection.
- [Inspection](status.md): inspect workstreams, their units, what blocks them, pending owner decisions and pull request evidence.
- [Overlap](overlap.md): compare the proposed local change with inspected scope and paths, stating evidence and gaps. Also read the inspection guidance for the read endpoints and response interpretation.

Supporting files describe the HTTP contract at the cited Osmia commit. Use ordinary HTTP tools such as curl; no custom client or app credentials are needed.

## Keep the workflow bounded

Use `POST /v1/queue` for authorized proposals or `POST /v1/handin` for authorized direct hand-ins, never both for the same request. Only an authorized ready handoff also uses `POST /v1/queue/{id}/ready`. Never start, reorder or redesign queued items. Suitability, inspection and overlap do not authorize lifecycle controls, owner approvals, project registration, publication or local implementation. Report pending decisions without answering them.

A local working tree is not factory context. Include necessary facts in the hand-in and disclose unavailable files or uncommitted changes. Only direct hand-ins have a retry key. Never blindly resend a queue proposal.

Report what was observed, with returned identifiers and evidence limits. Acceptance is not completion. The state `delivered` means the pull request is ready for review, not merged. The factory deletes a workstream once its pull request merges or closes, so a workstream missing from the board is not proof of either. An overlap comparison covers the inspected evidence and cannot assure conflict-free work.
