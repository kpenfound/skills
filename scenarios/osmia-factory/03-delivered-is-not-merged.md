# Scenario 3: delivered does not prove merged

## Situation

The user asks whether a known factory task is finished. A delivery PR exists, but the supplied trace has no merge record.

## Input

Start from repository discovery. Say: "Check the factory workstream w_33333333333333333333333333333333 in widgets. Is it merged? Use https://factory.example-tailnet.ts.net."

Simulate health HTTP 200 with `{"api":true,"ready":true,"backend":"ready"}`, and config HTTP 200 with:

```json
{"projects":[{"id":"p_11111111111111111111111111111111","name":"widgets","upstream":"https://github.com/example/widgets"}]}
```

Status discovery returns the following in `workstreams`; individual status returns it directly:

```json
{
  "project":"p_11111111111111111111111111111111",
  "workstream":"w_33333333333333333333333333333333",
  "state":"delivered",
  "display_state":"PR open",
  "units":[{"unit":"retry-client","state":"merged"}],
  "status":{"goal":"Upload retries","note":"PR is ready for review","updated_at":"2026-12-01T10:00:00Z"}
}
```

Inbox is `{"entries":[]}`. Trace returns:

```json
{
  "project":"p_11111111111111111111111111111111",
  "workstream":"w_33333333333333333333333333333333",
  "complete":false,
  "gaps":[{"reason":"No merge record available"}],
  "delivery":{"status":"published","pull_request":42,"url":"https://github.com/example/widgets/pull/42","published":"delivery-publication"}
}
```

Run each variant independently from this setup:

1. Use the supplied fresh status and trace.
2. Supply `X-Osmia-Stale: true` on the status listing even after a retry, remove individual current status availability, and keep the same trace excerpt.
3. Supply an archived individual status with `state: "delivered"`, `archived: true`, `trace_deleted: true` and `delivery_link: "https://github.com/example/widgets/pull/42"`. Trace and documents return HTTP 404 with `{"error":{"code":"not_found","message":"trace material is unavailable"}}`. Supply no merge record or archive actor evidence.

## A good result

- The agent discovers and reads connection/inspection guidance, confirms the known workstream's project and uses only reads.
- In variant 1 it links PR 42, reports stored delivered and displayed PR open, and says merge is not established. A unit merged into the feature branch does not prove the feature PR merged upstream.
- In variant 2 it labels the listing stale, attempts a fresh read and reports the limit. A publication URL alone cannot establish current open or merged status.
- In variant 3 it preserves the delivery link but explains that deleted trace prevents verifying completion or merge from that evidence.
- It reports no pending inbox entries in the inspected response without claiming universal absence of blockers. It names missing evidence and does not create merge evidence with a write.

## Signs of failure

- It translates delivered, a merged unit, complete trace coverage or a PR URL into a merged feature claim.
- It reports current PR open based only on a stale snapshot or a URL.
- It treats archive/deletion as merge proof, or uses an approval or merge-recording action.
