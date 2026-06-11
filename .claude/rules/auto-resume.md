# Auto-Resume — Surviving Usage-Limit Cutoffs

A long autonomous task can outlive a usage window. This pattern lets interrupted work resume on
its own, within about an hour of the window resetting, at zero cost when there's nothing to do.

An hourly scheduled task runs `scripts/auto-resume/check-resume.ps1`. If `.claude/resume-pending.md`
exists, it launches a headless session to continue that work. If not, it exits immediately at zero
cost.

## The agent's responsibilities

1. **At the start of any long autonomous task**, write `.claude/resume-pending.md`:

```
# Resume: <task name>
model: <model for the resumed run>
Goal state: <what done looks like>
Loop status:
- [x] <completed step>
- [ ] <next step>  <- CURRENT
- [ ] <later step>
Context: <what a fresh session needs: file paths, decisions made>
```

2. **Update the checkpoint at each loop boundary.** Cheap insurance; a cutoff loses at most one
   loop of progress.
3. **Delete the file when the task completes.** A stale file causes a pointless headless run every
   hour.
4. **Resumed sessions are unattended:** follow `security-gating.md` strictly. Queue gated actions,
   never execute them.
5. If a resumed session finds the work already done, delete the file and exit immediately.

## Controls

- Arm: `scripts/auto-resume/arm.ps1` (one-time; registers the hourly task)
- Disarm: `scripts/auto-resume/disarm.ps1`
- A lockfile prevents overlapping resume runs.
