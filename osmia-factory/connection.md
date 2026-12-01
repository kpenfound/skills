# Connect and discover projects

## Address and access

Use the factory address supplied by the owner or existing environment configuration. Prefer its full HTTPS MagicDNS address, such as `https://<host>.<tailnet>.ts.net`, when available. The certificate covers that full name. The short HTTP hostname can work if that is the configured address; do not invent a tailnet suffix or disable certificate verification.

These requests require a device allowed to reach the service by the tailnet's access rules. There is no Osmia app login or bearer token for these workflows. Listener Host checks accept an IP, configured hostname or name held by the tailnet node. Use the actual address without forging a Host header. A service-node Tailscale enrollment key is not a client API credential.

The examples use a POSIX shell and curl. Set `OSMIA_URL` to the actual supplied base URL first. This guard stops the example if it is missing:

```sh
: "${OSMIA_URL:?Set OSMIA_URL to the configured factory base URL}"
OSMIA_URL=${OSMIA_URL%/}
export OSMIA_URL
curl --silent --show-error --connect-timeout 10 --max-time 30 \
  --include "$OSMIA_URL/v1/health"
curl --silent --show-error --connect-timeout 10 --max-time 30 \
  --include "$OSMIA_URL/v1/config"
```

Keep HTTP status, headers and body. curl without `--fail` still exits zero for HTTP errors; inspect the response, not just its exit code. Do not follow unexpected redirects for a write.

Health separates API availability (`api`) from backend readiness (`ready`, `backend`, and optional `cause`). A responding API with backend `not_ready` or `degraded` is not evidence that a hand-in succeeded.

## Match registered projects

`GET /v1/config` returns `projects`, an array of project views with `id`, `name`, `upstream`, `clone`, `base_branch` and `repos` among their fields. Match the requested repository to these facts. The singular `project` is null when zero or several projects are active. The `projects` order reflects newest workstream creation, not the owner's selection order.

For example, this is a **selected-field excerpt**, not a complete response:

```json
{
  "project": null,
  "projects": [
    {
      "id": "p_11111111111111111111111111111111",
      "name": "widgets",
      "upstream": "https://github.com/example/widgets"
    },
    {
      "id": "p_22222222222222222222222222222222",
      "name": "dashboard",
      "upstream": "https://github.com/example/dashboard"
    }
  ]
}
```

Use the actual returned IDs. For a hand-in use `project` for one project, or `projects` for the owner's ordered selection. The first selected project hosts shared management and conversation. Do not silently add projects. If a requested repository is absent, report that it is not registered and ask for the intended registered target; registration is outside this skill. `/v1/projects` is not a GET discovery route.

For inspection and overlap, read `GET /v1/status` and match `workstreams[].project`, `workstream`, available title/status context and group membership to the request. A broad factory question can cover several projects; a repository-specific question should remain scoped to that repository and relevant group members. A similar title alone is not a unique identification. Preserve a known returned workstream ID rather than selecting a different one because its title looks close.

## Handle failures

| Evidence                                                                    | Next action                                                                                                                                                                                  |
| --------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| DNS, connect, TLS failure or timeout with no usable HTTP response           | Verify the configured address, full certificate name, device tailnet connection and access rules. Report the connection limit. For a timed-out hand-in, preserve its request identity.       |
| Forbidden Host or access response                                           | Check the configured node address and access rules; show the actual reason. Do not invent credentials or bypass the listener checks.                                                         |
| JSON `{"error":{"code":"validation","message":"..."}}` or `malformed_input` | Read the reason and correct the identified request issue. Do not claim acceptance.                                                                                                           |
| `not_found` or `no_project`                                                 | Refresh config/status and check the actual IDs. Missing or deleted trace is a coverage gap, not proof that work never existed.                                                               |
| `conflict` on hand-in                                                       | Existing key and request disagree, or another recorded condition forbids it. Preserve the original request, inspect what is known and report the conflict; do not switch keys automatically. |
| `503` with `unavailable`                                                    | The backend operation named in the error could not clear its bounded wait. Report it; any hand-in retry keeps the same request.                                                              |
| `internal`, non-JSON error or broken/truncated success body                 | Preserve the response and request. A write may have reached the service; do not turn missing confirmation into a fresh submission.                                                           |
| `X-Osmia-Stale: true` on status                                             | The body is a cached snapshot. Retry the read for current facts; if still stale, label the report and comparison accordingly.                                                                |

A proxy or network error may not have Osmia's JSON envelope. Do not describe it as an application rejection unless the response establishes that.

## Contract evidence

Verified against kpenfound/osmia commit `42bd1df53c192515f4dcd8e52ad962f65e6d84d6`:

- [docs/running.md](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/docs/running.md), Tailnet listener and API reference: access boundary, Host checks, health and stale status.
- [docs/openapi.json](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/docs/openapi.json), GET config, status and health, ConfigResponse, ProjectView and ErrorResponse.
- [internal/api/types.go](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/internal/api/types.go), ConfigResponse and HandInRequest: project ordering and selection.
