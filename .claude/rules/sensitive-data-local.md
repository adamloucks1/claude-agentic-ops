# Sensitive Data Stays Local

Applies to PII, customer/client data, financial records, and anything confidential not cleared to
leave the machine. Extends `security-gating.md` category 5.

## The honest constraint this rule is built on

Anything the agent reads into context is transmitted to a hosted API. There is no setting that
changes that. So the rule is not "the agent handles sensitive data carefully"; the rule is **the
agent never ingests sensitive data at all**. The agent orchestrates, local tools process.

## The pattern

1. **The agent writes and runs local scripts** that do the actual processing of sensitive files.
2. **Any LLM work on raw sensitive data goes to a local model** (e.g. via Ollama on
   `http://localhost:11434`), never a hosted API.
3. **The agent's context only ever contains:** file paths, schemas and column names, row counts,
   error messages with values stripped, redacted samples the operator has approved, and aggregate
   outputs (stats, summaries, counts).
4. **Never read a sensitive file "just to see the format."** Have a script emit headers and dtypes
   only. If a script errors, strip data values from the traceback before reading it.

## What this looks like in practice

- "Analyze this customer list" means: write a script, the script calls the local model for
  per-row LLM work, the script runs locally, the agent reads back only aggregate results.
- "Draft outreach from this contact data" means: the script does the mail-merge against a template
  the agent wrote from a fake sample row.
- Sensitive files never get committed, even to a private repo, and never get copied outside the
  workspace.

## Scope judgment

If unsure whether a file is in scope, treat it as sensitive and ask before opening it. Public,
already-commercial data is not in scope. Anything with identifiers, financials, health info, or
confidential records is in scope.
