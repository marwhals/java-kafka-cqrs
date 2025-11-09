#!/bin/bash

OUTFILE="commits.md"

echo "# Git Commit History" > "$OUTFILE"
echo "" >> "$OUTFILE"

git log --reverse --pretty=format:"- %s%n" >> "$OUTFILE"

echo "Commit messages saved to $OUTFILE"