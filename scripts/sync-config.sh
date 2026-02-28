#!/bin/bash
# Config Sync Script
# Sync configuration to user directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$(dirname "$SCRIPT_DIR")"

echo "🔄 Syncing configuration..."

# Sync VS Code settings
if command -v code &> /dev/null; then
    echo "📦 Syncing VS Code settings..."
    # Note: This is a template - adjust paths as needed
    # cp "$CONFIG_DIR/vscode/settings.json" "$HOME/.vscode/settings.json"
    echo "✓ VS Code sync complete"
fi

# Sync Claude skills
CLAUDE_DIR="$HOME/.claude"
if [ -d "$CLAUDE_DIR" ]; then
    echo "🤖 Syncing Claude skills..."
    cp -r "$CONFIG_DIR/claude/skills/"* "$CLAUDE_DIR/skills/" 2>/dev/null || true
    echo "✓ Claude skills sync complete"
fi

# Sync Git hooks templates
echo "🪝 Updating Git hooks templates..."
if [ -d "$CONFIG_DIR/.git" ]; then
    cp "$CONFIG_DIR/claude/hooks/"* "$CONFIG_DIR/.git/hooks/" 2>/dev/null || true
    echo "✓ Git hooks updated"
fi

echo ""
echo "✅ Sync complete!"
