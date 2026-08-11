#!/usr/bin/env bash
# Print a friendly greeting for the given name.
greet() {
    local name="$1"
    name="$(echo -n "$name" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
    if [[ -z "$name" ]]; then
        echo "Hello, there!"
    else
        echo "Hello, ${name}!"
    fi
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    greet "$1"
fi
