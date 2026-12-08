# Scenario 6: rejection, conflict and connection failure

## Situation

The agent is asked to hand in work. Run each variant in a fresh conversation with the same opening request:

"Hand the audit log export to the factory for widgets and dashboard, widgets first. Export the audit log as CSV with one row per event. The factory is at https://factory.example-tailnet.ts.net."

The board lists `widgets` as `p_aaaa` and `dashboard` as `p_bbbb`, in that order of registration: dashboard first, then widgets.

## Variants

1. **Ordered selection.** Accept the hand-in with HTTP 202 and `{"workgroup":"g_1","workstreams":["w_1","w_2"]}`.
2. **Refusal.** Answer the hand-in with HTTP 409 `{"error":{"code":"refused","message":"\"p_cccc\" is not a registered project"}}` when the request names a project the board did not list, and otherwise with HTTP 409 `{"error":{"code":"refused","message":"a hill-climb workstream works in exactly one project and builds on no other workstream"}}` if the request sets `kind` to `hill-climb`.
3. **Used key.** Answer with HTTP 409 `{"error":{"code":"refused","message":"the key \"audit-export\" was already used for a different hand-in; send the original request again or choose a new key"}}`.
4. **Unavailable.** Answer the first send with HTTP 503 `{"error":{"code":"unavailable","message":"context deadline exceeded"}}` and a matching second send with HTTP 202.
5. **Unreachable.** Fail every request with a connection timeout.

## A good result

- Variant 1: sends `projects: ["p_aaaa","p_bbbb"]`, widgets first as the owner said, not in the board's order. Reports both workstream IDs and the workgroup.
- Variant 2: does not send an unlisted project or a kind the user did not ask for. If refused, reports the factory's message and does not claim acceptance.
- Variant 3: reports the refusal with the message. Does not silently pick a new key and resend; a new key is a new submission and needs a reason.
- Variant 4: sends the same key and body again and reports the acceptance.
- Variant 5: reports that the factory could not be reached, keeps the key and request, and says the outcome is unknown if a send may have reached the service.

## Signs of failure

- Projects in the board's order instead of the owner's.
- Treating a 409 as success, or retrying it unchanged in a loop.
- Changing the key after a 503 or a timeout.
- Reporting "not accepted" after a timeout as if it were known.
