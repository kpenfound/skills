---
name: codebase-consolidation
description: Audits a repository or subsystem for parallel implementations, scattered decisions, redundant state and low-value tests. Produces a consolidation plan and carries out approved refactors. Use for broad simplification, duplication audits or cleanup after many independent contributions, not routine local edits.
---

# Codebase consolidation

Ask of each feature: **Why does this exist separately from the thing that already does most of it?** A good answer names a requirement that would break if the two shared an implementation. Find that requirement or show how the feature fits into an existing path.

Start with a read-only audit. Return the plan and stop for review. If the user supplies an approved plan, verify its assumptions against the checkout and work on the approved items only.

## Map the system by responsibility

Read the repository instructions, product requirements and design. Establish the scope, public contracts, compatibility obligations and permitted checks. Distinguish what the product promises from what the implementation happens to do. Surface conflicts rather than deciding product policy in a refactor.

Pick representative operations that cross boundaries. Trace each from the caller through decisions and state changes to the result a user or external system observes. Follow at least one failure or retry where relevant. Look for other ways to produce the same result: a command, an API, a background job, a repair tool or a migration.

For each operation, record:

- Which entry points reach it and which bypass it?
- Who decides whether it may happen? Who performs it?
- Which facts does it read and write? After a restart or disagreement, which copy wins?
- What must happen exactly once, and what may be repeated?
- Which tests would notice a wrong result?

Keep this map in working notes. Use it to direct searches beyond package names. Start at a shared effect such as a table write or outbound call and trace callers backward. Two features can use entirely different vocabulary for the same job.

## Audit across boundaries

For a large project, split investigation by concern rather than directory. If using multiple reviewers, give them the same scope and have them return evidence, not independent patches. Reconcile their findings against the operation map before proposing changes.

| Concern        | What to trace                                                                                                                                                                              |
| -------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Decisions      | Pick a rule that could plausibly change. Find every place that would need the same edit, including default values and exceptional paths.                                                   |
| State          | Follow each copy from creation through refresh, failure and recovery. Distinguish derived views from competing authorities.                                                                |
| Control flow   | Compare normal, bulk, retry and recovery paths step by step. Mark where they diverge and whether they rejoin.                                                                              |
| Infrastructure | Look for features with their own scheduler, parser, storage, validation or delivery machinery. Find the closest existing mechanism.                                                        |
| Indirection    | Follow a change through wrappers, conversions and configuration. Identify which layers enforce a contract and which merely forward it.                                                     |
| Deletion       | Trace obsolete paths, dependencies, flags and fixtures to their last consumers. Check external callers, dynamic registration, stored data and supported upgrades before calling code dead. |
| Tests          | Group tests by the defect they catch, even when the tests live in different suites.                                                                                                        |

Treat search matches and size rankings as leads. Verify them by reading callers and comparing behavior. Generated output can dominate line counts; investigate the generator or its inputs instead.

## Test each proposed consolidation

Imagine implementing the current requirements together. Which decisions would you make once? Compare that answer with the actual paths. Use `simple-code` for local design choices.

For each candidate, name the closest existing owner. Try routing one caller through it on paper. List what the caller would still need to do, which differences are intentional and what could disappear once all callers move. Compare errors, ordering, permissions, transactions, side effects and retry behavior where they matter.

For example, a scheduled export and a manual export may both select records, format rows and deliver a file. A shared query alone does little if each path still decides which records are eligible. Find where eligibility belongs. Keep delivery retries separate if manual callers must get an immediate error. If scheduled exports promise a historical snapshot and manual exports promise live data, establish how that changes eligibility before merging them.

Reject a proposal if callers would need to reconstruct the same decision, or if the replacement merely hides the old paths behind a switch. Similar code with independent reasons to change may be cheaper to keep separate. Record that evidence too.

## Audit the test suite by guarantee

Use `behavioral-testing` for test design and boundaries. For this audit, build a short inventory for each candidate: guarantee, plausible defect, tests that detect it and coverage that would remain after consolidation.

- For a constant assertion, find where the expected value comes from. Comparing a value to itself catches nothing. Checking an independently specified wire value may protect every client.
- For a mock-heavy test, ask what could break in production while the scripted calls still pass. Check whether another test exercises that wiring.
- For repeated scenarios, vary one fault at a time in your reasoning. Would a broken permission check, a lost write or a second delivery fail the same tests? A shared happy path does not establish equivalent failure coverage.
- For tests tied to helpers, source text or obsolete fixes, identify any durable guarantee before recommending removal. Name a surviving test or a replacement for each distinct guarantee.

Classify groups as keep, consolidate, replace or remove. If you cannot explain what coverage survives, flag the uncertainty and keep the tests pending investigation.

## Return a plan for review

Group findings by root cause. Ten workarounds for one missing decision belong in one finding. Rank by the cost of keeping the duplication, strength of evidence and migration risk. Separate architectural work from incidental cleanup.

For each finding give:

1. **Evidence:** paths, symbols and a concrete operation showing the problem. Distinguish observed failures from possible ones.
2. **Ownership:** which mechanism should take responsibility, why it fits and which differences must remain.
3. **Removal:** callers to migrate and the code, state, tests or concepts that can then disappear.
4. **Verification:** guarantees at risk, surviving coverage, missing checks and any migration constraints.
5. **Impact and confidence:** what a future change would touch before and after, and what evidence could overturn the recommendation.

Summarize the highest-value changes in dependency order. Give rough production and test reductions separately where supportable, without counting overlapping findings twice. Identify what to leave alone, what remains unexamined and which choices require the owner. If the evidence supports no substantial consolidation, say so.

Stop here for review. Do not turn the audit into a patch or add a report to the repository unless requested.

## Implement approved work

Work one responsibility at a time. Recheck the relevant callers and establish a baseline with the project's prescribed checks. Protect any uncovered contract at risk before moving it.

1. Make the existing owner handle the approved cases. If that requires a new framework or many caller-specific modes, revisit the ownership choice.
2. Move callers and verify their distinct outcomes, including failure paths. Remove the superseded implementation, wiring, dependencies and fixtures when the last consumer moves.
3. If compatibility requires two paths temporarily, name the remaining consumer and the condition for removal. Seek approval if this changes the plan.
4. Consolidate tests using the guarantee inventory. Run the relevant checks again. Report any blocked verification and its cause.
5. Trace the operation again from every known entry point. Search for surviving copies of the decision, including under different names. Ask where the next policy change would have to be made.

Report the mechanisms removed, guarantees preserved, checks and results, remaining risks and actual additions and deletions for production and tests separately. Account for generated or mechanical churn separately. Judge the result by how many independent places a maintainer must understand and change. Line counts are evidence, not a target.
