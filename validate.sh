#!/bin/bash
# Team Claude Config - Validation Script
# Usage: ./validate.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR"

echo "✅ Team Claude Config Validator"
echo "==============================="

ERRORS=0
WARNINGS=0

# Check required files
check_file() {
    if [ -f "$1" ]; then
        echo "✓ $2"
    else
        echo "✗ Missing: $2"
        ((ERRORS++))
    fi
}

# Check required directories
check_dir() {
    if [ -d "$1" ]; then
        echo "✓ $2"
    else
        echo "✗ Missing: $2"
        ((ERRORS++))
    fi
}

echo ""
echo "📁 Checking required files..."
check_file "$CONFIG_DIR/README.md" "README.md"
check_file "$CONFIG_DIR/.editorconfig" ".editorconfig"
check_file "$CONFIG_DIR/.env.example" ".env.example"

echo ""
echo "📂 Checking required directories..."
check_dir "$CONFIG_DIR/vscode" "vscode/"
check_dir "$CONFIG_DIR/cursor" "cursor/"
check_dir "$CONFIG_DIR/claude" "claude/"
check_dir "$CONFIG_DIR/docs" "docs/"

echo ""
echo "🔧 Checking scripts..."
check_file "$CONFIG_DIR/install.sh" "install.sh"
check_file "$CONFIG_DIR/update.sh" "update.sh"
check_file "$CONFIG_DIR/validate.sh" "validate.sh"

echo ""
echo "📋 Checking .env configuration..."
if [ -f "$CONFIG_DIR/.env" ]; then
    echo "✓ .env exists"
    # Check for placeholder values
    if grep -q "your_" "$CONFIG_DIR/.env"; then
        echo "⚠️  .env contains placeholder values - please update"
        ((WARNINGS++))
    fi
else
    echo "⚠️  .env not found - copy .env.example to .env"
    ((WARNINGS++))
fi

echo ""
echo "==============================="
echo "Results: $ERRORS errors, $WARNINGS warnings"

if [ $ERRORS -gt 0 ]; then
    echo "❌ Validation failed"
    exit 1
else
    echo "✅ Validation passed"
    exit 0
fi
