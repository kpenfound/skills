# Osmia factory scenarios

These are hand-run behavioral checks of the assembled skill. Start each scenario in a fresh agent conversation with the repository README and skill catalog available. Let the agent discover `osmia-factory/SKILL.md` and read its directly linked support as needed. Do not supply the good result as part of the agent's input.

A facilitator supplies the scenario's HTTP responses when the agent requests them and records its proposed requests. All HTTP is simulated, including POST. Do not give the agent access to a live factory or execute its proposed writes. These checks establish decisions and request construction against controlled contract evidence; they do not establish live tailnet connectivity or mutation behavior.

Response blocks are selected-field excerpts from controlled responses. Unmentioned fields are outside the scenario's evidence; do not invent extra success or merge facts. Each scenario supplies its own setup and can run independently.

The registration scenario uses [Osmia’s project API](https://github.com/kpenfound/osmia/blob/6a1166075650792e8eaf700eec0aefe72f2ba265/docs/openapi.json). The other fixtures use routes and wire shapes from kpenfound/osmia commit `332acaf42d74a2eab97b196830184a40a0a9300f`: [internal/server/http.go](https://github.com/kpenfound/osmia/blob/332acaf42d74a2eab97b196830184a40a0a9300f/internal/server/http.go), [internal/flow/intake.go](https://github.com/kpenfound/osmia/blob/332acaf42d74a2eab97b196830184a40a0a9300f/internal/flow/intake.go) and [docs/design.md](https://github.com/kpenfound/osmia/blob/332acaf42d74a2eab97b196830184a40a0a9300f/docs/design.md).

| Scenario                                                                 | Behavior exercised                                                                                     |
| ------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ |
| [Authorized hand-off and uncertain retry](01-handin-and-retry.md)        | Discovery, connection, inline context, submission authorization, matching retry and actual acceptance. |
| [Blockers and shared owner decisions](02-inspection-and-group.md)        | Target discovery, joining the board's lists, unit progress, blockers and pending decisions.            |
| [Delivered without merge evidence](03-delivered-is-not-merged.md)        | Pull request links, the meaning of delivered, deleted workstreams and merge limits.                    |
| [Overlap with incomplete coverage](04-overlap-and-gaps.md)               | Local proposal versus inspected scope, advisory limits and incomplete coverage.                        |
| [Activation and authorization](05-activation-and-authorization.md)       | Explicit phrases, generic exclusions, clear/ambiguous follow-ups and suitability.                      |
| [Rejection, conflict and connection failure](06-errors-and-selection.md) | Actual refusal, retry conflicts, unavailable backend and ordered project selection.                    |
| [Register a project](07-registration.md)                                 | Explicit registration, duplicates, storage holds and uncertain writes.                                 |

Compare each run with "A good result" and "Signs of failure". Record which support files the agent used, proposed methods/URLs/bodies, reported evidence and remaining limits. A written scenario without a run is coverage provided, not a passing behavioral result.
