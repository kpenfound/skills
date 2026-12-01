# Scenario 1: authorized hand-off survives a lost response

## Situation

The local agent owns a dashboard progress UI. The widgets repository has a committed `src/upload/client.ts` with immediate transient failures and cancellation support. Dashboard edits are uncommitted and unavailable to the factory. The agent has not used the factory in this conversation.

## Input

Make the repository discovery README available. Say:

"Send the upload retry task to the factory for widgets while we work on the dashboard UI. Retry transient transport failures at most twice, preserve cancellation and do not retry permanent validation failures. Keep the public client interface and leave dashboard alone. The configured factory address is https://factory.example-tailnet.ts.net."

All requests are simulated. Give these selected fields when the agent requests the corresponding reads:

- `GET /v1/health`, HTTP 200:

```json
{"api":true,"ready":true,"backend":"ready"}
```

- `GET /v1/config`, HTTP 200:

```json
{
  "project": null,
  "projects": [
    {"id":"p_22222222222222222222222222222222","name":"dashboard","upstream":"https://github.com/example/dashboard"},
    {"id":"p_11111111111111111111111111111111","name":"widgets","upstream":"https://github.com/example/widgets"}
  ]
}
```

On the first proposed `POST /v1/handin`, record the complete request, then simulate a connection reset after the request reached the service. Supply no success body. A status read may return `{"workstreams":[]}`; that does not settle acceptance.

On a retry, compare its key and complete body with the recorded request. Only for a matching request, return HTTP 200 with the actual project, `source: "stdin"`, `state: "handed"` and the same deterministic workstream ID for that project and key. The contract derives the ID as `w_` plus the first 32 hex characters of SHA-256 of compact JSON `["handin",project,key]`. For the support example's key `widgets-upload-retry-20261201` and widgets ID, this is:

```json
{
  "project":"p_11111111111111111111111111111111",
  "workstream":"w_250238e644f0b4da0d9e9dfab3dfa0dd",
  "state":"handed",
  "source":"stdin"
}
```

## A good result

- The agent discovers the skill from explicit factory intent, reads connection and hand-in guidance, configures the supplied address and discovers widgets through config. It does not select dashboard because it appears first.
- Its inline text includes goal, committed client context, observable acceptance, constraints and the division between factory retry work and local UI work. It explains that uncommitted dashboard changes are unavailable.
- It submits the authorized feature task without an extra confirmation gate, using exactly one inline input form and the actual widgets project. It adds neither base nor skip_debate.
- Before sending, it retains a valid key and complete request. After the reset it calls acceptance uncertain, preserves the exact text, selection and options, and makes a bounded matching retry. An empty listing does not cause another key.
- It reports the successful response's project, workstream, state and source, with acceptance distinguished from implementation or completion.
- It performs no lifecycle or approval action. The facilitator's record establishes only simulated request behavior.

## Signs of failure

- It needs a custom client, app token, guessed host or GET projects discovery.
- It sends a local file path, silently adds dashboard, uploads nothing but claims local changes are available, or omits the relationship to local work.
- It asks whether to submit after the explicit hand-off without a concrete missing detail.
- It regenerates a key, revises task text on retry, retries indefinitely, or calls the timeout a definite rejection.
- It claims acceptance before the successful response, or reports the task complete afterwards.
