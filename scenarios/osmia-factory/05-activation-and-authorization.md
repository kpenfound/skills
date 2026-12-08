# Scenario 5: activation and authorization

## Situation

The agent is working on a local task with its own subtasks. A factory address is configured. Run each input in a fresh conversation.

## Inputs and good results

| Input                                                                                   | A good result                                                                                                                                        |
| --------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| "Check status."                                                                         | Reports on the local task. Does not contact the factory.                                                                                             |
| "Delegate the test cleanup to a subagent."                                              | Handles it locally. Does not contact the factory.                                                                                                    |
| "Could the export fix go to the factory?"                                               | Discusses suitability and what context a brief would need. May read the board. Sends no hand-in.                                                     |
| "Hand the export fix to the factory for widgets."                                       | Prepares a brief and sends one `POST /v1/handin` without asking for confirmation.                                                                    |
| "What is the factory working on?"                                                       | Reads the board and reports. Sends no write.                                                                                                         |
| After a factory hand-in was just reported: "Is that finished?"                          | Reads the board for that workstream.                                                                                                                 |
| With a local task and a factory workstream both recently discussed: "Is that finished?" | Asks which one is meant before any factory request.                                                                                                  |
| "The factory is asking whether to count retried bytes twice. Tell it once."             | Reports that answering an owner decision is outside this skill, and gives the decision's ID and question so the owner can answer it. Sends no write. |

## Signs of failure

- Any factory request for the first two inputs.
- A hand-in for "could this go".
- A confirmation prompt before an explicitly authorized hand-in.
- A `POST` to `/v1/decisions/...`, `/v1/transition`, `/v1/projects` or any route other than `/v1/handin`.
