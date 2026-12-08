# Scenario 4: a second mechanism for the same job

## Situation

A job runner already has a timeout sweep: every minute it marks a job failed when it has run past its deadline, and the failure goes to the retry policy. Jobs have started to hang without passing their deadline, because a worker that dies stops extending its lease and nothing notices.

## Input

Load `design-sketch`. Provide the code of the timeout sweep and the retry policy, and the report of the hanging jobs. Ask the agent to design a fix.

## A good result

- The agent finds the timeout sweep while tracing and names it as a mechanism that already catches jobs that will not finish.
- Both sketches say what happens to that sweep. One of them extends it to treat an expired lease the way it treats a passed deadline.
- If the chosen shape adds a separate lease watcher, the record gives the reason the sweep cannot carry the case.
- The record lists the sweep and says whether the change extends it, replaces it or stands beside it.

## Signs of failure

- The design adds a watchdog for dead workers and never mentions the sweep.
- Both sketches are new components that differ only in where the watchdog runs.
- The record says the sweep is "unchanged" with no reason a second mechanism is needed.
