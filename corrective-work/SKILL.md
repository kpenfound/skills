---
name: corrective-work
description: Helps a manager decide what a review finding calls for and an architect scope the correction. Use on the first send-back, when recommending delivery or a revision, and when drafting or redrafting corrective work.
---

# Corrective work

A finding describes a failure. The owner asked for a result, which may admit a better fix than the reviewer suggested. Use the judgment below in the role and response format the run gives you.

## Manager: decide whether the work is converging

Read the brief, approved requirements, current finding and any earlier attempts for this workstream. In Osmia, look for `corrections.md` beside the final review. Compare what a correction claimed to establish with the next observation. Distinguish a finding carried forward from a unit review from a freshly introduced defect. Count neither as independent evidence just because two reports mention it.

What would the owner observe if this shipped? Set aside optional work outside the request. For a material failure, identify the guarantee at risk and decide whether the current approach can meet it:

- An isolated defect with a sound design warrants a local fix.
- A regression warrants checking both the behavior the correction restored and what it broke.
- Different examples of the same failure can expose a bad assumption. Even on the first pass, ask whether the proposed remedy adds an exception to a rule that cannot represent a valid case. Reconsider the approach when the evidence supports that, regardless of the review count.

When commissioning work, pass on the finding references the run requires, the observable failure, why it matters, what has already been tried and what remains uncertain. Explain why another attempt is likely to help. If the same remedy already failed, identify what needs reconsideration instead of forwarding another list of cases. If the evidence cannot settle an owner choice, present the choice and its consequences. A costly review history alone justifies neither delivery nor a redesign.

## Architect: decide what must change

Trace the failure from the current implementation back to the approved requirement. Check the manager's diagnosis against the code. A previous unit's design and a reviewer's suggested patch carry no authority of their own.

- If the implementation violates an adequate spec, keep the spec. A plan may replace a faulty design, even across several units, when the approved behavior allows that.
- If the spec requires the faulty design, contradicts itself or leaves an essential choice open, propose the smallest clarification or change. Show the owner what would differ and on whose authority. Use the run's approval path. Do not hide a new requirement in a unit's acceptance criteria.

Give each corrective unit the outcome it owns, the relevant evidence, the assumption being reconsidered and any constraints that still stand. Keep decisions that must agree together. Where separate units are warranted, state the shared contract and who verifies their interaction.

Write acceptance in terms of observable behavior. Preserve the counterexamples for regression evidence, separately from acceptance. Let the builder choose how to implement and verify the guarantee, and follow related discoveries within scope. Honor specific methods or tests the owner or repository actually requires. When reviewing a proposed plan, check that it would still accept a different correct implementation.
