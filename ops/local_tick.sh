#!/usr/bin/env bash
# Hourly keyed run of the ops worker on the laptop.
#
# GitHub Actions runs the same worker, but the repository PAT cannot create
# Actions secrets, so Actions has no GEMINI_API_KEY and falls back to
# heuristics. This local run supplies the free Gemini key, so scoring is real
# whenever the laptop is on. The two runs share state through git; both use
# pull --rebase before pushing.
set -uo pipefail
cd "$(dirname "$0")/.."

ENV_FILE="${CITATION_MONITOR_ENV:-$HOME/.citation-monitor-env}"
if [ -f "$ENV_FILE" ]; then
  # shellcheck disable=SC1090
  . "$ENV_FILE"
fi

# Reuse the fine-grained GitHub PAT for API reads and for the push below.
if [ -f "$HOME/.git-credentials" ]; then
  GITHUB_TOKEN=$(python3 - <<'PY'
import re
try:
    raw = open('/home/xion/.git-credentials').read().strip()
    m = re.search(r'https://[^:]+:([^@]+)@github\.com', raw)
    print(m.group(1) if m else '')
except Exception:
    print('')
PY
)
  export GITHUB_TOKEN
fi

# publish_issue() needs the repo slug; Actions sets this automatically.
export GITHUB_REPOSITORY="${GITHUB_REPOSITORY:-vedanshio/cash-register}"

mkdir -p ops
{
  echo "=== $(date -u +%FT%TZ) local ops run ==="
  python3 ops/worker.py
  rc=$?
  echo "worker exit $rc"

  git add ops/DIGEST.md ops/state.json
  if git diff --cached --quiet; then
    echo "no ops changes to commit"
  else
    git commit -m "ops: local keyed run $(date -u +%FT%TZ)" >/dev/null
    # A conflicting pull must not leave the checkout mid-rebase; the old
    # `|| true` did exactly that and silently blocked every later push.
    if ! git pull --rebase --autostash origin main >/dev/null 2>&1; then
      echo "pull --rebase failed; aborting rebase to keep checkout usable"
      git rebase --abort >/dev/null 2>&1 || true
    fi
    git push origin HEAD:main >/dev/null 2>&1 || echo "push failed (will retry next hour)"
  fi
} >> ops/cron.log 2>&1

# keep the log bounded
if [ -f ops/cron.log ] && [ "$(wc -l < ops/cron.log)" -gt 4000 ]; then
  tail -n 2000 ops/cron.log > ops/cron.log.tmp && mv ops/cron.log.tmp ops/cron.log
fi
exit 0
