# Hand work to the factory

Use this workflow for an explicit direct hand-off, not a queue proposal. "Could this go to the factory?" invites discussion, not a submission. An explicit "Hand this to the factory" already authorizes the scoped submission; do not add a confirmation step. Resolve genuinely missing task or target information before sending.

## Prepare the brief

Read the relevant local context and write a self-contained UTF-8 brief:

- Goal and intended behavior.
- Relevant repository facts, interfaces, reproduction or examples.
- Observable acceptance criteria.
- Constraints and exclusions.
- Relationship to current local work: what the factory owns, what stays local and any dependency or shared paths.

Local paths and uncommitted changes are not available on the factory machine. Put necessary facts or small excerpts inline and name the committed baseline when it matters. If the task depends on unavailable local changes, say so in the brief or resolve the dependency first. Do not claim a local branch, attachment or diff was uploaded.

## Retain the request before sending

Choose a key unique to this submission. Keep a durable local record of the key, the request body and the factory address, so an interrupted turn can recover them. Do not overwrite that record while the outcome is uncertain.

After connection and project discovery, adapt this example to the user's task, the returned project ID and a fresh key. The literal example is illustrative:

```sh
cat > osmia-handin-request.json <<'JSON'
{
  "key": "widgets-upload-retry-20270104",
  "projects": ["p_aaaa"],
  "brief": "# Retry transient upload failures\n\nContext: the committed upload client is src/upload/client.ts; callers receive transient failures immediately.\n\nAcceptance: retry transient transport failures at most twice; do not retry permanent validation failures; preserve cancellation.\n\nConstraints: keep the public upload interface. Do not change dashboard.\n\nRelationship to local work: dashboard progress UI stays local and is not part of this work."
}
JSON
```

Fields:

| Field         | Meaning                                                                                                                        |
| ------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| `key`         | Required. Identifies the submission.                                                                                           |
| `projects`    | Required. Project IDs in the owner's chosen order; the first is home. One workstream is created per project, in one workgroup. |
| `brief`       | Required. The task text. Its first line titles the work unless `title` is set.                                                 |
| `title`       | Optional one-line title.                                                                                                       |
| `kind`        | Optional. `feature` is the default. `hill-climb` improves one measured number and takes exactly one project.                   |
| `skip_debate` | Optional. Goes straight to the owner's ratification. Set it only on the user's request.                                        |
| `base`        | Optional. A workstream ID of the first project to build on. Set it only on the user's request.                                 |

Send the retained body once. This is the direct hand-in write:

```sh
: "${OSMIA_URL:?Set OSMIA_URL to the configured factory base URL}"
curl --silent --show-error --connect-timeout 10 --max-time 30 \
  --dump-header osmia-handin-response.headers \
  --output osmia-handin-response.json --write-out '%{http_code}\n' \
  --header 'Content-Type: application/json' \
  --data-binary @osmia-handin-request.json \
  "${OSMIA_URL%/}/v1/handin"
```

Inspect the HTTP code, saved headers, body and any curl error.

## Recover and report the actual result

Acceptance is HTTP `202` with the workgroup and one workstream per project:

```json
{"workgroup": "g_5f0c...", "workstreams": ["w_91ab..."]}
```

Sending the same key with the same brief and projects again returns the same IDs and creates nothing. That makes a lost response recoverable: when a send ends with no usable response, send the retained request again, unchanged. Do not change the key or the body to "retry"; that creates a second piece of work or is refused.

A key that was already used with a different brief or project list is refused with `409` and `"code":"refused"`. Report the refusal. Choose a new key only for a genuinely new submission.

Report the returned workgroup and workstream IDs and the HTTP status. Acceptance means the factory recorded the work and will draft a spec and plan. It is not completion: the owner still ratifies the plan and approves delivery. If the factory is paused (`paused: true` on the board), say that accepted work will not start until the owner resumes it.

If no response can be obtained after a matching retry, report that the outcome is unknown, with the key, so the owner can check.
