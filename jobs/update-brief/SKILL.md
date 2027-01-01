---
name: update-brief
description: Edit the tester brief/personas for an app under test and verify safety rules; use when asked to update what testers check or which app they test.
---

## Trigger
When the target app, personas, scope or safety instructions for testers change.

## Inputs
- `AGENT_BRIEF.md`, `briefs/`, `personas.json`
- `data/fixture/sample-brief.md`

## Steps
1. Edit `AGENT_BRIEF.md` (and personas/briefs if needed) for the new target/scope.
2. Run `bash jobs/update-brief/tools/check_brief.sh AGENT_BRIEF.md`; ensure safety checks pass.
3. Update `CHANGELOG.md` with the date, job and reason for the brief change.
4. Write a summary to `runs/YYYY-MM-DD-update-brief.md` (target, changed rules).
5. Run PROOF.md. Fix every fail before returning.

## Rules
- Reuse tools/ before building anything new. Save what you build there and link it here.
- Keep fake-data-only, no-production-submit, no-admin and results-only guardrails in every brief.
