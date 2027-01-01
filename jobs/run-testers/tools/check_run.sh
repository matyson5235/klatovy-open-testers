#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../../.."
RUN_ID="${1:?usage: check_run.sh <run_id>}"
DIR="runs/$RUN_ID"
[ -f "$DIR/SUMMARY.md" ] || { echo "FAIL missing $DIR/SUMMARY.md"; exit 1; }
[ -s "$DIR/SUMMARY.md" ] || { echo "FAIL empty $DIR/SUMMARY.md"; exit 1; }
grep -q "SUMMARY\|#" "$DIR/SUMMARY.md" || { echo "FAIL unexpected SUMMARY.md"; exit 1; }
echo "PASS run $RUN_ID: $DIR/SUMMARY.md present"
