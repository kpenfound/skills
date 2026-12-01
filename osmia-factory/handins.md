# Hand work to the factory

Use this workflow for an explicit hand-off. "Could this go to the factory?" invites discussion, not a submission. An explicit "Hand this to the factory" already authorizes the scoped submission; do not add a confirmation step. Resolve genuinely missing task or target information before sending.

## Prepare the remote task

Read the relevant local context and prepare self-contained UTF-8 task text:

- Goal and intended behavior.
- Relevant repository facts, interfaces, reproduction or examples.
- Observable acceptance criteria.
- Constraints and exclusions.
- Relationship to current local work: what the factory owns, what remains local and any dependency or shared paths.

Local paths and uncommitted changes are not automatically available on the factory machine. Put necessary facts or small excerpts inline and name the known committed baseline when relevant. If a task depends on unavailable local changes, explain that gap and supply sufficient context or resolve the dependency before submission. Do not claim a local branch, attachment or diff was uploaded. A JSON `path` names a file on the service's machine.

The API accepts exactly one of `path`, `url` or `stdin`. For remote use send the task text as the JSON string `stdin`; that field is not an instruction to read the server's terminal. Input must be nonempty UTF-8 and no more than 512 KiB.

## Retain the request before sending

Choose a key unique to this intended submission. Its grammar is 1–128 letters, digits, underscores or hyphens, starting with a letter or digit. Keep a durable local record of the key, request body and target factory address so an interrupted turn can recover them. Do not overwrite that record while the outcome is uncertain.

After connection and project discovery, adapt this ordinary feature example to the user's actual task, returned project ID and a fresh submission key. The literal example is illustrative, not a request to submit this sample task:

```sh
cat > osmia-handin-request.json <<'JSON'
{
  "key": "widgets-upload-retry-20261201",
  "project": "p_11111111111111111111111111111111",
  "kind": "feature",
  "stdin": "Goal: Retry transient upload failures in widgets.\nContext: The committed upload client is src/upload/client.ts; callers currently receive transient failures immediately.\nAcceptance: Retry transient transport failures at most twice; do not retry permanent validation failures; preserve cancellation.\nConstraints: Keep the public upload interface. Do not change dashboard.\nRelationship to local work: The local agent owns the dashboard progress UI. The factory owns upload retry behavior and its tests. No local UI edits are available to the factory; this task must work against the committed client interface."
}
JSON
```

For several explicitly selected projects, replace `project` with `"projects": ["<first-returned-id>", "<second-returned-id>"]` in the owner's chosen order. Do not send both forms. Ordinary feature work defaults to `feature`; the explicit kind above preserves that choice. Do not add `skip_debate` or `base` without relevant user intent.

Send the retained body once. This is the sole write in these workflows:

```sh
: "${OSMIA_URL:?Set OSMIA_URL to the configured factory base URL}"
curl --silent --show-error --connect-timeout 10 --max-time 30 \
  --dump-header osmia-handin-response.headers \
  --output osmia-handin-response.json --write-out '%{http_code}\n' \
  --header 'Content-Type: application/json' \
  --data-binary @osmia-handin-request.json \
  "${OSMIA_URL%/}/v1/handin"
```

Inspect the HTTP code, saved headers, body and any curl error. A curl exit code alone does not establish application success.

## Recover and report the actual result

A successful `200` response has `project`, `workstream`, `state` and `source`, with `skip_debate` only when applicable. For inline input `source` is `stdin`. A matching retry returns the same workstream, potentially with its current state. Do not manufacture member IDs or claim that the whole selected group is finished from the returned host workstream.

Example acceptance response:

```json
{
  "project": "p_11111111111111111111111111111111",
  "workstream": "w_250238e644f0b4da0d9e9dfab3dfa0dd",
  "state": "handed",
  "source": "stdin"
}
```

Report: "The factory accepted the upload retry task for project p_11111111111111111111111111111111 as w_250238e644f0b4da0d9e9dfab3dfa0dd, state handed, source stdin. Implementation is not established by this response."

For a structured `4xx` refusal, report the returned code and message and that this request was rejected. A validation error can be corrected according to its reason once the rejection is definite; retain the rejected request for diagnosis. A refusal does not prove that an earlier uncertain attempt created no work.

For `409 conflict`, the implementation rejects key reuse with changed inline text/source, kind, ordered project selection, base or debate choice. Compare with the retained original; do not change the key to evade the conflict. If intentional different work is wanted, resolve the existing submission's identity and the user's intended task first. A server message suggesting a new key does not authorize an automatic duplicate.

For timeout, reset, unreadable response, or a backend/internal error without confirmed acceptance, say "Acceptance is uncertain", retain the key and complete body, and check available read-only status evidence. Retry with the **same key and matching request** using the saved body and same address. Preserve exact inline text, project selection/order, kind and all options, including omitted options. Do not rebuild the text from memory or generate another key. Keep the original body even when retaining later response evidence.

A bounded matching retry is appropriate for a transient failure. If it remains uncertain or repeatedly fails, stop resubmitting, report the evidence and retained identity, and leave recovery possible. An empty status search does not justify a fresh key. No completion, publication or owner decision follows from submission authorization.

## Contract evidence

Verified against kpenfound/osmia commit `42bd1df53c192515f4dcd8e52ad962f65e6d84d6`:

- [docs/openapi.json](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/docs/openapi.json), POST handin, HandInRequest, HandInResponse and ErrorResponse.
- [internal/api/types.go](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/internal/api/types.go), hand-in fields, default feature kind and ordered projects.
- [internal/intake/handin.go](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/internal/intake/handin.go), HandInKey, MaxHandedBytes, Record, HandInSource and ReadHanded: validation, retry identity, conflicts and acceptance.
