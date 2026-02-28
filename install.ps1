# Team Claude Config - Installation Script (Windows PowerShell)
# Usage: .\install.ps1

Write-Host "🚀 Team Claude Config Installer" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ConfigDir = $ScriptDir

# Check if running on Windows
if ($env:OS -ne "Windows_NT") {
    Write-Host "✗ This script is for Windows only" -ForegroundColor Red
    exit 1
}

Write-Host "✓ Detected Windows" -ForegroundColor Green

# Create .env from example if not exists
$EnvFile = Join-Path $ConfigDir ".env"
$EnvExample = Join-Path $ConfigDir ".env.example"

if (-not (Test-Path $EnvFile)) {
    Write-Host "📝 Creating .env from template..." -ForegroundColor Yellow
    Copy-Item $EnvExample $EnvFile
    Write-Host "✓ .env created - Please edit with your values" -ForegroundColor Green
} else {
    Write-Host "✓ .env already exists" -ForegroundColor Green
}

# Check for VS Code
$vscodePath = Get-Command code -ErrorAction SilentlyContinue
if ($vscodePath) {
    Write-Host "📦 VS Code detected" -ForegroundColor Yellow
    # Install extensions if extensions.json exists
    $extensionsFile = Join-Path $ConfigDir "vscode/extensions.json"
    if (Test-Path $extensionsFile) {
        Write-Host "✓ VS Code extensions ready to install" -ForegroundColor Green
    }
}

# Setup Claude user directory
Write-Host "📋 Setting up Claude skills..." -ForegroundColor Yellow
$ClaudeUserDir = Join-Path $env:USERPROFILE ".claude"
if (-not (Test-Path $ClaudeUserDir)) {
    New-Item -ItemType Directory -Force -Path $ClaudeUserDir | Out-Null
}

Write-Host ""
Write-Host "✅ Installation complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Edit .env with your configuration"
Write-Host "2. Run .\validate.sh to verify setup"
Write-Host "3. Check docs/onboarding.md for usage guide"
