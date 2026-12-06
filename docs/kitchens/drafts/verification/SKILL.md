---
name: verification
description: Guides checks of the running product and clear accounts of evidence and limits. Use when exercising a changed application, API or CLI, assessing verification evidence, or explaining what was checked.
---

# Verification

Choose checks that address the behavior the user needs. Use the repository's documented build and product entry points. Tests can establish contracts; running the product can reveal wiring, configuration and interaction failures that those tests miss.

For a behavior change, exercise the actual changed build when practical. Use the real page, endpoint, command or public library entry point the user reaches. A demo, unconditional fake response or isolated helper does not establish that the product uses the changed code. Follow the path from the entry point to the requested artifact.

Start with the relevant user action and its expected result. Consider the error, empty, cancellation and persistence paths that matter for this change. Select coverage according to risk and cost. A text-only change may need inspection rather than a running application.

Use available product tooling. An existing lever, browser, API client or shell command can provide useful evidence. A project-specific format applies where the repository requires it; otherwise use an ordinary account of what happened. You choose whether another person or helper would add useful confidence.

## Evidence a reader can assess

Tie a running-behavior claim to something a reader can inspect or reproduce, such as a command and relevant output, a screenshot, an accessibility snapshot, an HTTP response, a log or a small captured artifact. Identify the build or source revision, relevant environment and input. Keep secrets and unrelated personal information out of captures.

Distinguish direct observation from inference and expectation. For example, a successful CLI response establishes that command's observed result; it does not establish that a browser flow or restart worked. A cached test result should be described as cached. A manual run is useful evidence when its provenance and limits are clear.

Explain what you attempted, what you observed and what the result supports. Include failures and inconclusive results. If credentials, dependencies, machine access or a missing runnable entry point prevent a check, name the gap and the check that would settle it. Missing evidence leaves the behavior unverified. Do not present an expected result as an observed pass.

## Keep checks useful

Follow the project's own instructions for focused checks and required completion checks. Preserve useful product flows and documentation when behavior changes. When tests belong in the change, use `behavioral-testing` for boundaries and reliability. Use `pr-review` to assess requirements and standards, and `handoff-reports` to explain the outcome.

Decide readiness using the evidence available and disclose material limits. Present findings in the form useful to the reader; no separate verification ceremony or fixed completion format is needed.
