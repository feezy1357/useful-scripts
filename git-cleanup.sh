#!/bin/bash
# Git Cleanup Utility - clean up merged branches and optimize repo
# Usage: ./git-cleanup.sh

set -e
echo '🧹 Git Repository Cleanup'
echo '========================'

# Clean merged branches
echo '🌿 Cleaning merged branches...'
MERGED=$(git branch --merged main 2>/dev/null | grep -v 'main\|*' || true)
if [ -n "$MERGED" ]; then
    echo "$MERGED" | xargs -r git branch -d 2>/dev/null || true
    echo '✅ Cleaned merged branches'
else
    echo '  No merged branches to clean'
fi

# Optimize
echo ''
echo '⚡ Optimizing repository...'
git gc --aggressive --prune=now 2>/dev/null || true
echo '✅ Repository optimized'
echo ''
echo '✅ Cleanup complete!'

# Support: https://feezy1357.github.io/tools-collection/
