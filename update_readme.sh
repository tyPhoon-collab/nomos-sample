#!/bin/bash

# This script updates the README.md file if the feature flag is enabled.

set -e

FILE_PATH="README.md"
OLD_LINE="Nomos is a self-evolving protocol"
NEW_LINE="Nomos is a self-evolving protocol [TEST LINE]"
LOG_FILE="audit.log"

# RD-1: Check if the feature flag is enabled
if [ "$FEATURE_FLAG_README_UPDATE_TESTLINE" != "true" ]; then
  echo "Feature flag FEATURE_FLAG_README_UPDATE_TESTLINE is not enabled. Skipping update."
  exit 0
fi

echo "Feature flag is enabled. Proceeding with README update."

# RD-2: Replace the line in README.md
# Check if the old line exists before replacing
if grep -qF "$OLD_LINE" "$FILE_PATH"; then
  sed -i.bak "s/$OLD_LINE/$NEW_LINE/" "$FILE_PATH"
  rm "${FILE_PATH}.bak" # Clean up backup file
  echo "Successfully updated $FILE_PATH."
else
  echo "Old line not found. No changes made."
  # If the line is already the new one, we can consider it a success for idempotency
  if grep -qF "$NEW_LINE" "$FILE_PATH"; then
    echo "The line is already updated."
  else
    echo "Error: Neither old nor new line found. Check README.md content."
    exit 1
  fi
fi

# RD-3: Log the event
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
COMMIT_HASH=$(git rev-parse HEAD)
INITIATING_ACTION="User/Process with FEATURE_FLAG_README_UPDATE_TESTLINE=true"

LOG_ENTRY="[$TIMESTAMP] - Change initiated by: $INITIATING_ACTION | Commit: $COMMIT_HASH | File: $FILE_PATH | Old: '$OLD_LINE' | New: '$NEW_LINE'"
echo "$LOG_ENTRY" >> "$LOG_FILE"
echo "Event logged to $LOG_FILE."

exit 0
