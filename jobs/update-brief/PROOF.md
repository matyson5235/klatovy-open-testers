# PROOF: update-brief

Run on the newest file in runs/ before returning. Every line pass or fail. Fix every fail first.

## Output
- [ ] `bash jobs/update-brief/tools/check_brief.sh AGENT_BRIEF.md` prints PASS
- [ ] `CHANGELOG.md` has a dated entry for the brief change
- [ ] Newest run report records target, changed rules and safety check result
## Fixture
- [ ] Running `bash tools/check_brief.sh data/fixture/sample-brief.md` matches `data/fixture/expected.md` (PASS, exit 0)
## Reuse
- [ ] Nothing was built that already existed in tools/ or toolbox/
- [ ] Anything new was saved to tools/ and linked from SKILL.md
