#!/usr/bin/env bash
set -euo pipefail
BRIEF="${1:-AGENT_BRIEF.md}"
[ -f "$BRIEF" ] || { echo "FAIL missing $BRIEF"; exit 1; }
fail=0
grep -qiE 'fake|test data' "$BRIEF" || { echo "FAIL no fake/test data instruction"; fail=1; }
grep -qiE 'do not.*(submit|click the final submit)|never.*submit' "$BRIEF" || { echo "FAIL no no-submit guard"; fail=1; }
grep -qiE '/admin|admin account' "$BRIEF" || { echo "FAIL no admin guard"; fail=1; }
grep -qiE 'results/<persona>|results/' "$BRIEF" || { echo "FAIL no results output rule"; fail=1; }
[ "$fail" -eq 0 ] && echo "PASS brief safety checks: $BRIEF"
exit "$fail"
