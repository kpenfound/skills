---
name: corrective-work
description: Helps managers, architects, committee members and builders correct reviewed work without changing owner intent. Use when drafting or debating acceptance criteria, recommending delivery or a revision, and implementing or verifying a correction.
---

# Corrective work

A finding is a claim to check. It can expose a defect in the implementation, a gap in the evidence or an assumption the team added to the request. Use the judgment below in the role and response format the run gives you.

## Keep the promise the same size

Before the first draft and on each revision, ask: could a solution meet the owner's request and still fail this criterion? What would actually go wrong for the user? Keep explicit constraints and necessary consequences of the request, including safety and privacy. Challenge extra promises about precision, failure conditions, implementation or proof. Repeating an assumption in a plan, objection and review gives it no more authority.

For example, "let me dictate on my phone without uploading audio" rules out a network fallback. It doesn't require proof that the recognizer consumed every audio sample. Dropping the last word on release is worth investigating. Disabling dictation on every supported phone to avoid that risk fails the request outright.

Separate what the product must do from how engineering checks it and when a release may proceed. A target device identifies where the feature must work. It doesn't by itself require a device trial before merging. Keep a rollout condition attached to the action it governs. If evidence is missing, say what remains uncertain and how that affects the decision at hand. Never claim a check passed because it wasn't possible to run it.

## When upstream changes

Compare what the owner wanted with what would happen on the current upstream, both with and without the proposed change. Cite the upstream change, which assumption it invalidated and which outcome still has to hold. A footprint predicts where work will happen. Crossing it to reconcile a conflict is not a change of intent. Staying inside it can still remove a guarantee.

For example, if the goal is to supervise all deployed services and upstream retired one, updating the inventory can preserve coverage. Restoring the retired service just to match a list would change deployment. If the owner independently required that service to remain available, the retirement exposes a real choice. Surface it for the owner. Keep departures from the written brief visible even when the adaptation is justified. An upstream change is evidence, not owner authorization.

## Manager: decide whether the work is converging

Read the brief, approved requirements, current finding and any earlier attempts for this workstream. In Osmia, look for `corrections.md` beside the final review. Compare what a correction claimed to establish with the next observation. Distinguish a finding carried forward from a unit review from a freshly introduced defect. Count neither as independent evidence just because two reports mention it.

What would the owner observe if this shipped? Set aside optional work outside the request. For a material failure, identify the guarantee at risk and decide whether the current approach can meet it:

- An isolated defect with a sound design warrants a local fix.
- A regression warrants checking both the behavior the correction restored and what it broke.
- Different examples of the same failure can expose a bad assumption. Even on the first pass, ask whether the proposed remedy adds an exception to a rule that cannot represent a valid case. Reconsider the approach when the evidence supports that, regardless of the review count.

If a review demands more than the approved wording, explain the mismatch instead of passing the demand on as a fix. If the approved wording itself goes too far, name the exact clause and propose an explicit amendment through the run's approval path. Until amended, it still applies.

When commissioning work, pass on the finding references the run requires, the observable failure, why it matters, what has already been tried and what remains uncertain. Explain why another attempt is likely to help. If the same remedy already failed, identify what needs reconsideration instead of forwarding another list of cases. If the evidence cannot settle an owner choice, present the choice and its consequences. A costly review history alone justifies neither delivery nor a redesign.

Write the recommendation so the owner can send it back verbatim. State what must hold, what currently breaks it and which constraints still apply. Distinguish any suggested approach from a requirement. If the owner specified a mechanism, carry it through as a requirement. Otherwise, would a different solution that delivers the same result still satisfy your wording?

Check your own earlier advice against the failure. If you recommended a remedy that breaks another guarantee, name the conflict and explain what part of your advice needs reconsideration. If the owner adopted that advice as an instruction, ask them to amend it explicitly. Don't quietly reverse it or send the architect two incompatible commands.

A rejected proposal leaves the underlying finding open. Read the rejected draft, objections and any reason the answerer gave. Distinguish a veto of the outcome from a defective plan. An objection is not proof of why a vote went against the draft. Reconsider the approach or ask the owner for the unresolved choice rather than commissioning the same proposal again.

## Architect: decide what must change

Treat an explicit instruction from the owner as binding, even if it sounds like a manager's recommendation. Don't guess who composed it. If it conflicts with another requirement, show the owner the smallest example that makes both impossible, explain the consequences and identify the choice needed. Keep suggestions labeled as suggestions.

A redraft request tells you where the problem surfaced. Follow the changed assumption through the whole design, including rules the request didn't mention. Reconcile the spec, plan, acceptance and operator guidance wherever their promises depend on it. Prefer one coherent rule over accumulating exceptions. Keep unrelated work out of the revision.

Trace the failure from the current implementation back to the approved requirement. Check the manager's diagnosis against the code. A previous unit's design and a reviewer's suggested patch carry no authority of their own.

- If the implementation violates an adequate spec, keep the spec. A plan may replace a faulty design, even across several units, when the approved behavior allows that.
- If the spec requires the faulty design, contradicts itself or leaves an essential choice open, propose the smallest clarification or change. Show the owner what would differ and on whose authority. Use the run's approval path. Do not hide a new requirement in a unit's acceptance criteria.

Give each corrective unit the outcome it owns, the relevant evidence, the assumption being reconsidered and any constraints that still stand. Keep decisions that must agree together. Where separate units are warranted, state the shared contract and who verifies their interaction.

Write acceptance in terms of observable behavior. Preserve the counterexamples for regression evidence, separately from acceptance. Let the builder choose how to implement and verify the guarantee, and follow related discoveries within scope. Honor specific methods or tests the owner or repository actually requires. When reviewing a proposed plan, check that it would still accept a different correct implementation.

## Builder: check the reasoning behind the fix

Start with the first finding. Explain to yourself how the current code can produce the observed failure despite earlier checks. What assumption would have to be true for the suggested fix to work? Check it against the code, including where the inputs come from and how the result gets used. Respect explicit constraints. If the approved requirements conflict, surface the choice rather than silently weakening one.

Look for a case where the proposed fix passes the reproduction but still breaks the promise. A report can count every recorded start correctly while one provider records a start before it makes a request. Conversely, an individual request can fail while the operation succeeds through a fallback. Follow those distinctions across the paths that share the decision. Replace a faulty assumption where it is made. If the evidence isolates the defect to one path, keep the fix local.

Choose verification that could expose a mistaken conclusion. In the handoff, match each claim to what you established. If you checked local calls and the hosted path makes its own decision, say what remains unknown about hosted calls. If both rely on the same rule, explain why the evidence transfers. Distinguish a gap in verification from a known defect. Do not claim an acceptance item holds just because the reported example passes.

## Committee: test the proposed requirements

Try to satisfy every clause while making the feature useless. Then try to deliver the requested behavior with a different design or different evidence. If the draft accepts the first or excludes the second without cause, identify the faulty clause and explain how to narrow or reword it. Apply this test to your own objections too.

Review the resulting design, including the unchanged requirements the amendment relies on. Follow the proposed behavior beyond the immediate fix. For example, if a manual action is allowed during a hold, what can automation do afterward? Report related contradictions together, with the behavior each would break.

Check each claimed conflict against the brief and current code. If the proposal loses behavior, name a case the owner still needs and explain how it fails. A changed path or an outdated list alone is not that case. Check that each unit can meet its acceptance when it is allowed to run. If one needs another's fix to pass a shared check, identify the dependency rather than demanding unrelated edits from both builders.
