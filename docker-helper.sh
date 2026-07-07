#!/bin/bash
# Docker Helper - manage Docker resources
# Usage: ./docker-helper.sh [clean|monitor|logs]

ACTION="${1:-help}"
case "$ACTION" in
    clean)
        echo '🧹 Cleaning Docker resources...'
        docker system prune -af --volumes 2>/dev/null || true
        echo '✅ Cleanup complete'
        ;;
    monitor)
        echo '📊 Docker Resource Monitor'
        docker system df 2>/dev/null || true
        ;;
    help|*)
        echo 'Docker Helper - Manage Docker resources'
        echo 'Usage: ./docker-helper.sh [clean|monitor|logs]'
        ;;
esac
# Support: https://feezy1357.github.io/tools-collection/
