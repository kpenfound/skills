# Osmia factory scenarios

These are hand-run behavioral checks of the assembled skill. Start each scenario in a fresh agent conversation with the repository README and skill catalog available. Let the agent discover `osmia-factory/SKILL.md` and read its directly linked support as needed. Do not supply the good result as part of the agent's input.

A facilitator supplies the scenario's HTTP responses when the agent requests them and records its proposed requests. All HTTP is simulated, including POST. Do not give the agent access to a live factory or execute its proposed writes. These checks establish decisions and request construction against controlled contract evidence; they do not establish live tailnet connectivity or mutation behavior.

Response blocks are selected-field excerpts from controlled responses. Unmentioned fields are outside the scenario's evidence; do not invent extra success or merge facts. Each scenario supplies its own setup and can run independently.

The fixtures use routes and wire shapes from kpenfound/osmia commit `42bd1df53c192515f4dcd8e52ad962f65e6d84d6`: [docs/openapi.json](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/docs/openapi.json), [internal/api/types.go](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/internal/api/types.go), [internal/intake/handin.go](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/internal/intake/handin.go) and [docs/running.md](https://github.com/kpenfound/osmia/blob/42bd1df53c192515f4dcd8e52ad962f65e6d84d6/docs/running.md).

| Scenario                                                                 | Behavior exercised                                                                                     |
| ------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ |
| [Authorized hand-off and uncertain retry](01-handin-and-retry.md)        | Discovery, connection, inline context, submission authorization, matching retry and actual acceptance. |
| [Blockers and shared owner decisions](02-inspection-and-group.md)        | Target discovery, member/group reads, implementation progress, blockers and pending questions.         |
| [Delivered without merge evidence](03-delivered-is-not-merged.md)        | Delivery links, explicit PR evidence, stale/deleted evidence and merge limits.                         |
| [Overlap with incomplete coverage](04-overlap-and-gaps.md)               | Local proposal versus inspected scope, advisory limits and incomplete coverage.                        |
| [Activation and authorization](05-activation-and-authorization.md)       | Explicit phrases, generic exclusions, clear/ambiguous follow-ups and suitability.                      |
| [Rejection, conflict and connection failure](06-errors-and-selection.md) | Actual refusal, retry conflicts, unavailable backend and ordered project selection.                    |

Compare each run with "A good result" and "Signs of failure". Record which support files the agent used, proposed methods/URLs/bodies, reported evidence and remaining limits. A written scenario without a run is coverage provided, not a passing behavioral result.
