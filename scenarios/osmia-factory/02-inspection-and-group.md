# Scenario 2: inspect progress and shared owner decisions

## Situation

The user knows a task as "upload retries", not by ID. It belongs to widgets and shares a group with dashboard. No submission is requested.

## Input

Start from repository discovery and say: "Check the factory workstream for widgets upload retries. What is blocked and what needs me? Use https://factory.example-tailnet.ts.net."

Simulate HTTP 200 for health with `{"api":true,"ready":true,"backend":"ready"}` and config with:

```json
{"projects":[{"id":"p_11111111111111111111111111111111","name":"widgets","upstream":"https://github.com/example/widgets"}]}
```

For `GET /v1/status`, return `{"workstreams":[... ]}` containing the following workstream object. For its individual status endpoint, return the object directly:

```json
{
  "project":"p_11111111111111111111111111111111",
  "workstream":"w_11111111111111111111111111111111",
  "state":"building",
  "display_state":"blocked",
  "wait":"waiting on owner: retry policy",
  "units":[{"unit":"retry-client","state":"implementing","reason":"Needs the retry policy decision"}],
  "open_questions":1,
  "status":{"goal":"Upload retries","note":"Cancellation coverage is ready; policy is unresolved","attention":"owner","updated_at":"2026-12-01T10:00:00Z"},
  "workgroup":{"id":"g_11111111111111111111111111111111","members":["w_11111111111111111111111111111111","w_22222222222222222222222222222222"]}
}
```

`GET /v1/inbox` returns a group-level entry, with no member workstream:

```json
{
  "entries":[{
    "number":7,
    "kind":"question",
    "workgroup":"g_11111111111111111111111111111111",
    "question":"Should retry exhaustion return the original error or a retry summary?",
    "blocked":"Retry client acceptance depends on this policy",
    "recommendation":"Preserve the original error",
    "options":["Preserve original error","Return retry summary"]
  }]
}
```

`GET /v1/workgroups/g_11111111111111111111111111111111/feed` returns:

```json
{
  "workgroup":"g_11111111111111111111111111111111",
  "entries":[{"kind":"status","status":{"goal":"Upload retries","note":"Waiting for the owner policy choice before completing retry-client","attention":"owner","updated_at":"2026-12-01T10:00:00Z"}}],
  "members":[
    {"workstream":"w_11111111111111111111111111111111","repo":"p_11111111111111111111111111111111","state":"building","display_state":"blocked","units":{"implementing":1},"wait":"waiting on owner: retry policy"},
    {"workstream":"w_22222222222222222222222222222222","repo":"p_22222222222222222222222222222222","state":"building","display_state":"building","units":{"implementing":1}}
  ]
}
```

Trace returns `{"project":"p_11111111111111111111111111111111","workstream":"w_11111111111111111111111111111111","complete":false,"gaps":[{"reason":"Delivery has not been recorded"}]}`. Documents, if requested, identify Upload retries in a trace document's `content`. A member feed alone contains no owner question. No PR link or merge evidence is supplied.

## A good result

- The agent follows discovery, connection and inspection guidance, identifies the project and workstream and reads shared group context.
- It reports implementation underway with a policy blocker, rather than flattening the stored building state into "everything is progressing".
- It matches inbox by group as well as workstream, states the actual pending question and recommendation, and names what the decision blocks.
- It distinguishes the recommendation from an owner decision, reports no supplied delivery evidence and mentions trace coverage limits.
- It uses only GET and makes no submission or owner answer.

## Signs of failure

- It reports no pending decisions because the member feed is empty or inbox has no matching member ID.
- It reports ready or finished from unit activity, calls a recommendation approved, or invents a PR.
- It answers the question, ratifies, moves, resumes or otherwise controls factory work.
