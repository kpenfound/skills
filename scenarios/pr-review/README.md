# pr-review scenarios

Run each case in a fresh session. Supply the skill, the shared input and only the case's review request and diff. Compare the report with "A good result".

## Shared input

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
