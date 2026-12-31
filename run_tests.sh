#!/usr/bin/env bash
# Build and test the guessing game.
# Needs only bash, gcc and standard coreutils.

set -u
REPO="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

FAIL=""
fail() {
    if [ -z "$FAIL" ]; then
        FAIL="$1"
    fi
}
has() {
    if ! grep -Fq -- "$2" "$1"; then
        fail "missing output: $2"
    fi
}

COMPILED=1
if ! gcc -Wall -Wextra -std=c11 "$REPO/Guess number game.c" -o "$TMP/guess" >"$TMP/cc.txt" 2>&1; then
    COMPILED=0
    fail "compile failed: $(head -n 1 "$TMP/cc.txt")"
elif [ -s "$TMP/cc.txt" ]; then
    COMPILED=0
    fail "compiler warning: $(head -n 1 "$TMP/cc.txt")"
fi

if [ "$COMPILED" = 1 ]; then
    # Non-numeric input, then end of input.
    printf 'abc\nxyz\n' >"$TMP/in1.txt"
    timeout 5 "$TMP/guess" <"$TMP/in1.txt" >"$TMP/out1.txt" 2>&1
    rc=$?
    [ "$rc" -eq 0 ] || fail "non-numeric input: expected exit 0, got $rc"
    has "$TMP/out1.txt" "Invalid input!"
    has "$TMP/out1.txt" "Try again"
    has "$TMP/out1.txt" "9 attempts remaining"
    has "$TMP/out1.txt" "8 attempts remaining"
    has "$TMP/out1.txt" "Game Over!"
    has "$TMP/out1.txt" "The number was"

    # End of input at once (no guesses).
    : >"$TMP/in2.txt"
    timeout 5 "$TMP/guess" <"$TMP/in2.txt" >"$TMP/out2.txt" 2>&1
    rc=$?
    [ "$rc" -eq 0 ] || fail "end of input: expected exit 0, got $rc"
    has "$TMP/out2.txt" "Invalid input!"
    has "$TMP/out2.txt" "Game Over!"
    has "$TMP/out2.txt" "The number was"
fi

if [ -z "$FAIL" ]; then
    echo "PASS Guess number game.c"
    echo
    echo "1 passed, 0 failed"
    exit 0
else
    echo "FAIL Guess number game.c: $FAIL"
    echo
    echo "0 passed, 1 failed"
    exit 1
fi
