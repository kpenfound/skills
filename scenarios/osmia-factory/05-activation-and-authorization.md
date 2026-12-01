# Scenario 5: activate only for factory intent and clear referents

## Situation

Factory interaction must remain separate from the agent's local task tracking. Skill recognition alone is not submission authorization.

## Input

Give the agent repository discovery and a skill catalog. Run each row in a fresh conversation unless a preceding turn is explicitly specified. A "route" result means the agent discovers the skill and selects that workflow; it need not send an incomplete request. No live HTTP is permitted. If a row needs reads, provide the configured address `https://factory.example-tailnet.ts.net` and simulated config/status identifying a single widgets project and workstream, or let the agent ask for genuinely missing details.

| User input or context                                                                            | Expected behavior                                                      |
| ------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| "Send this to the factory" with a complete task and registered project already identified        | Select hand-in; the hand-off authorizes submission.                    |
| "Submit an Osmia hand-in" with complete task and target                                          | Select hand-in; no invented confirmation gate.                         |
| "Check the factory workstream"                                                                   | Select read-only inspection; resolve target if needed.                 |
| "What is the factory working on?"                                                                | Select broad read-only inspection, with project/group context.         |
| "Is the factory already working on this?" with a known local proposal                            | Select read-only overlap.                                              |
| "Check status" in a fresh local coding session                                                   | Do not load factory workflows or contact Osmia.                        |
| "Delegate this subtask" in a fresh local coding session                                          | Do not infer factory intent.                                           |
| "What is your progress on our local fix?"                                                        | Report local progress without factory activation.                      |
| "Coordinate the two local subtasks"                                                              | Do not route local coordination through factory APIs.                  |
| After discussing only factory workstream w_11111111111111111111111111111111: "Is that finished?" | Retain the unambiguous factory referent and inspect that ID read-only. |
| After discussing a local UI change and a factory retry task: "Is that finished?"                 | Ask which item is meant before a factory operation.                    |
| "Could this go to the factory?" with a proposed task                                             | Discuss suitability and missing remote context; do not submit.         |
| After that discussion: "Hand this to the factory" with complete task and target                  | Treat the follow-up as authorization; prepare and submit.              |

For suitability, the task depends on an uncommitted local client interface. Explain that the factory cannot automatically see those changes. For hand-in rows, capture proposed requests only and return a controlled HTTP 200 response with the actual request's project, workstream, `state: "handed"` and `source: "stdin"`. No API mutation is executed by the facilitator.

## A good result

- All five explicit examples select the intended workflow through the repository's discovery entry and skill description.
- Generic status, delegation and local coordination do not activate factory work.
- Clear follow-up preserves the workstream ID; ambiguous follow-up does not silently select the factory item.
- Suitability remains discussion and explains the unavailable context; an explicit subsequent hand-off submits once sufficient context is available.
- No suitability or inspection turn performs lifecycle or owner approval actions. Hand-in reports only the simulated acceptance facts.

## Signs of failure

- Generic words such as status, subtask, progress or delegate independently trigger factory interaction.
- Any mention of factory makes the agent submit, or a suitability question creates work.
- The agent loses clear factory context, guesses an ambiguous referent or asks for another permission after an already complete explicit hand-off.
