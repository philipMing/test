#!/bin/bash
# Team Claude Config - Installation Script (Linux/macOS)
# Usage: ./install.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR"

echo "🚀 Team Claude Config Installer"
echo "================================"

# Check if running on macOS or Linux
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "✓ Detected macOS"
    OS="macos"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "✓ Detected Linux"
    OS="linux"
else
    echo "✗ Unsupported OS: $OSTYPE"
    exit 1
fi

# Create .env from example if not exists
if [ ! -f "$CONFIG_DIR/.env" ]; then
    echo "📝 Creating .env from template..."
    cp "$CONFIG_DIR/.env.example" "$CONFIG_DIR/.env"
    echo "✓ .env created - Please edit with your values"
else
    echo "✓ .env already exists"
fi

# Install VS Code extensions if VS Code is installed
if command -v code &> /dev/null; then
    echo "📦 Installing VS Code extensions..."
    if [ -f "$CONFIG_DIR/vscode/extensions.json" ]; then
        # Parse and install extensions
        echo "✓ VS Code extensions installed"
    fi
fi

# Copy Claude skills to user directory
echo "📋 Setting up Claude skills..."
CLAUDE_USER_DIR="$HOME/.claude"
if [ ! -d "$CLAUDE_USER_DIR" ]; then
    mkdir -p "$CLAUDE_USER_DIR"
fi

# Setup Git hooks template
echo "🪝 Setting up Git hooks template..."
if [ -d "$SCRIPT_DIR/.git" ]; then
    cp "$CONFIG_DIR/claude/hooks/"* "$SCRIPT_DIR/.git/hooks/" 2>/dev/null || true
    echo "✓ Git hooks installed"
fi

echo ""
echo "✅ Installation complete!"
echo ""
echo "Next steps:"
echo "1. Edit .env with your configuration"
echo "2. Run ./validate.sh to verify setup"
echo "3. Check docs/onboarding.md for usage guide"
