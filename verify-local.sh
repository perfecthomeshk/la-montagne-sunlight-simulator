#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

host="${HOST:-127.0.0.1}"
port="${1:-8123}"
failures=0

ok() {
  printf 'OK   %s\n' "$1"
}

warn() {
  printf 'WARN %s\n' "$1"
}

fail() {
  printf 'FAIL %s\n' "$1"
  failures=$((failures + 1))
}

check_file() {
  local path="$1"
  if [[ -f "$path" ]]; then
    ok "file exists: $path"
  else
    fail "missing file: $path"
  fi
}

check_sha256() {
  local expected="$1"
  local path="$2"
  local actual

  if ! command -v shasum >/dev/null 2>&1; then
    warn "shasum not found; skipped checksum for $path"
    return
  fi

  actual="$(shasum -a 256 "$path" | awk '{print $1}')"
  if [[ "$actual" == "$expected" ]]; then
    ok "checksum matches: $path"
  else
    fail "checksum mismatch: $path"
    printf '     expected %s\n' "$expected"
    printf '     actual   %s\n' "$actual"
  fi
}

echo "Building Sunlight Simulator local verification"
echo

check_file "index.html"
check_file "la-montagne.html"
check_file "editor.html"
check_file "js/viewer.js"
check_file "js/editor.js"
check_file "css/viewer.css"
check_file "css/editor.css"
check_file "examples/sample_data.js"
check_file "examples/la_montagne_refined.json"
check_file "examples/la_montagne_rough.json"
check_file "vendor/three-r128.min.js"
check_file "vendor/OrbitControls-r128.js"

echo
if grep -q 'vendor/three-r128.min.js' index.html &&
   grep -q 'vendor/OrbitControls-r128.js' index.html; then
  ok "index.html uses local vendor scripts"
else
  fail "index.html does not reference both local vendor scripts"
fi

if grep -Eq 'cdnjs|cdn\.jsdelivr' index.html; then
  fail "index.html still contains runtime CDN script references"
else
  ok "index.html has no runtime CDN script references"
fi

if grep -q 'examples/la_montagne_refined.json' la-montagne.html; then
  ok "la-montagne.html opens the refined model"
else
  fail "la-montagne.html does not point to the refined model"
fi

echo
check_sha256 "9274bbcec8d96168626c732b5d31c775aa8cfb7eaa0599bec0c175908a2c1ce2" "vendor/three-r128.min.js"
check_sha256 "02bb4ade710f3e607329e37a21f098bc3ac70eb6e33daf8a65e79f4db785e7b2" "vendor/OrbitControls-r128.js"

echo
if command -v lsof >/dev/null 2>&1; then
  if lsof -nP -iTCP:"${port}" -sTCP:LISTEN >/dev/null 2>&1; then
    ok "local server is listening on TCP port ${port}"
  else
    warn "no local server listener found on TCP port ${port}"
    warn "start it with: ./start-local.sh ${port}"
  fi
elif command -v curl >/dev/null 2>&1; then
  http_ok=0
  for _ in 1 2 3; do
    if curl -sS -I "http://${host}:${port}/index.html" >/dev/null 2>&1; then
      http_ok=1
      break
    fi
    sleep 1
  done

  if (( http_ok == 1 )); then
    ok "viewer responds: http://${host}:${port}/index.html"
  else
    warn "viewer did not respond on http://${host}:${port}/index.html"
    warn "start it with: ./start-local.sh ${port}"
  fi
else
  warn "lsof and curl not found; skipped local server check"
fi

echo
if (( failures > 0 )); then
  printf 'Verification failed with %d issue(s).\n' "$failures"
  exit 1
fi

echo "Verification passed."
