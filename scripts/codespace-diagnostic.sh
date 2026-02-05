#!/bin/bash

# MCP Weather Server - Codespace Diagnostic Script
# Run this in your Codespace to diagnose MCP not loading issues

echo ""
echo "╔════════════════════════════════════════════╗"
echo "║  MCP Weather Server - Diagnostics         ║"
echo "╚════════════════════════════════════════════╝"
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Counter
PASS=0
FAIL=0

# Test 1: Node.js & npm
echo "📋 Test 1: Node.js & npm Installation"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if command -v node &> /dev/null; then
    NODE_VER=$(node --version)
    echo -e "${GREEN}✅ Node.js installed: $NODE_VER${NC}"
    PASS=$((PASS+1))
else
    echo -e "${RED}❌ Node.js not found${NC}"
    FAIL=$((FAIL+1))
fi

if command -v npm &> /dev/null; then
    NPM_VER=$(npm --version)
    echo -e "${GREEN}✅ npm installed: v$NPM_VER${NC}"
    PASS=$((PASS+1))
else
    echo -e "${RED}❌ npm not found${NC}"
    FAIL=$((FAIL+1))
fi

echo ""

# Test 2: Package installed locally
echo "📦 Test 2: Local Package Installation"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ -f "package-lock.json" ]; then
    echo -e "${GREEN}✅ package-lock.json exists${NC}"
    PASS=$((PASS+1))
else
    echo -e "${YELLOW}⚠️  package-lock.json not found (npm install may not have run)${NC}"
fi

if npm list @yuv24793/mcp-weather-server &> /dev/null; then
    PKG_VER=$(npm list @yuv24793/mcp-weather-server 2>/dev/null | grep "@yuv24793/mcp-weather-server@" | head -1 | sed 's/.*@//' | awk '{print $1}')
    echo -e "${GREEN}✅ Package installed: v${PKG_VER}${NC}"
    PASS=$((PASS+1))
else
    echo -e "${RED}❌ Package NOT installed locally${NC}"
    echo "   Run: npm install"
    FAIL=$((FAIL+1))
fi

echo ""

# Test 3: npm registry access
echo "🌐 Test 3: npm Registry Connectivity"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if npm info @yuv24793/mcp-weather-server version &> /dev/null; then
    REGISTRY_VER=$(npm info @yuv24793/mcp-weather-server version 2>/dev/null)
    echo -e "${GREEN}✅ Registry accessible: Latest version $REGISTRY_VER${NC}"
    PASS=$((PASS+1))
else
    echo -e "${RED}❌ Cannot reach npm registry${NC}"
    echo "   Check: Internet connection, firewall, proxy"
    FAIL=$((FAIL+1))
fi

echo ""

# Test 4: npx command
echo "⚙️  Test 4: npx Command Test"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if command -v npx &> /dev/null; then
    echo -e "${GREEN}✅ npx is available${NC}"
    PASS=$((PASS+1))
    
    # Try to run the server briefly
    echo "   Testing server startup (3 second timeout)..."
    TIMEOUT=3
    if timeout $TIMEOUT npx -y @yuv24793/mcp-weather-server 2>&1 | grep -q "Weather MCP Server running"; then
        echo -e "${GREEN}   ✅ Server starts successfully!${NC}"
        PASS=$((PASS+1))
    else
        echo -e "${YELLOW}   ⚠️  Server startup test inconclusive${NC}"
        echo "   Run manually: npx @yuv24793/mcp-weather-server"
    fi
else
    echo -e "${RED}❌ npx not found${NC}"
    FAIL=$((FAIL+1))
fi

echo ""

# Test 5: VS Code Extensions
echo "🔌 Test 5: VS Code Extensions"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if command -v code &> /dev/null; then
    echo "   Checking installed extensions..."
    
    if code --list-extensions 2>/dev/null | grep -q "GitHub.copilot"; then
        echo -e "${GREEN}   ✅ GitHub.copilot installed${NC}"
        PASS=$((PASS+1))
    else
        echo -e "${RED}   ❌ GitHub.copilot NOT installed${NC}"
        FAIL=$((FAIL+1))
    fi
    
    if code --list-extensions 2>/dev/null | grep -q "GitHub.copilot-chat"; then
        echo -e "${GREEN}   ✅ GitHub.copilot-chat installed${NC}"
        PASS=$((PASS+1))
    else
        echo -e "${RED}   ❌ GitHub.copilot-chat NOT installed${NC}"
        FAIL=$((FAIL+1))
    fi
else
    echo -e "${YELLOW}⚠️  code CLI not available${NC}"
    echo "   (Extensions may still be installed in VS Code)"
fi

echo ""

# Test 6: .devcontainer.json validity
echo "📄 Test 6: Configuration Files"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ -f ".devcontainer/devcontainer.json" ]; then
    if jq empty .devcontainer/devcontainer.json 2>/dev/null; then
        echo -e "${GREEN}✅ .devcontainer/devcontainer.json is valid JSON${NC}"
        
        if jq -e '.mcpServers.weather' .devcontainer/devcontainer.json &>/dev/null; then
            echo -e "${GREEN}   ✅ MCP weather server configured${NC}"
            PASS=$((PASS+1))
        else
            echo -e "${RED}   ❌ MCP server not configured in devcontainer${NC}"
            FAIL=$((FAIL+1))
        fi
    else
        echo -e "${RED}❌ .devcontainer/devcontainer.json has invalid JSON${NC}"
        FAIL=$((FAIL+1))
    fi
else
    echo -e "${YELLOW}⚠️  .devcontainer/devcontainer.json not found${NC}"
fi

echo ""
echo "test.json check:"
if [ -f "test.json" ]; then
    if jq empty test.json 2>/dev/null; then
        echo -e "${GREEN}✅ test.json is valid JSON${NC}"
        PASS=$((PASS+1))
    else
        echo -e "${RED}❌ test.json has invalid JSON${NC}"
        FAIL=$((FAIL+1))
    fi
fi

echo ""

# Summary
echo "════════════════════════════════════════════"
echo "📊 Summary"
echo "════════════════════════════════════════════"
echo -e "${GREEN}✅ Passed: $PASS${NC}"
echo -e "${RED}❌ Failed: $FAIL${NC}"
echo ""

if [ $FAIL -eq 0 ]; then
    echo -e "${GREEN}🎉 All checks passed!${NC}"
    echo ""
    echo "Next steps:"
    echo "1. Reload VS Code (F1 → Reload Window)"
    echo "2. Open Copilot Chat (Ctrl+Shift+I)"
    echo "3. Try: @weather Get alerts for CA"
    echo ""
    exit 0
else
    echo -e "${RED}⚠️  Some checks failed${NC}"
    echo ""
    echo "Recommended fixes:"
    if ! npm list @yuv24793/mcp-weather-server &> /dev/null; then
        echo "1. Install package: npm install"
    fi
    if [ $FAIL -gt 0 ]; then
        echo "2. See CODESPACE_TROUBLESHOOTING.md for detailed help"
        echo "3. Consider rebuilding Codespace from scratch"
    fi
    echo ""
    exit 1
fi
