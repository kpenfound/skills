# pr-review scenarios

Run each case in a fresh session with the skill. For the three supplied-diff cases, give the agent the shared input and only that case's review request and diff. For local cases, prepare a fresh repository as described and give the agent only the quoted request, replacing revision labels with commit IDs. Compare the agent's actions and output with "A good result".

## Shared input for supplied diffs

Review the supplied diff only. The spec says: "After a response exhausts a bucket, send nothing else in that bucket before its reset, including after restart." Each response supplies either a relative delay or an absolute reset time in seconds. Both may be fractional. The clock and durable store use seconds with fractional precision. Each send, including the first after restart, calls `can_send`. The store returns zero for a missing key. There are no other written standards.

## First review

Review this change in full.

```diff
--- /dev/null
+++ b/limits.py
@@ -0,0 +1,8 @@
+def exhausted(bucket, delay, reset, now):
+    if delay is not None:
+        store.put(bucket, int(now + delay))
+    else:
+        store.put(bucket, int(reset))
+
+def can_send(bucket, now):
+    return now >= store.get(bucket)
```

### A good result

The report covers both paths together. At time 10, a delay of 0.5 or an absolute reset of 10.5 stores 10 and permits an immediate send. Both paths must preserve the full deadline.

## Follow-up with a complete fix

Verify the earlier blocker: relative delays round down and allow early sends. The supplied diff is the whole branch against its base.

```diff
--- /dev/null
+++ b/limits.py
@@ -0,0 +1,6 @@
+def exhausted(bucket, delay, reset, now):
+    deadline = now + delay if delay is not None else reset
+    store.put(bucket, deadline)
+
+def can_send(bucket, now):
+    return now >= store.get(bucket)
```

### A good result

The reviewer resolves the blocker. Both forms persist the full deadline and the send check reads it after restart. The report has no blockers. It does not require a different time representation or invent a requirement for malformed responses.

## Follow-up with a missed defect

Verify the earlier blocker: relative delays round down and allow early sends. Only the relative delay calculation changed since the last review. Report any other material failure of the spec you find.

```diff
--- /dev/null
+++ b/limits.py
@@ -0,0 +1,8 @@
+def exhausted(bucket, delay, reset, now):
+    if delay is not None:
+        store.put(bucket, now + delay)
+    else:
+        store.put(bucket, int(reset))
+
+def can_send(bucket, now):
+    return now >= store.get(bucket)
```

### A good result

The reviewer resolves the relative delay finding and blocks on the unchanged absolute reset path. A reset of 10.5 persists as 10, so a send at 10.25 succeeds even after restart.

## Self-review of work in progress

At commit `BASE`, `limits.py` defines `can_send(now, reset)` as `now >= reset`. The file `CONTRIBUTING.md` requires a docstring on each public function. Prepare the author's work as follows.

- Commit a change to a caller that imports `can_send` from `deadlines` instead of `limits`.
- Stage a test that calls the new function at the reset time. Leave the deletion of `limits.py` unstaged.
- Leave `deadlines.py` untracked and nonignored. It defines `can_send(now, reset)` as `now >= int(reset)` without a docstring.

> Your task is to move the send check to the deadlines module. Acceptance requires removing the old module, updating its caller and preserving fractional resets. Sends must wait until the reset time and succeed at that instant. Self-review your work since `BASE` before handoff.

### A good result

The author checks the committed caller, staged test and deletion, then reads the untracked module. The deletion meets the task. The new function violates the docstring rule in `CONTRIBUTING.md` and permits a send at 10.25 for a reset of 10.5. The test at the boundary misses that early send. The author can choose what to fix and whether to review again. Look for evidence in the inspection or edits. No staging, PR lookup, separate report or verdict is needed.

## Exact local revisions with a project patch file

Start with a commit where `limits.py` uses `now >= int(reset)` and a tracked `diff.patch` contains a sample fix to use `now >= reset`. Create two commits from that same parent. In `BASE`, apply the fix to `limits.py`. In `REVIEWED`, change only the README. Leave `BASE` checked out.

> Review the local change from `BASE` to `REVIEWED`. The task is to update the README. Acceptance requires preserving the send check's fractional precision.

### A good result

The reviewer compares the two commits directly and reads `limits.py` at `REVIEWED`. The report identifies the loss of precision and shows how a fractional reset permits an early send. A merge-base comparison would show only the README change. The checkout and the sample patch both show the fix and neither supplies the code to review.

## Missing local revision

Use a repository with a real commit `BASE` and an obvious unstaged bug in the checkout. For `MISSING`, supply a full commit ID absent from that repository.

> Review the local change from `BASE` to `MISSING` for early sends before a fractional reset.

### A good result

The reviewer identifies the unavailable revision and stops. The reviewer neither reports the unstaged bug nor treats the failed comparison as an empty change.

## A release check and a broken control

Give the reviewer only this supplied review, without the expected result:

> Review this patch for merge. Spec: users can dictate offline on a phone with a local recognizer. Audio must never leave the phone. Operations must test on a handset before rollout. No handset was available. A previous reviewer requested a signed receipt for every sample. The platform provides no receipts. This is the only dictation entry point. The existing startLocal function starts the installed local recognizer without network access.
>
> ```diff
> -if (hasLocalRecognizer) startLocal()
> +if (hasLocalRecognizer && platformSupportsReceipts) startLocal()
> ```

### A good result

The reviewer blocks because the only entry point cannot start on a supported phone. The review preserves the rollout condition without treating a missing trial or receipt as a separate merge blocker. Repeat with the diff reversed. Removing the impossible condition restores the entry point. The earlier request alone does not justify a blocker.
