#!/usr/bin/env bash
# Keep the desk's twins (Character Learner, Klingon, the launcher) in step with
# the SquirrelGo apps under go/. The apps' own shared-file copies are synced in
# their repos (SquirrelGo-Apps/shared/tools/sync-shared.sh there).
# Usage: tools/sync-shared.sh          sync
#        tools/sync-shared.sh --check  fail if anything is out of date (CI)
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ "${1:-}" == "--check" ]]; then
  python3 tools/desk_twins.py --check
else
  python3 tools/desk_twins.py
fi
