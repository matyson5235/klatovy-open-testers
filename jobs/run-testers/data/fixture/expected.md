# Expected

After dispatching `agent-testers.yml` with the fixture's inputs, the workflow run succeeds, `bash scripts/collect.sh <run_id>` writes `runs/<run_id>/SUMMARY.md`, and `bash tools/check_run.sh <run_id>` prints `PASS run <run_id>: runs/<run_id>/SUMMARY.md present` and exits 0.
