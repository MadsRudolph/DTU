#!/bin/bash
# Exam-day rehearsal for 34840 without touching Wi-Fi: runs MATLAB inside a network
# namespace that has NO internet (loopback only, like Wi-Fi off), then
#   1. turns a small test script into a live script and exports it to PDF (the hand-in route),
#   2. runs toolkit/run_all_checks.
# Usage:  bash offline_check.sh          (from anywhere; takes about a minute)
# Output: offline_test/Offline_test.pdf and offline_test/matlab.log in this folder.
# Still do the real test once with Wi-Fi off: this checks MATLAB's licence and the
# toolkit, not the laptop's battery, camera or Learn upload.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="$HERE/offline_test"
mkdir -p "$OUT"
cat > "$OUT/Offline_test.m" <<'EOF'
%% 34840 hand-in pipeline test (offline)
rho = 1.2
c = 343
%% Problem 1.1 - mass law
% $$R_0 = 20\log_{10}\frac{\omega m}{2\rho c}$$
m = 230; f = 500;
R0 = 20*log10(2*pi*f*m/(2*rho*c))
% Answer 1.1: R0 = 58.9 dB
%% Problem 1.2 - a figure
f = logspace(2, 3.5, 50);
figure; semilogx(f, 20*log10(2*pi*f*m/(2*rho*c))); grid on; xlabel('f (Hz)'); ylabel('R_0 (dB)')
EOF
unshare -rn bash -c '
  ip link set lo up 2>/dev/null
  if ping -c1 -W1 1.1.1.1 >/dev/null 2>&1; then echo "WARNING: internet is reachable, the test is not offline"; else echo "No internet inside the test (as on exam day)."; fi
  cd "'"$OUT"'"
  timeout 900 matlab -batch "addpath('"'"'$0'"'"'); matlab.internal.liveeditor.openAndSave('"'"'Offline_test.m'"'"','"'"'Offline_test.mlx'"'"'); make_handin_pdf('"'"'Offline_test.mlx'"'"'); cd('"'"'$1'"'"'); run_all_checks" > matlab.log 2>&1 < /dev/null
  echo "MATLAB exit code $?"
' "$HERE/matlab" "$HERE/toolkit"
grep -E "Wrote|checks passed|FAIL|icens" "$OUT/matlab.log"
[ -f "$OUT/Offline_test.pdf" ] && echo "PDF OK: $OUT/Offline_test.pdf" || echo "NO PDF - see $OUT/matlab.log"
