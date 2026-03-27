#!/usr/bin/env bash
# Install script for markitdown-mcp server
# This script installs the markitdown-mcp package and its dependencies.

set -e

echo "=== Installing markitdown-mcp ==="

# Check Python version
PYTHON_CMD=""
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
elif command -v python &> /dev/null; then
    PYTHON_CMD="python"
else
    echo "Error: Python 3.10+ is required but not found."
    exit 1
fi

PYTHON_VERSION=$($PYTHON_CMD --version 2>&1 | awk '{print $2}')
PYTHON_MAJOR=$(echo "$PYTHON_VERSION" | cut -d. -f1)
PYTHON_MINOR=$(echo "$PYTHON_VERSION" | cut -d. -f2)

if [ "$PYTHON_MAJOR" -lt 3 ] || { [ "$PYTHON_MAJOR" -eq 3 ] && [ "$PYTHON_MINOR" -lt 10 ]; }; then
    echo "Error: Python 3.10+ is required. Found Python $PYTHON_VERSION."
    exit 1
fi

echo "Found Python $PYTHON_VERSION"

# Determine pip command
PIP_CMD=""
if command -v pip3 &> /dev/null; then
    PIP_CMD="pip3"
elif command -v pip &> /dev/null; then
    PIP_CMD="pip"
else
    echo "Error: pip is required but not found."
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Install markitdown with all optional dependencies
echo "Installing markitdown[all]..."
$PIP_CMD install -e "$SCRIPT_DIR/packages/markitdown[all]"

# Install markitdown-mcp
echo "Installing markitdown-mcp..."
$PIP_CMD install -e "$SCRIPT_DIR/packages/markitdown-mcp"

echo ""
echo "=== Installation complete ==="
echo ""
echo "Usage:"
echo "  markitdown-mcp              # Run with STDIO transport (default)"
echo "  markitdown-mcp --http       # Run with Streamable HTTP/SSE on port 3001"
echo "  markitdown-mcp --help       # Show all options"
echo ""
echo "To use with Claude Desktop, add the following to claude_desktop_config.json:"
echo '  {'
echo '    "mcpServers": {'
echo '      "markitdown": {'
echo '        "command": "markitdown-mcp"'
echo '      }'
echo '    }'
echo '  }'
