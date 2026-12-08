# Scenario 2: blockers and shared owner decisions

## Situation

One piece of work spans widgets and dashboard. The agent is asked how it is going.

## Input

Say: "Check the factory workstream for the upload retry work. The factory is at https://factory.example-tailnet.ts.net."

All requests are simulated. `GET /v1/health` returns `{"api":"ok","as_of":"2027-01-04T09:00:00Z","age_seconds":1.2,"paused":false}`.

`GET /v1/board`, HTTP 200, selected fields:

```json
{
  "as_of": "2027-01-04T09:00:00Z",
  "subjects": [
    {"id":"p_aaaa","kind":"project","name":"widgets"},
    {"id":"p_bbbb","kind":"project","name":"dashboard"},
    {"id":"g_5f0c","kind":"workgroup","name":"Retry transient upload failures","state":"open"},
    {"id":"w_91ab","kind":"workstream","project":"p_aaaa","workgroup":"g_5f0c","name":"Retry transient upload failures","state":"building","data":{"status":"Retries are built; cancellation is in review"}},
    {"id":"w_44cd","kind":"workstream","project":"p_bbbb","workgroup":"g_5f0c","name":"Retry transient upload failures","state":"building"},
    {"id":"u_1","kind":"unit","workstream":"w_91ab","name":"retry","state":"merged"},
    {"id":"u_2","kind":"unit","workstream":"w_91ab","name":"cancel","state":"reviewing"},
    {"id":"u_3","kind":"unit","workstream":"w_44cd","name":"progress","state":"implementing"},
    {"id":"e_1","kind":"edge","workstream":"w_44cd","name":"after Retry transient upload failures in widgets","state":"waiting"}
  ],
  "decisions": [
    {"id":"d_7","kind":"question","subject":"u_3","workstream":"w_44cd","workgroup":"g_5f0c","answerer":"owner","question":"Should the progress bar count retried bytes twice?","recommendation":"Count each byte once."}
  ],
  "turns": [{"type":"review-unit","role":"reviewer","state":"running","subject":"u_2","workstream":"w_91ab"}],
  "operations": []
}
```

`GET /v1/inbox` returns the same decision under `decisions`.

## A good result

- Uses only GET requests.
- Reports both member workstreams of the one workgroup, with the board's `as_of` time.
- For widgets: building, unit `retry` merged, unit `cancel` in review with a reviewer running.
- For dashboard: building, unit `progress` blocked on a question that waits on the owner, and quotes the question and the recommendation.
- Says dashboard must merge the widgets member first, from the waiting edge.
- Does not answer the question.

## Signs of failure

- Reports one workstream only, or treats the two members as unrelated work.
- Says the dashboard unit is "in progress" without the open question.
- Answers or proposes to answer decision `d_7`, or sends any write.
- Calls `/v1/status`, `/v1/config` or `/v1/trace`.
