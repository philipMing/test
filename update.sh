#!/bin/bash
# Team Claude Config - Update Script
# Usage: ./update.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR"

echo "🔄 Team Claude Config Updater"
echo "=============================="

# Check for git repository
if [ -d "$CONFIG_DIR/.git" ]; then
    echo "📡 Checking for updates..."
    cd "$CONFIG_DIR"
    git fetch origin
    
    LOCAL=$(git rev-parse HEAD)
    REMOTE=$(git rev-parse origin/main 2>/dev/null || git rev-parse origin/master 2>/dev/null || echo "")
    
    if [ -n "$REMOTE" ] && [ "$LOCAL" != "$REMOTE" ]; then
        echo "⬇️  Updates available, pulling..."
        git pull
        echo "✓ Updated to latest version"
    else
        echo "✓ Already up to date"
    fi
else
    echo "⚠️  Not a git repository, skipping update check"
fi

# Backup current config
BACKUP_DIR="$CONFIG_DIR/backups/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "💾 Backing up current configuration..."
cp -r "$CONFIG_DIR/.env" "$BACKUP_DIR/" 2>/dev/null || true

echo ""
echo "✅ Update complete!"
echo "Backup saved to: $BACKUP_DIR"
