#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
source greet.sh

fail=0

assert_eq() {
    local desc="$1" expected="$2" actual="$3"
    if [[ "$expected" != "$actual" ]]; then
        echo "FAIL: $desc (expected '$expected', got '$actual')"
        fail=1
    else
        echo "PASS: $desc"
    fi
}

assert_eq "greets a name" "Hello, Ada!" "$(greet "Ada")"
assert_eq "strips whitespace" "Hello, Grace!" "$(greet "  Grace  ")"
assert_eq "handles empty name" "Hello, there!" "$(greet "")"

exit $fail
