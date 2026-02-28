#!/bin/bash
# Check Updates Script
# Check for configuration updates

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$(dirname "$SCRIPT_DIR")"

echo "🔍 Checking for updates..."

if [ -d "$CONFIG_DIR/.git" ]; then
    cd "$CONFIG_DIR"
    
    git fetch origin
    
    LOCAL=$(git rev-parse HEAD)
    REMOTE=$(git rev-parse origin/main 2>/dev/null || git rev-parse origin/master 2>/dev/null || echo "")
    
    if [ -n "$REMOTE" ] && [ "$LOCAL" != "$REMOTE" ]; then
        echo "⬇️  Updates available!"
        echo ""
        echo "Local:  $LOCAL"
        echo "Remote: $REMOTE"
        echo ""
        echo "Run ./update.sh to update"
    else
        echo "✓ Up to date"
    fi
else
    echo "⚠️  Not a git repository"
fi
