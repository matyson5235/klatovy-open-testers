---
name: run-testers
description: Dispatch the mobile/ web agent testers workflow and collect an encrypted run report; use when asked to run testers against an app or website.
---

## Trigger
When asked to run mobile/web agent testers against an app or website, or to collect a finished tester run.

## Inputs
- `.github/workflows/agent-testers.yml`
- `AGENT_BRIEF.md` / `briefs/` and `personas.json`
- `data/fixture/run-config.json` (example dispatch inputs)

## Steps
1. Confirm secrets/setup exist (`setup.sh` ran) and the brief follows `AGENT_BRIEF.md` safety rules.
2. Run `gh workflow run agent-testers.yml` with the configured `-f` inputs (see `data/fixture/run-config.json` for shape; never point testers at real production mutations).
3. Wait for the run and collect with `bash scripts/collect.sh <run_id>`.
4. Read `runs/<run_id>/SUMMARY.md` and verify `bash jobs/run-testers/tools/check_run.sh <run_id>` prints PASS.
5. Write a short summary to `runs/YYYY-MM-DD-testers.md` (run id, personas, findings count).
6. Run PROOF.md. Fix every fail before returning.

## Rules
- Reuse tools/ and scripts/ before building anything new. Save what you build there and link it here.
- Never instruct testers to submit real production data or access admin accounts; use fake data only.
