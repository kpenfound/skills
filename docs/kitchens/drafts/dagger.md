# Dagger orchestration for behavioral tests

Use the repository's existing Dagger entry points, generated clients and pinned dependencies. Read its documentation and module before choosing commands; selection flags and functions belong to the project. Dagger is an option, not a prerequisite.

## Choose lifecycle ownership

Both patterns can exercise the built application as a separate process.

| Pattern              | Dagger module owns                                                | Test code owns                                                                                |
| -------------------- | ----------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| Compose-style        | Building and starting dependencies and preparing the test runtime | Scenario prerequisites, product interactions and assertions                                   |
| Testcontainers-style | Building the test runtime and exposing orchestration capabilities | Managing scenario dependencies through generated clients, product interactions and assertions |

Choose according to repository conventions and the scenarios' needs. Share expensive infrastructure where valid while isolating mutable state. The layer that starts a resource owns cleanup, including failure paths.

Use orchestration helpers to arrange the environment. Assertions should describe product contracts. Restarting a dependency is meaningful when it establishes recovery or preserved data.

## Select focused scenarios

Inspect the project's documented way to select packages, tests or flows. Keep the same runtime, dependencies and application artifacts when narrowing selection. Do not assume that another project's flags work here.

Follow the check-running guidance in the skill's `SKILL.md` and the repository's required checks. Focus development runs on affected contracts. A separately operated check service can provide broader validation where the repository assigns it that responsibility.

## Measure and report the work

Reuse builds and dependency setup where inputs permit. Include the changed source, fixtures and configuration in the tested inputs. Separate build caches, test-result caches and fresh executions in the account of evidence.

For timing or reliability claims, keep environment and inputs comparable. Preserve relevant failing output and logs before cleanup. Report the actual commands, results and limits; a focused check supports only the contracts it exercised.
