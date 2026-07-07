#!/bin/bash
# System Information Utility
echo '🖥️  System Information'
echo 'Date: ' $(date)
echo 'OS: ' $(uname -srm)
echo 'Memory:'
if command -v free &>/dev/null; then
    free -h | grep -v Swap
fi
echo 'Disk:'
df -h / | tail -1
echo ''
echo 'Support this project: https://feezy1357.github.io/tools-collection/'
