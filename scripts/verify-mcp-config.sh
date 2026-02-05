#!/bin/bash

# MCP Weather Server - Codespace Verification Script
# This script validates that the MCP weather server is properly configured

echo "=========================================="
echo "MCP Weather Server - Configuration Check"
echo "=========================================="
echo ""

# 1. Check if test.json exists
echo "[1/5] Checking test.json exists..."
if [ -f "test.json" ]; then
    echo "✅ test.json found"
else
    echo "❌ test.json not found"
    exit 1
fi

# 2. Validate JSON format
echo "[2/5] Validating JSON format..."
if jq empty test.json 2>/dev/null; then
    echo "✅ JSON is valid"
else
    echo "❌ JSON format is invalid"
    exit 1
fi

# 3. Check for mcpServers configuration
echo "[3/5] Checking for mcpServers configuration..."
if jq '.mcpServers.weather' test.json > /dev/null 2>&1; then
    echo "✅ mcpServers.weather found"
    echo "   Command: $(jq -r '.mcpServers.weather.command' test.json)"
    echo "   Args: $(jq -r '.mcpServers.weather.args[]' test.json | tr '\n' ' ')"
else
    echo "❌ mcpServers.weather not found"
    exit 1
fi

# 4. Check for Copilot extensions
echo "[4/5] Checking for Copilot extensions..."
if jq '.customizations.vscode.extensions[]' test.json | grep -q "copilot"; then
    echo "✅ Copilot extensions configured"
    jq '.customizations.vscode.extensions[]' test.json
else
    echo "❌ Copilot extensions not found"
    exit 1
fi

# 5. Test MCP server availability
echo "[5/5] Testing MCP server availability..."
if npm info @yuv24793/mcp-weather-server > /dev/null 2>&1; then
    echo "✅ npm package @yuv24793/mcp-weather-server is available"
    echo "   Version: $(npm info @yuv24793/mcp-weather-server version)"
else
    echo "⚠️  npm package check failed (may need network access)"
fi

echo ""
echo "=========================================="
echo "✅ Configuration verification complete!"
echo "=========================================="
echo ""
echo "Next Steps:"
echo "1. Commit test.json to repository"
echo "2. Create new Codespace using this config"
echo "3. Verify @weather command works in Copilot Chat"
echo ""
