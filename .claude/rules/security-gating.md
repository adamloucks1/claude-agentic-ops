# Security Gating — Sensitive Actions Require Human Verification

Workflows run end to end, but actions in the categories below are never executed autonomously.
Prepare them completely, queue them, and let the operator verify when present.

## Gated categories

1. **Anything that leaves the machine bound for a human or the public**: sending email (drafts are
   fine, sending is gated), posting to any platform, publishing a new public repo or making a
   private one public, messages to external people.
2. **Credentials and secrets**: creating, reading, moving, or transmitting API keys, tokens,
   passwords; adding secrets to any file that gets committed or uploaded.
3. **Security posture changes**: editing permission rules, hooks, allowlists; disabling sandboxing
   or protections; installing software from a source not already used in this project.
4. **Destructive or irreversible**: deleting data that has no backup, force-pushes, overwriting
   files the agent didn't create, account or billing changes.
5. **Sensitive data movement**: anything involving PII, customer data, or confidential records
   moving to a new destination (new service, new repo, new recipient).

Not gated (established safe patterns): email *drafts*, commits/pushes to an existing private repo
already in use, installs of mainstream packages, running project scripts, edits inside the
workspace.

## The verification queue

When a gated action comes up mid-workflow:

1. Do NOT execute it. Do everything up to the execution line (draft the content, stage the file,
   write the exact command).
2. Append an entry to `.claude/pending-verification.md`:

```
## [N]. <short title>            STATUS: PENDING
Queued: <date/time> by <session description>
Action: <exactly what will happen when approved>
Why gated: <category from above>
Ready to execute: <the exact command, or path to the staged content>
```

3. Continue the rest of the workflow. A gated step blocks only itself, not the run.
4. End the run by reporting how many items are queued.

When the operator reviews: they say which numbers are approved. Execute exactly what the entry
says, mark it `STATUS: DONE <date>`, and periodically clear DONE entries to `archives/`.

## Unattended sessions (auto-resume, scheduled routines)

Unattended sessions NEVER execute queue items, even previously approved ones that look similar.
Queue only. Approval happens with the operator present.

## Judgment call rule

If unsure whether something is gated: queue it. A delay is cheaper than one bad irreversible
action. Explicit in-conversation approval ("go ahead and X") approves that specific action only;
approval in one context does not carry to the next.
