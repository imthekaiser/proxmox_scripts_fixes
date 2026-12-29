#!/bin/bash

# Directory containing your backup scripts. Pass another one as the first argument.
SCRIPTS_DIR="${1:-/usr/local/bin/backups}"

# This script may be in that directory too. Remember it, so that it never starts itself.
SELF=$(realpath "$0")

# Change to the directory
cd "$SCRIPTS_DIR" || exit 1

# Run each script in the directory sequentially
failed=0
for script in *; do
    if [[ "$script" -ef "$SELF" ]]; then
        continue
    elif [[ -x "$script" && -f "$script" ]]; then
        echo "Running $script..."
        ./"$script" || { echo "$script failed."; failed=1; }
    else
        echo "Skipping $script: not an executable file."
    fi
done
exit "$failed"
