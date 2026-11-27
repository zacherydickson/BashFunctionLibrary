#!/bin/bash

set -euo pipefail

EXEC_DIR=$(dirname "$(readlink -f "$0")");

function main {
    if [ "$#" -lt 1 ]; then
        >&2 echo -e "=== Zachery Dickson's Bash Tool Kit Dispatcher ===\n" \
                    "\tUsage: $(basename "$0") command [args]\n" \
                    "\tAvailable tools:"
        list_tools
        exit 1;
    fi
    local tool=$1;shift;
    cmd="$EXEC_DIR/functions/$tool.sh"
    if [ -x "$cmd" ]; then
        "$cmd" "$@"
    else 
        >&2 echo -e "[ERROR] Unrecognized tool ($tool)\n" \
                    "Available Tools:"
        list_tools
    fi
}

function list_tools {
    find "$EXEC_DIR/functions/" -name "*.sh" -exec basename {} .sh \; |
        sort -u | pr -4t 1>&2
}

if [ "${BASH_SOURCE[0]}" == "${0}" ]; then
    main "$@"
fi
