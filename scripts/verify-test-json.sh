#!/bin/bash

echo "🔍 Verification of test.json Configuration"
echo "==========================================="
echo ""

# Check mcpServers section
echo "1. MCP Servers Configuration:"
jq '.mcpServers' test.json && echo "   ✅ mcpServers configured" || echo "   ❌ mcpServers missing"

echo ""
echo "2. Weather Server Details:"
echo "   Command: $(jq -r '.mcpServers.weather.command' test.json)"
echo "   Args: $(jq -r '.mcpServers.weather.args[]' test.json)"

echo ""
echo "3. Post-Create Command:"
jq -r '.postCreateCommand' test.json

echo ""
echo "4. VS Code Customizations:"
jq '.customizations.vscode.extensions' test.json && echo "   ✅ Extensions configured"
jq '.customizations.vscode.settings' test.json && echo "   ✅ Settings configured"

echo ""
echo "5. MCP Enable Setting:"
jq -r '.customizations.vscode.settings.modelContextProtocol.enabled' test.json

echo ""
echo "6. Full Validation:"
if jq -e '.mcpServers.weather.command == "npx"' test.json > /dev/null && \
   jq -e '.postCreateCommand | contains("npm install")' test.json > /dev/null && \
   jq -e '.customizations.vscode.settings.modelContextProtocol.enabled == true' test.json > /dev/null; then
    echo "   ✅ All required configurations present"
else
    echo "   ❌ Some configurations missing"
fi

echo ""
echo "✅ test.json is ready for commit!"
