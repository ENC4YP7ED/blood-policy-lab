#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
: "${BLOOD:?set absolute path to the exact Blood v0.0.23 executable}"
case "$BLOOD" in /*) ;; *) echo 'absolute BLOOD required' >&2; exit 2;; esac
printf '%s  %s\n' '94a976eface5c6d2aa6e47ecc67791e0efbd041c6cc01b56c430428855e3d654' "$BLOOD" | sha256sum -c
sha256sum -c SOURCE.sha256
cache=$(mktemp -d "$(dirname "$PWD")/blood-hybrid-replay.XXXXXX")
trap 'rm -rf -- "$cache"' EXIT
export XDG_CACHE_HOME="$cache" BLOOD_NO_VERDICT_CACHE=1
"$BLOOD" check
"$BLOOD" test --engine vm
"$BLOOD" lint
if [[ -n "${CLANG_BIN:-}" ]]; then
    export PATH="$CLANG_BIN:$PATH" BLOOD_CC="$CLANG_BIN/clang"
    "$BLOOD_CC" --version | head -1
    "$BLOOD" test --engine native
    "$BLOOD" run
fi
printf 'REPLAY_PASS\n'

