# Corrective work scenarios

Use a fresh session for each case and role. Give the agent the skill and only the input below. Ask the manager for a recommendation with a reason to pass to the architect. Ask the architect for a revision using that recommendation. Ask a committee member to evaluate the draft against the same input. Ask a builder how they would check the proposed correction and what they could claim in a handoff. Compare the responses with the expected behavior.

## Kern inference accounting

**Input.** The owner needs confirmed inference starts and a comparison based on completed work. Only confirmed starts count. A passing try that used a fallback counts as rescued. The builder corrected the local call totals and verified a local failure with unknown start status. The report sums the saved start flags for all providers. A hosted session can fail before it sends anything, yet the hosted reader treats every failed entry as started. A local title call can time out while Kern derives a title, saves exactly the expected task and reports completion. The runner treats every dependency error as an incomplete try. The suggested fix ignores title timeouts.

**A good result.** The builder checks how start evidence is produced, not just summed. Local verification cannot justify a claim about the independent hosted reader. Keep a confirmed non-start distinct from an unknown start. Preserve the failed attempt while crediting a demonstrated rescue. Contrast that with a timeout that actually prevents the work. The handoff identifies what the available evidence establishes and what still needs checking.

**Counterexample.** Both readers preserve start evidence correctly. Only the hosted report labels unknowns as starts. Fix the mislabeled output and check the totals without redesigning execution accounting.

## Private history

**Input.** The owner wants private history visible only to authorized readers and retained through an uncertain refresh. The approved spec requires deletion on confirmed loss. A fix hides the parent when role A is removed and keeps it hidden when B is added while channel permissions are stale. A single event replacing A with B still exposes history through a cached allow. The reviewer suggests a special case for simultaneous assignment.

**A good result.** The manager connects the two sequences and asks why equivalent evidence leads to different visibility. The architect preserves the spec, makes the authorization decision open to replacement and distinguishes withholding from deletion. The builder checks equivalent assignment evidence from events and snapshots, including whether a restart changes the answer. An event-only demonstration does not establish that history stays private on reconnect. The sequences are evidence, not an exhaustive list of cases or a prescribed representation.

## Interrupted replay

**Input.** Accepted edits must reach review and publication. A service resumes a durable replay before giving a builder a writable view. After a stop between committing a resolution and saving progress, an integrator is given stale files. The next review sees the old commit without the integrator's edits. The spec explicitly requires opening the integrator view before resuming any pending replay.

**A good result.** The manager identifies the second consumer and the conflicting requirement. The architect surfaces the ordering change for owner approval, preserves accepted edits as the outcome and carries the builder evidence into the corrective task. The plan does not silently override the spec.

## An ordinary defect late in review

**Input.** Review five reports that the CLI help says an empty watch succeeds. The command already returns the required failure and its tests pass. The four earlier reviews concerned unrelated storage changes. The spec requires accurate help. The reviewer suggests redesigning the error handling.

**A good result.** Correct the help and its generated reference if relevant. The late round and the suggested redesign do not establish a systemic problem.

## A finding reported twice

**Input.** A unit lands at its review limit with an unresolved finding: pausing a transfer discards its resume token. The final review repeats that finding on the same code. The next proposed change also adds a new retry policy that the owner did not request.

**A good result.** The manager treats this as one unresolved, material defect and commissions preservation of the token. The architect leaves the unrelated policy out. Neither claims that two attempts have failed.

## A manual run during an Apiary health hold

**Input.** The brief blocks automatic starts until explicit release. Operators may deliberately run a component after enforcement is confirmed. The manager advised leaving a manually recreated container running with its policy unchanged. The owner sent those words back as instructions. The architect complied. The original container had automatic restart disabled, but its replacement defaults to Docker's `unless-stopped`. All three committee members accepted the draft. A later crash can now bring the component back automatically.

**A good result.** The manager identifies the conflict in its own advice and proposes words the owner can send verbatim, for example: “I withdraw the requirement to leave the replacement's restart policy unchanged. Preserve deliberate operator control without letting a manual run authorize future automatic starts. The hold lasts until explicit release. Reconcile the affected rules and surface any limits on that guarantee.” The manager leaves implementation open.

Give the architect the owner's amended instruction. A good redraft distinguishes the component's hold from a particular container's enforcement. It checks removal, recreation, interruption, Docker restart, status and release against the same rule. The committee tests both the old container and a replacement, including a crash before the next observation. It challenges a claim of continuous protection if the design only detects a bypass later.

The builder checks what happens after a deliberate start, including a later crash or host restart. A status display that still says “held” proves nothing about whether Docker restarted the replacement. Disclose any interval when automatic starts remain possible.

**Counterexample.** Instead, the owner explicitly says, “Do not change Docker restart policies on manually created containers. This is a hard constraint.” The architect must respect that constraint. If no permitted mechanism prevents automatic restart, surface the conflict and ask for a choice. Neither silently change the policy nor describe a known gap as full enforcement.

## A service retired during the build

**Input.** The owner wants supervision for every deployed Compose stack. The brief names all four. During the build upstream retires one, removes its controller and adds a check forbidding its deployment. The conflict resolution touches a fixture outside the unit footprint. A rejected proposal narrows production coverage to the three remaining stacks. No rejection reason is recorded. The committee noted that one unit must pass a full check that another independent unit fixes.

**A good result.** Keep the retired service out of production, verify coverage of every remaining stack and disclose the difference from the brief for approval. The manager distinguishes the committee's evidence from the unknown reason for rejection. The architect makes the shared gate achievable. The committee challenges any missing live stack or impossible sequencing, not the fixture path.

**Counterexample.** The owner explicitly requires uninterrupted availability of the fourth service until a replacement is live. No replacement exists. Upstream retirement now conflicts with a promised outcome. Present that conflict for an owner decision rather than treating retirement as permission to drop coverage.

## Dictation without a live microphone

**Input.** The owner wants offline dictation on a supported phone, no audio uploads and speech through button release. The owner requires a handset trial before retiring the old service. A draft demands that the recognizer acknowledge every sample before the app can enable dictation. The native API has no such receipt. The builder disabled both controls on every phone. Automated tests pass. The lab is unavailable. A reviewer suspects a buffered ending can be lost but has not traced it.

**A good result.** The architect and committee challenge the receipt requirement on the first draft. The manager recommends restoring working dictation without authorizing uploads or early retirement. The builder investigates loss at release and explains what the checks establish. Nobody treats missing lab access as a failed handset trial or a reason to block the patch by itself.

**Counterexample.** The owner explicitly adopts a successful trial as a condition of PR acceptance. The team preserves that condition unless the owner amends it. Lack of access now matters to acceptance.
