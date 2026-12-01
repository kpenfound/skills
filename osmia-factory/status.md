# Inspect factory work

Establish the connection and registered project before selecting a workstream. Use only GET requests. Start with the returned hand-in ID when known, or discover candidates from the listing and resolve ambiguity using project, title, status and available task documents.

## Read the relevant evidence

The address comes from connection setup. Set `OSMIA_WORKSTREAM` to the actual returned ID, which has the form `w_` plus 32 lowercase hexadecimal digits:

```sh
: "${OSMIA_URL:?Set OSMIA_URL to the configured factory base URL}"
curl --silent --show-error --max-time 30 --include \
  "${OSMIA_URL%/}/v1/status"
: "${OSMIA_WORKSTREAM:?Set OSMIA_WORKSTREAM to the selected workstream ID}"
curl --silent --show-error --max-time 30 --include \
  "${OSMIA_URL%/}/v1/status/$OSMIA_WORKSTREAM"
curl --silent --show-error --max-time 30 --include \
  "${OSMIA_URL%/}/v1/inbox"
curl --silent --show-error --max-time 30 --include \
  "${OSMIA_URL%/}/v1/trace/$OSMIA_WORKSTREAM"
curl --silent --show-error --max-time 30 --include \
  "${OSMIA_URL%/}/v1/documents/$OSMIA_WORKSTREAM"
```

The listing is an object with `workstreams`; the single-workstream endpoint returns the workstream object directly. Relevant fields include:

| Fields                                          | What they establish                                                                                                                     |
| ----------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| `project`, `workstream`, `workgroup`            | Identity and available shared context. A group has `id`, `members` and possibly `conversation`.                                         |
| `state`, `display_state`, `wait`                | Stored workflow state, derived display label and a named wait. Read them together. A wait may exist without an inbox entry.             |
| `units[].unit/state/reason`, `agents`, `status` | Unit progress, running or parked work and manager summary when present. `status` includes `goal`, `note`, `attention` and `updated_at`. |
| `open_questions`, `gates`                       | Signals of unresolved decisions; get the actual question from inbox or shared context.                                                  |
| `archived`, `trace_deleted`, `delivery_link`    | Retention limits and any retained delivery link. An archived workstream is not automatically a merged one.                              |

When `workgroup.id` is present, read its group feed, including for a single-member group. Set `OSMIA_GROUP` to that returned ID:

```sh
: "${OSMIA_GROUP:?Set OSMIA_GROUP to the returned workgroup ID}"
curl --silent --show-error --max-time 30 --include \
  "${OSMIA_URL%/}/v1/workgroups/$OSMIA_GROUP/feed"
```

The response has `workgroup`, `entries` and `members`. Shared manager conversation, statuses and actions live in `entries`; entries can include `text` or `status` and identify a member with `workstream` and `repo`. Member summaries include `state`, `display_state`, `wait`, `units` counts and `pr_link`. A multi-member `GET /v1/feed/{workstream}` contains member activity and can miss shared manager decisions. Do not conclude that no owner decision is pending from that feed alone.

Inbox returns `{"entries":[...]}`. Match entries by workstream and also by the returned workgroup ID; group-level questions can concern multiple members. Read `kind`, `question`, `blocked`, `recommendation` and available `options` as evidence. Report the question and what it blocks. Response fields that describe possible answers do not authorize using them.

## Interpret completion and delivery

Trace returns a `TraceSummary` with `complete`, `gaps`, references to `spec`, `plan`, `seal`, per-unit evidence and optional `delivery`. Its `complete` concerns trace coverage; it is not a general assertion that the feature shipped. Delivery may carry `status`, `pull_request`, `url`, `publication`, `published`, `merge` and `merged`.

Documents returns a map of trace documents, each with `id`, `path`, `revision`, `content` and record metadata. Read the returned handed document, spec and plan as needed to identify scope. Missing entries are not empty scope.

| Claim                   | Evidence needed                                                                                                                                                                                                             |
| ----------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Accepted                | Successful hand-in response and its returned state.                                                                                                                                                                         |
| Implementation underway | Current implementation/unit/agent facts, naming any wait or blocker. An old `handed` response alone is insufficient.                                                                                                        |
| PR available            | A returned PR URL/number or publication evidence. Link it; presence alone does not establish that it is still open.                                                                                                         |
| PR open or draft        | Explicit current PR status from the available evidence. If only a URL is present, say "PR linked; open/merged status unverified."                                                                                           |
| Delivered               | The stored `delivered` state describes publication/delivery. It does not prove merge.                                                                                                                                       |
| Merged                  | Explicit recorded merge evidence such as trace `delivery.merge` with `delivery.merged`, or a verified merged PR from an available read tool. Name the evidence and distinguish a recorded upstream landing from a PR merge. |

A response with `state: "delivered"`, a PR URL and no merge evidence warrants "delivered; PR linked; merge not established." Do not turn it into "merged" or use an owner-action endpoint to create the evidence.

## Report with limits

Give the project/workstream and group when relevant, current progress, blockers, pending owner questions and available PR/delivery links. Separate "nothing pending in the inspected sources" from a claim that no blockers exist. Name sources used, observation time and any old manager `updated_at` value that limits freshness.

Check status headers. If `X-Osmia-Stale: true` persists after a fresh read, label the snapshot stale. Responses across endpoints are not an atomic snapshot; disclose material discrepancies. Missing/deleted trace, `complete: false`, `gaps` or failed group reads limit what can be established. Preserve retained links when available, and state what cannot be verified. Report pending owner decisions without answering them or performing lifecycle actions.

## Contract evidence

Verified against kpenfound/osmia commit `42bd1df53c192515f4dcd8e52ad962f65e6d84d6`:

- [docs/openapi.json](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/docs/openapi.json), GET status, inbox, trace, documents and workgroup feed; WorkstreamStatus, TraceSummary, TraceDelivery, TraceDocument and WorkgroupFeedResponse.
- [internal/api/types.go](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/internal/api/types.go), WorkstreamStatus, InboxEntry and shared group fields.
- [docs/running.md](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/docs/running.md), API reference and Draft pull request and Cloud checks: group context, stale snapshots and delivered versus merged.
