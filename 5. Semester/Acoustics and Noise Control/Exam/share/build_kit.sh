#!/bin/bash
# Build the shareable 34840 exam kit: ~/Downloads/34840_Exam_Kit_<date>.zip
#   bash build_kit.sh                 (date = today)
#   bash build_kit.sh --date 2026-11-29
# Needs node, npm, chromium, zip, python3. The npm packages (markdown-it, katex, mermaid,
# puppeteer-core) are installed once into ~/.cache/34840-exam-kit-build, never into the repo.
# Staging happens in $TMPDIR/34840-exam-kit-stage (override with --stage DIR).
# Optional check afterwards: bash build_kit.sh --verify  (runs run_all_checks in the staged kit).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEPS="${KIT_DEPS:-$HOME/.cache/34840-exam-kit-build}"
VERIFY=0; ARGS=()
for a in "$@"; do [ "$a" = "--verify" ] && VERIFY=1 || ARGS+=("$a"); done
mkdir -p "$DEPS"
if [ ! -d "$DEPS/node_modules/puppeteer-core" ] || [ ! -d "$DEPS/node_modules/mermaid" ]; then
  [ -f "$DEPS/package.json" ] || echo '{"name":"kit-build","private":true}' > "$DEPS/package.json"
  (cd "$DEPS" && PUPPETEER_SKIP_DOWNLOAD=1 npm install --no-audit --no-fund markdown-it@14 katex@0.16 mermaid@11 puppeteer-core@24)
fi
node "$HERE/build_kit.mjs" --deps "$DEPS" ${ARGS[@]+"${ARGS[@]}"} | tee "${TMPDIR:-/tmp}/34840-kit-build.log"
if [ "$VERIFY" = 1 ]; then
  STAGE=$(grep -m1 '^Staging in ' "${TMPDIR:-/tmp}/34840-kit-build.log" | sed 's/^Staging in //')
  (cd "$STAGE/02_MATLAB/toolkit" && matlab -batch "run_all_checks" < /dev/null | tail -3)
fi
