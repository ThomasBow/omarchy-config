#!/bin/bash



SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Updating configs... at $SCRIPT_DIR"

bash "$SCRIPT_DIR/source-entrypoint.sh"
bash "$SCRIPT_DIR/hypridle-overwrite.sh"


