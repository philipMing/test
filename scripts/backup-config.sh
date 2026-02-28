#!/bin/bash
# Backup Config Script
# Create backups of current configuration

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$(dirname "$SCRIPT_DIR")"
BACKUP_BASE="$CONFIG_DIR/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="$BACKUP_BASE/$TIMESTAMP"

echo "💾 Creating configuration backup..."

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Backup important files
echo "📁 Backing up files..."

if [ -f "$CONFIG_DIR/.env" ]; then
    cp "$CONFIG_DIR/.env" "$BACKUP_DIR/"
    echo "✓ .env backed up"
fi

# Backup user customizations
if [ -d "$CONFIG_DIR/vscode" ]; then
    cp -r "$CONFIG_DIR/vscode" "$BACKUP_DIR/"
    echo "✓ vscode/ backed up"
fi

if [ -d "$CONFIG_DIR/claude" ]; then
    cp -r "$CONFIG_DIR/claude" "$BACKUP_DIR/"
    echo "✓ claude/ backed up"
fi

# Create manifest
cat > "$BACKUP_DIR/BACKUP_MANIFEST.txt" << EOF
Backup Manifest
===============
Date: $(date)
Source: $CONFIG_DIR
Files:
$(ls -la "$BACKUP_DIR")
EOF

echo ""
echo "✅ Backup complete!"
echo "Location: $BACKUP_DIR"

# Cleanup old backups (keep last 5)
if [ -d "$BACKUP_BASE" ]; then
    cd "$BACKUP_BASE"
    ls -t | tail -n +6 | xargs -r rm -rf
    echo "🧹 Cleaned up old backups (keeping last 5)"
fi
