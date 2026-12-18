#!/bin/bash

# ======================================= #
#  OPENTOFU - ENVIRONMENT WRAPPER SCRIPT  #
# ======================================= #

set -euo pipefail

# -----===== VARIABLES =====----- #
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TF_DIR="$SCRIPT_DIR/terraform"

RESOURCE="${1:-}"
COMMAND="${2:-}"

TF_VARS="$SCRIPT_DIR/resources/${RESOURCE}.tfvars"

BASE_URL="https://gitlab.com/api/v4/projects/PROJECT_ID/terraform/state/${RESOURCE}"

# -----===== USAGE =====----- #
usage() {
    echo "Usage: ./tofu.sh <resource> <command>"
    echo ""
    echo "Examples:"
    echo "  ./tofu.sh development plan"
    echo "  ./tofu.sh development apply"
    echo "  ./tofu.sh staging apply"
    echo "  ./tofu.sh production upgrade"
    echo ""
    exit 1
}

# -----===== VALIDATION =====----- #
if [ -z "$RESOURCE" ] || [ -z "$COMMAND" ]; then
    usage
fi

if [ ! -f "$TF_VARS" ]; then
    echo "Error: $TF_VARS not found"
    echo ""
    echo "Available resources:"
    ls -1 "$SCRIPT_DIR/resources/" 2>/dev/null | sed 's/\.tfvars$//' | sed 's/^/  - /'
    exit 1
fi

if [ -z "${TF_HTTP_USERNAME:-}" ] || [ -z "${TF_HTTP_PASSWORD:-}" ]; then
    echo "Error: TF_HTTP_USERNAME and TF_HTTP_PASSWORD must be set"
    exit 1
fi

# -----===== BACKEND CONFIGURATION =====----- #
export TF_HTTP_ADDRESS="$BASE_URL"
export TF_HTTP_LOCK_ADDRESS="${BASE_URL}/lock"
export TF_HTTP_UNLOCK_ADDRESS="${BASE_URL}/lock"
export TF_HTTP_LOCK_METHOD="POST"
export TF_HTTP_UNLOCK_METHOD="DELETE"
export TF_HTTP_RETRY_WAIT_MIN="5"

# -----===== RUNTIME =====----- #
export TF_VAR_environment="$RESOURCE"
cd "$TF_DIR"

echo "========================================="
echo "RESOURCE    : $RESOURCE"
echo "COMMAND     : $COMMAND"
echo "VARS        : $TF_VARS"
echo "========================================="
echo ""

if [ "$COMMAND" = "upgrade" ]; then
    tofu init -reconfigure -upgrade
    exit 0
fi

tofu init -reconfigure
tofu $COMMAND -var-file="$TF_VARS"
echo ""
