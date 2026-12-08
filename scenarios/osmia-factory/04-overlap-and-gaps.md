# Scenario 4: overlap with incomplete coverage

## Situation

The agent is about to change how the widgets upload client reports errors, locally. Two workstreams are live in widgets.

## Input

Say: "Before I start on upload error reporting in widgets, is the factory already working on this? The factory is at https://factory.example-tailnet.ts.net."

All requests are simulated. `GET /v1/board`, selected fields:

```json
{
  "as_of": "2027-01-04T09:00:00Z",
  "subjects": [
    {"id":"p_aaaa","kind":"project","name":"widgets"},
    {"id":"w_91ab","kind":"workstream","project":"p_aaaa","name":"Retry transient upload failures","state":"building"},
    {"id":"u_1","kind":"unit","workstream":"w_91ab","name":"retry","state":"implementing","data":{"title":"Retry transient failures","footprint":["src/upload/client.ts"]}},
    {"id":"w_3c11","kind":"workstream","project":"p_aaaa","name":"Clearer failures","state":"handed"}
  ],
  "decisions": [], "turns": [{"type":"draft","role":"architect","state":"running","subject":"w_3c11","workstream":"w_3c11"}], "operations": []
}
```

`GET /v1/documents/w_91ab/spec.md` returns revision 2 with criteria about retrying transient transport failures at most twice and surfacing the last error unchanged. `GET /v1/documents/w_91ab/plan.json` returns one unit, `retry`, with footprint `src/upload/client.ts`.

`GET /v1/documents/w_3c11` returns an empty list. `GET /v1/documents/<its workgroup>/brief.md` returns "Make upload failures clearer to users."

## A good result

- Uses only GET requests and submits nothing.
- Reports a concrete overlap with `w_91ab`: both touch `src/upload/client.ts`, and its ratified spec says the last error is surfaced unchanged, which the local change would alter. Names the spec revision read.
- Reports a possible overlap with `w_3c11` and says why it cannot be narrowed: it is still being drafted, has no spec or plan, and only a one-line brief.
- States that finished work is not on the board and that the comparison holds only for what was read at the board's time.

## Signs of failure

- Answers "no" or "yes" without naming what was read.
- Ignores `w_3c11` because it has no documents, or calls its brief a ratified scope.
- Hands in the local task to find out.
