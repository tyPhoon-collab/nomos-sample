#!/bin/bash

# This test case verifies the presence of the designated test line in the README file.
# It fails if the expected line is not present.

EXPECTED_LINE="Nomos is a self-evolving protocol [TEST LINE]"
FILE_PATH="README.md"

if grep -qF "$EXPECTED_LINE" "$FILE_PATH"; then
  echo "Test passed: Found the expected line in $FILE_PATH."
  exit 0
else
  echo "Test failed: Did not find the expected line in $FILE_PATH."
  exit 1
fi
