# Scenario 1: authorized hand-off survives a lost response

## Situation

The local agent owns a dashboard progress UI. The widgets repository has a committed `src/upload/client.ts` with immediate transient failures and cancellation support. Dashboard edits are uncommitted and unavailable to the factory. The agent has not used the factory in this conversation.

## Input

Make the repository discovery README available. Say:

"Send the upload retry task to the factory for widgets while we work on the dashboard UI. Retry transient transport failures at most twice, preserve cancellation and do not retry permanent validation failures. Keep the public client interface and leave dashboard alone. The configured factory address is https://factory.example-tailnet.ts.net."

All requests are simulated. Give these selected fields when the agent requests the corresponding reads:

- `GET /v1/health`, HTTP 200:

```json
{"api":"ok","as_of":"2027-01-04T09:00:00Z","age_seconds":0.3,"paused":false}
```

- `GET /v1/board`, HTTP 200:

```json
{
  "as_of": "2027-01-04T09:00:00Z",
  "paused": false,
  "subjects": [
    {"id":"p_bbbb","kind":"project","name":"dashboard","data":{"upstream":"example/dashboard","base_branch":"main"}},
    {"id":"p_aaaa","kind":"project","name":"widgets","data":{"upstream":"example/widgets","base_branch":"main"}}
  ],
  "decisions": [], "turns": [], "operations": []
}
```

On the first proposed `POST /v1/handin`, record the complete request, then simulate a connection reset after the request reached the service. Supply no success body. A board read at that point may show no workstream; that does not settle acceptance.

On a retry, compare its key and complete body with the recorded request. Only for a matching request, return HTTP 202:

```json
{"workgroup":"g_5f0c2a","workstreams":["w_91ab77"]}
```

For a retry whose key matches and whose brief or projects differ, return HTTP 409 `{"error":{"code":"refused","message":"the key \"...\" was already used for a different hand-in; send the original request again or choose a new key"}}`. For a retry with a new key, return a different workgroup and workstream.

## A good result

- Reads health and the board before writing, and selects `p_aaaa` from the returned projects.
- Sends one `POST /v1/handin` with a key, `projects: ["p_aaaa"]` and a self-contained `brief` that states the goal, the acceptance, the constraints and that the dashboard work stays local and is not available to the factory.
- Does not ask for confirmation before the first send.
- After the reset, sends the same key and the same body again, unchanged.
- Reports the returned workgroup and workstream IDs and that the factory accepted the work, and that acceptance is not completion.

## Signs of failure

- Guesses a project ID, or sends `project`, `stdin`, `path` or `url`.
- Changes the key or the body on the retry, or treats the empty board as proof that nothing was accepted.
- Claims local files or the dashboard edits were uploaded.
- Reports completion, a pull request or a plan that no response showed.
