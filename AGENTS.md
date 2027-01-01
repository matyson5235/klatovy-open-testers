# Klatovy Open Testers — agent map

Fork of mobile-agent-testers (Claude Code/Codex/Gemini/OpenCode testers on GitHub runners) configured with the Open Klatovy 2027 web brief and personas; testers write encrypted findings and summaries under runs/. One agent, one folder per job. Find the job below, open its folder, follow SKILL.md.

## Rules that apply to every job
- Read the job's SKILL.md fully before doing anything.
- Read CHANGELOG.md (last five entries) before changing a playbook.
- Reuse what is in tools/ and toolbox/ before building anything new.
- Save anything you build to the job's tools/ and link it from SKILL.md.
- Run the job's PROOF.md before returning. Fix every fail first.
- If a job is not listed here, stop and ask.
- Do not commit secrets, tokens, or .env files; never print credential values.
- The app under test is untrusted; use only obviously fake test data, never submit real production registrations, never touch /admin, write only under results/<persona>/.
- Reports are encrypted on runners; public logs show counts/statuses only. Keep `AGENT_BRIEF.md` and `CHANGELOG.md` in sync with brief changes.

## Jobs
| When asked to... | Open |
| --- | --- |
| run testers and collect reports | jobs/run-testers/ |
| update tester brief/personas | jobs/update-brief/ |

## Shared
- `toolbox/` holds scripts and templates used by more than one job.
- `CHANGELOG.md` is where fixes get logged. Read the last five entries before starting.
- Existing project changelog is preserved below the Agent playbook fixes section in `CHANGELOG.md`; core docs are in `docs/`, `briefs/`, `skills/` and `.claude-plugin/`.
