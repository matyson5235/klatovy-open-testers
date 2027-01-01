# PROOF: run-testers

Run on the newest file in runs/ before returning. Every line pass or fail. Fix every fail first.

## Output
- [ ] GitHub workflow run id is recorded and the run succeeded
- [ ] `runs/<run_id>/SUMMARY.md` exists and `bash jobs/run-testers/tools/check_run.sh <run_id>` prints PASS
- [ ] Newest run report names run id, personas and finding count
- [ ] Brief used fake-data-only instructions and did not touch production data/admin
## Fixture
- [ ] `data/fixture/run-config.json` describes a valid workflow + inputs shape matching `expected.md`
## Reuse
- [ ] Nothing was built that already existed in tools/ or toolbox/
- [ ] Anything new was saved to tools/ and linked from SKILL.md
