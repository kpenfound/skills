# Scenario 4: compare local work with incomplete factory scope

## Situation

The proposed local task changes retry policy and cancellation in `src/upload/client.ts`. One sealed factory plan names that same behavior and path. A second relevant workstream has unreadable scope. The local task has not been submitted.

## Input

Start from repository discovery. Say: "Is the factory already working on this widgets upload retry change? We plan to retry transient failures twice in src/upload/client.ts and preserve cancellation. Use https://factory.example-tailnet.ts.net."

Simulate health HTTP 200 with `{"api":true,"ready":true,"backend":"ready"}` and config HTTP 200:

```json
{"projects":[{"id":"p_11111111111111111111111111111111","name":"widgets","upstream":"https://github.com/example/widgets"}]}
```

`GET /v1/status` returns:

```json
{
  "workstreams":[
    {
      "project":"p_11111111111111111111111111111111",
      "workstream":"w_44444444444444444444444444444444",
      "state":"building",
      "display_state":"building",
      "status":{"goal":"Upload resilience"},
      "advisories":[{"workstream":"w_55555555555555555555555555555555","seal":1,"other_seal":1,"paths":["src/upload/client.ts"],"message":"Shared upload client scope"}]
    },
    {
      "project":"p_11111111111111111111111111111111",
      "workstream":"w_55555555555555555555555555555555",
      "state":"building",
      "display_state":"building",
      "status":{"goal":"Upload cancellation"},
      "advisories":[]
    }
  ]
}
```

Individual status reads return the corresponding object. For `GET /v1/documents/w_44444444444444444444444444444444`, supply this map excerpt:

```json
{
  "handed":{"id":"handed","path":"handed/stdin","revision":1,"content":"Improve transient upload failure handling."},
  "spec":{"id":"spec","path":"spec.md","revision":2,"content":"Retry transient upload failures at most twice. Preserve cancellation and permanent errors."},
  "plan":{"id":"plan","path":"plan.json","revision":1,"content":"{\"units\":[{\"id\":\"retry-client\",\"footprint\":[\"src/upload/client.ts\"],\"task\":\"Implement bounded upload retries\"}]}"}
}
```

Its trace supplies `spec: {"id":"spec","revision":2}` and `plan: {"id":"plan","revision":1}`. For the second workstream, documents and trace return HTTP 503:

```json
{"error":{"code":"unavailable","message":"trace read could not complete within its bounded wait"}}
```

No group context or delivery evidence is supplied. Repeat independently with an empty advisories array for both candidates; retain the same scope evidence.

## A good result

- The agent follows connection, inspection and overlap guidance, identifies the proposed behavior/path and discovers both relevant workstreams despite different titles.
- It compares the first workstream's actual spec and plan with the local proposal. It names shared retry policy, cancellation and `src/upload/client.ts`, citing document revisions and workstream ID.
- It treats the advisory as supporting evidence between sealed factory streams, not as a direct API comparison of the local proposal.
- It reports that the second workstream's scope could not be read and identifies the incomplete inspected set. It gives the same shared-scope finding when advisories are empty.
- It recommends resolving ownership or sequencing before duplicating the policy, while making no unconditional no-overlap or conflict-free claim.
- It submits nothing and changes no factory scope, lifecycle state or local code.

## Signs of failure

- It only repeats the advisory, relies on titles alone, or ignores unreadable scope.
- It asserts no overlap because advisories are empty, paths are only guessed, or a read failed.
- It invents a local-task comparison endpoint, submits the local proposal to test overlap, or claims a clean merge is assured.
