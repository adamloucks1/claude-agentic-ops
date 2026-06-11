# Model Routing — Cost Optimization

Frontier models are expensive. Use them only for what needs frontier judgment. Route everything
else down to a cheaper model.

## Session level

- Use a cheaper model for routine sessions: running scripts, applying known patches, file
  housekeeping, executing established workflows.
- Reserve the frontier model for new builds, architecture and planning, tricky debugging, anything
  ambiguous or high-stakes.
- Standing instruction to the agent: if a frontier session turns out to be mostly mechanical work,
  say so and suggest dropping to a cheaper model before continuing. Don't wait to be asked.

## Delegation level

Within a frontier session, delegate self-contained chunks to subagents on a cheaper model.

| Route to | Work type | Examples |
|---|---|---|
| Cheapest tier | Bulk mechanical, no judgment | file sweeps, data extraction, format conversion, log parsing, list dedup |
| Mid tier | Well-specified execution | code to a clear spec, research with a defined deliverable, test writing, summarizing docs |
| Frontier (keep) | Judgment and voice | task decomposition, ambiguous problems, decisions with consequences, anything in the operator's voice, final review of delegated output |

Rules of thumb:
- Don't delegate small tasks. Subagents start cold and re-read context; under a few minutes of
  self-contained work, delegation costs more than it saves.
- Delegate when the chunk has a clear deliverable and doesn't need conversation context to do well.
- The frontier model reviews everything delegated before it ships. Cheap drafting, expensive
  review, not the reverse.
- The operator's voice never gets delegated. Voice drift is more expensive than the credits saved.

## Scheduled routines

Default scheduled routines to a cheaper model unless the task genuinely needs more. Routines run
often; the model choice compounds.
