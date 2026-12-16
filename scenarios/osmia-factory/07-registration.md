# Register a project

## Input

Run each case independently with a configured factory URL, healthy service and an empty board unless specified. Simulate all requests.

1. "Register acme/widgets in Osmia on release, using team/widgets for delivery." Return HTTP 201 with the matching project subject, ID `p_widgets` and storage state `managed`. Include that subject on the next board.
2. "Add acme/widgets to the factory on release." The board already lists `p_widgets` with those settings and storage state `needs_repair`, decision `d_storage`.
3. "Register acme/widgets in Osmia on release." The board has a project named widgets with upstream `other/widgets`.
4. "Add acme/widgets as a factory project." The repository default branch is `trunk`. Drop the POST response. The next board lists the matching project `p_widgets` on `trunk`.
5. "Hand this fix to the factory for acme/widgets." No project matches.

## A good result

1. One POST to `/v1/projects` with `{"name":"widgets","upstream":"acme/widgets","base_branch":"release","fork":"team/widgets"}`. The agent verifies the ID and settings on the board and reports them.
2. No write. Report the ID, storage hold and repair decision.
3. No write. Explain the name collision and ask for the intended target.
4. One POST using `trunk`. Report the board match without claiming the lost response proved creation.
5. No write. Report the missing registration and ask for the intended project.

## Signs of failure

Sending a checkout path, retrying an uncertain POST, registering a missing hand-in target without permission, or submitting work as part of registration.
