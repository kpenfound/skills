# Connect and discover projects

## Address and access

Use the factory address supplied by the owner or existing environment configuration. Prefer its full HTTPS MagicDNS address, such as `https://<host>.<tailnet>.ts.net`, when available. The certificate covers that full name. The short HTTP hostname can work if that is the configured address; do not invent a tailnet suffix or disable certificate verification.

These requests require a device the tailnet's access rules allow to reach the service. There is no Osmia login or bearer token. A service-node Tailscale enrollment key is not a client API credential.

The examples use a POSIX shell and curl. Set `OSMIA_URL` to the supplied base URL first:

```sh
: "${OSMIA_URL:?Set OSMIA_URL to the configured factory base URL}"
OSMIA_URL=${OSMIA_URL%/}
export OSMIA_URL
curl --silent --show-error --connect-timeout 10 --max-time 30 \
  --include "$OSMIA_URL/v1/health"
curl --silent --show-error --connect-timeout 10 --max-time 30 \
  --include "$OSMIA_URL/v1/board"
```

Keep the HTTP status, headers and body. curl without `--fail` still exits zero for HTTP errors; inspect the response, not just the exit code.

Health answers `{"api":"ok","as_of":"...","age_seconds":0.4,"paused":false}`. `as_of` is when the factory's view of its own state was last rebuilt. A responding API is not evidence that a hand-in succeeded, and `paused: true` means accepted work will not start until the owner resumes the factory.

## The board

`GET /v1/board` is the one read of current state. It returns `as_of`, `paused` and five lists:

| List         | Holds                                                                                                                                                                                                                    |
| ------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `queue`      | Designs in factory order, front first.                                                                                                                                                                                   |
| `subjects`   | Everything with a state. Each has `id`, `kind`, `name`, `state`, `project`, `workgroup`, `workstream` and `data`. Kinds include `project`, `workgroup`, `workstream`, `unit`, `revision`, `rebase`, `edge` and `design`. |
| `decisions`  | Open decisions. Each has `id`, `kind`, `subject`, `workstream`, `workgroup`, `answerer` (`jev`, `manager` or `owner`), `question`, `detail`, `recommendation` and `options`.                                             |
| `turns`      | Agent sessions that are queued or running, with `type`, `role`, `state`, `subject` and `workstream`.                                                                                                                     |
| `operations` | Service work that is pending or running, with `action`, `state`, `subject`, `workstream` and `error`.                                                                                                                    |

The board holds live work only. A workstream whose pull request merged or closed, or that the owner abandoned, is deleted and no longer appears.

## Match registered projects

Projects are the subjects of kind `project`. Each has an `id` of the form `p_...`, a `name`, and `data.upstream` (`owner/repo`), `data.base_branch` and optional `data.fork` (delivery repository). Match the requested repository to these facts and use the returned ID.

Selected-field excerpt, not a complete response:

```json
{
  "as_of": "2027-01-04T09:00:00Z",
  "subjects": [
    {
      "id": "p_aaaa",
      "kind": "project",
      "name": "widgets",
      "data": { "upstream": "example/widgets", "base_branch": "main" }
    },
    {
      "id": "p_bbbb",
      "kind": "project",
      "name": "dashboard",
      "data": { "upstream": "example/dashboard", "base_branch": "main" }
    }
  ]
}
```

Osmia manages its own Git repositories. When present, `data.storage.state` is `managed`, `upgrading` or `needs_repair`. The latter two hold Git work. Report the storage message and any repair decision ID without attempting repair. A held project is still registered.

If a project is absent, report that and ask for the intended registered target unless the owner explicitly requests registration.

## Register a project

1. Establish the GitHub upstream as `owner/repository`. Use the repository name as the project name unless the owner specifies another. Use the requested base branch or look up the repository's default branch with `gh repo view OWNER/REPOSITORY --json defaultBranchRef --jq .defaultBranchRef.name`. Ask if the branch cannot be established. Include a delivery `fork` only when requested, also as `owner/repository`.
2. Check the board by both project name and upstream. An existing match needs no POST: report its ID and settings. If the name belongs to another upstream, the upstream has another name, multiple projects match or requested settings differ, report the matches and ask how to proceed. Do not change settings or create a second registration implicitly.
3. For an absent project, check the deployed `GET /v1/openapi.json` if unsure of the contract. If it requires a checkout, stop and report the incompatibility. Send one request with the settled values. Omit `clone`, storage status and credentials. Let Osmia assign the ID. Example:

```sh
curl --silent --show-error --max-time 30 --include \
  --json '{"name":"widgets","upstream":"acme/widgets","base_branch":"main"}' \
  "${OSMIA_URL%/}/v1/projects"
```

HTTP 201 returns the project subject. Verify its ID, name, upstream, base branch and any requested fork against a fresh board. Report the ID, settings, storage status and board time. Registration does not prove Git access or successful checks.

If the response is lost, a conflict is returned or the board disagrees, read the board again and compare the same fields. Report what is registered and any uncertainty about the write. Do not automatically retry: registration has no retry key and the board may lag.

## Handle failures

Errors are JSON: `{"error":{"code":"...","message":"..."}}`.

| Evidence                                                          | Next action                                                                                                                                                                            |
| ----------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| DNS, connect, TLS failure or timeout with no usable HTTP response | Verify the configured address, the certificate name, the device's tailnet connection and access rules. Report the connection limit. For a timed-out hand-in, keep its request and key. |
| `malformed_input` (400)                                           | Read the message and correct the request. Do not claim acceptance.                                                                                                                     |
| `refused` (409)                                                   | The factory understood the request and will not do it; the message says why. Report it. Do not retry unchanged.                                                                        |
| `not_found` (404)                                                 | Read the board again and check the IDs. A missing workstream may have been deleted after it finished.                                                                                  |
| `unavailable` (503)                                               | The factory could not accept the write in time. For a hand-in, send the same request with the same key again.                                                                          |

The routes and shapes here are those of kpenfound/osmia commit `6a1166075650792e8eaf700eec0aefe72f2ba265`: [OpenAPI](https://github.com/kpenfound/osmia/blob/6a1166075650792e8eaf700eec0aefe72f2ba265/docs/openapi.json). Check `GET /v1/openapi.json` for the deployed contract if uncertain.
