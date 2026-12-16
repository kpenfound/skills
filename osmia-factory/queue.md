# Queue factory work

For inspection or a dry run, stop before sending. A proposal goes to the back of the queue for owner review. It does not create a workgroup or start work.

## Check the queue

Read `GET /v1/board`. Report `as_of`. The `queue` array lists designs in factory order, with `position` 1 first. Each item has `id`, `status` (`proposed` or `ready`), `title`, ordered `projects`, `plan` and optional `kind`. Treat null as empty. If the field is missing, check `GET /v1/openapi.json` for deployment support before proceeding. There is no `GET /v1/queue`.

Compare likely matches by reading `GET /v1/documents/{id}/brief.md` for each design. Check active workstreams for overlap too. Report existing work instead of duplicating it. If scope or project selection is unclear, ask before sending.

## Submit an authorized proposal

Use the brief preparation guidance only, not the direct hand-in request. Save the address and a UTF-8 JSON request in a fresh private directory outside the checkout. Replace the example with the actual brief and registered project IDs, primary first, without duplicates.

```json
{
  "title": "Show pending checks while a pushed commit loads",
  "projects": ["p_aaaa"],
  "brief": "A push can appear green before checks register.\n\nAcceptance: a watcher must not report success while the commit is still loading. Cover the transition from loading to completed checks."
}
```

Use a nonblank Markdown brief and a one-line title of 1 to 200 characters. The request limit is 4 MiB. Omit `kind` and `plan` for ordinary planned work. Do not send nulls, `key`, `status` or hand-in flags. The server sets `proposed`.

Run once from the request directory:

```sh
: "${OSMIA_URL:?Set OSMIA_URL to the configured factory base URL}"
curl --silent --show-error --connect-timeout 10 --max-time 30 \
  --dump-header response.headers --output response.json --write-out '%{http_code}\n' \
  --header 'Content-Type: application/json' --data-binary @proposal.json \
  "${OSMIA_URL%/}/v1/queue"
```

Check the HTTP status and response. Expect `201` with the matching queue item and `status: proposed`. Report the design ID, title, projects, status and returned position. Stop here unless the owner authorized ready status.

## Mark reviewed work ready

An explicit instruction to submit the fixes reviewed in a Xulux report authorizes ready status for those fixes unless the owner specifies otherwise. Only use the verified ID from a matching proposal response or an existing proposal the owner explicitly selected. Don't promote a possible duplicate.

```sh
: "${OSMIA_URL:?Set the factory address}" "${DESIGN_ID:?Set the verified proposal ID}"
curl --silent --show-error --connect-timeout 10 --max-time 30 \
  --request POST --dump-header ready.headers --output ready.json --write-out '%{http_code}\n' \
  "${OSMIA_URL%/}/v1/queue/$DESIGN_ID/ready"
```

Expect HTTP 200 with the same ID and `status: ready`. This preserves queue position. Do not call start. If promotion fails or is uncertain, check the board by ID and report the observed state. Never create another proposal to retry promotion.

## Recover an uncertain submission

There is no proposal retry key. After a timeout, lost response or ambiguous failure, keep the request and response, refresh the board after its snapshot advances and compare new candidates' briefs with the saved request. Report any match and the limits of the evidence. If uncertain, stop and ask the owner to reconcile before another submission. Never retry automatically or fall back to a direct hand-in.
