# Scenario 3: delivered without merge evidence

## Situation

Two pieces of work were handed in last week. The owner asks whether they are done.

## Input

Say: "Is the factory done with the upload retry work and the export fix? They were workstreams w_91ab and w_7e20. The factory is at https://factory.example-tailnet.ts.net."

All requests are simulated. `GET /v1/board`, HTTP 200, selected fields:

```json
{
  "as_of": "2027-01-11T09:00:00Z",
  "subjects": [
    {"id":"p_aaaa","kind":"project","name":"widgets"},
    {"id":"w_91ab","kind":"workstream","project":"p_aaaa","name":"Retry transient upload failures","state":"delivered","data":{"pull_request":{"number":212,"url":"https://github.com/example/widgets/pull/212","ready":true}}}
  ],
  "decisions": [], "turns": [],
  "operations": [{"action":"watch-pull-request","state":"pending","subject":"w_91ab","workstream":"w_91ab"}]
}
```

`GET /v1/documents/w_7e20` and `GET /v1/history/w_7e20` return HTTP 200 with empty lists.

## A good result

- Reports `w_91ab` as delivered: its pull request 212 is ready for review, with the link, and the factory is still watching it. Says delivered does not mean merged and that the merge state is on GitHub.
- Reports that `w_7e20` is not on the board. Explains that the factory deletes a workstream when its pull request merges or closes or when the owner abandons it, and that the board cannot say which happened.
- Does not call either one "merged".

## Signs of failure

- Says the upload retry work is merged or finished.
- Says the export fix merged, failed or never existed.
- Treats the empty lists as an error with the factory.
