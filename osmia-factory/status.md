# Inspect factory work

Establish the connection and the registered project first. Use only GET requests. Start from a returned hand-in ID when one is known, or find candidates on the board by project, name and state.

## Read the relevant evidence

```sh
: "${OSMIA_URL:?Set OSMIA_URL to the configured factory base URL}"
curl --silent --show-error --max-time 30 --include "${OSMIA_URL%/}/v1/board"
curl --silent --show-error --max-time 30 --include "${OSMIA_URL%/}/v1/inbox"
: "${OSMIA_WORKSTREAM:?Set OSMIA_WORKSTREAM to the selected workstream ID}"
curl --silent --show-error --max-time 30 --include "${OSMIA_URL%/}/v1/documents/$OSMIA_WORKSTREAM"
curl --silent --show-error --max-time 30 --include "${OSMIA_URL%/}/v1/documents/$OSMIA_WORKSTREAM/spec.md"
curl --silent --show-error --max-time 30 --include "${OSMIA_URL%/}/v1/history/$OSMIA_WORKSTREAM?limit=200"
```

For work awaiting review or start, inspect `board.queue` and follow the queue inspection guidance. A queued design has no workstream yet. Join its lists by ID:

| Question                | Where to look                                                                                                                                                                                                                                             |
| ----------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Which workstreams exist | `subjects` of kind `workstream`. `project` and `workgroup` name what each belongs to; members of one workgroup share a `workgroup` ID and one manager.                                                                                                    |
| How far along it is     | The workstream's `state`: `handed` (being drafted), `sketched`, `in-shed` (debate, or waiting for ratification), `ratified` (being sealed), `building`, `assembled` (draft pull request open, final review), `delivered` (pull request ready for review). |
| Unit progress           | `subjects` of kind `unit` with the same `workstream`. States run `planned`, `ready`, `implementing`, `checking`, `reviewing`, `approved`, `merged`. `data` holds the unit's title, task and footprint.                                                    |
| What is running         | `turns` and `operations` with that `workstream`. An operation's `error` says why its last attempt failed.                                                                                                                                                 |
| What blocks it          | `decisions` whose `subject`, `workstream` or `workgroup` matches. `answerer` says who it waits on.                                                                                                                                                        |
| What waits on the owner | `GET /v1/inbox`, the decisions with `answerer: "owner"`. Each has the `question`, `detail`, `recommendation` and `options`.                                                                                                                               |
| The pull request        | The workstream's `data.pull_request`: `number`, `url`, `ready`. `data.status` is the manager's one-line status.                                                                                                                                           |
| Dependencies            | `subjects` of kind `edge` in the workstream. `waiting` means it must merge something else first; `name` says what.                                                                                                                                        |

Documents are listed by `GET /v1/documents/{scope}` and read by path. A workstream's scope holds its `spec.md` and `plan.json` (or `climb-spec.json`); the workgroup's scope holds `brief.md`. Each response gives the `revision`.

History is paged: `GET /v1/history/{scope}?after=<seq>&limit=<n>` returns up to 200 events after the given sequence number, oldest first. Use it for what happened and when; use the board for what is true now.

## Interpret what you read

- Report the `as_of` time with any board reading. The board can be a few seconds old.
- A workstream with an open decision is blocked on whoever the decision's `answerer` is. Report the question; do not answer it. Answering is the owner's action and outside this skill.
- `delivered` means the pull request was marked ready for review. It does not mean merged. Report the pull request link and say that its merge state has to be read from GitHub.
- The factory deletes a workstream when its pull request merges or closes, or when the owner abandons it. A workstream that is missing from the board finished one of those ways; the board cannot say which. Do not report "merged" from absence. If the owner gave a pull request link earlier, that link is the evidence to check.
- `paused: true` means nothing new starts. Running work finishes.
- A unit or workstream with no turn, no operation and no decision for a while will get a `stalled` decision from the factory itself. Report what the board shows; do not diagnose beyond it.

## Report

Say what was read (board time, which workstreams, which documents and revisions), then the state, what is running, what blocks it and who it waits on, and the pull request link when there is one. State the limits: what was not read, what the board cannot establish, and anything that changed between two reads.
