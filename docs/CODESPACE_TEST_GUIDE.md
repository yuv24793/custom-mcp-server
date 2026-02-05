# Testing MCP Weather Server in New Codespace

This guide walks through testing the MCP weather server when a new GitHub Codespace is created using `test.json`.

## Verification Results ✅

```
✅ test.json is valid JSON
✅ mcpServers.weather configuration found
✅ Copilot extensions configured
✅ npm package @yuv24793/mcp-weather-server is available (v1.0.2)
```

## Test Steps

### Step 1: Commit Changes
```bash
git add test.json verify-mcp-config.sh
git commit -m "feat: Add MCP weather server configuration to devcontainer"
git push origin main
```

### Step 2: Create New Codespace

#### Option A: Via GitHub UI
1. Go to: `https://github.com/yuv24793/mcp-weather-server`
2. Click **"Code"** → **"Codespaces"** → **"Create codespace on main"**
3. Select config: **`test.json`** (if prompted)
4. Wait 2-3 minutes for Codespace to initialize

#### Option B: Via Command Line
```bash
# Using GitHub CLI
gh codespace create --repo yuv24793/mcp-weather-server --branch main --devcontainer-path test.json
```

### Step 3: Verify MCP Server Started

Once Codespace loads, in the terminal:

```bash
# Option 1: Check if npm installed the package
npm info @yuv24793/mcp-weather-server

# Option 2: Run the server directly to test
node node_modules/@yuv24793/mcp-weather-server/build/index.js

# Expected output:
# Weather MCP Server running on stdio
```

### Step 4: Test in Copilot Chat

In VS Code/Codespaces:

1. **Open Copilot Chat** (press `Ctrl+Shift+I` or `Cmd+Shift+I`)

2. **Test Tool 1: Get Alerts**
   ```
   @weather Get weather alerts for CA
   ```
   
   Expected Response:
   ```
   Active alerts for CA:
   [Alert details from NWS]
   ```
   
   Or:
   ```
   No active alerts for CA
   ```

3. **Test Tool 2: Get Forecast**
   ```
   @weather Get weather forecast for latitude 37.7749, longitude -122.4194
   ```
   
   Expected Response:
   ```
   Forecast for 37.7749, -122.4194:
   Tonight: [forecast details]
   Tomorrow: [forecast details]
   [etc...]
   ```

4. **Test Tool 3: Error Handling**
   ```
   @weather Get forecast for latitude 99, longitude 200
   ```
   
   Expected Response:
   ```
   Failed to retrieve grid point data for coordinates: 99, 200. 
   This location may not be supported by the NWS API (only US locations are supported).
   ```

### Step 5: Check MCP Panel

In VS Code:
1. Look at left sidebar
2. Find **"MCP Servers"** or similar section
3. Verify **"weather"** server shows as **"Connected"** ✅

### Step 6: Document Results

Fill in the validation checklist:

```
Codespace Test Results
=====================

Configuration Loaded:
☐ test.json recognized
☐ MCP servers auto-configured
☐ Copilot extensions installed

Weather Server:
☐ Server started successfully
☐ Appears in MCP panel
☐ @weather prefix works in Copilot Chat

Tool Testing:
☐ get-alerts works (CA alerts)
☐ get-forecast works (San Francisco)
☐ Error handling works (invalid coordinates)
☐ Multiple requests work without issues

Overall Results:
☐ PASS - All tests successful
☐ FAIL - Issues encountered (describe below)

Issues Encountered:
[List any problems found]

Tester Name: ________________
Test Date: ________________
```

## Expected vs Actual Timeline

### Codespace Initialization (2-3 minutes)
- VS Code loads
- Extensions install (Copilot, Copilot Chat)
- Post-create command runs: `npm install`
- MCP server becomes available

### First Request Timing
- Initial request: 1-2 seconds
- Subsequent requests: <1 second
- NWS API latency: 0.5-1.5 seconds

## Troubleshooting

### Issue: `@weather` not appearing in Copilot
**Solution:**
1. Reload VS Code window (F1 → "Reload Window")
2. Re-open Copilot Chat
3. Verify extensions installed: Settings → Extensions → Search "copilot"

### Issue: "Weather: command not found"
**Solution:**
1. Verify post-create command ran:
   ```bash
   npm list @yuv24793/mcp-weather-server
   ```
2. Install manually if needed:
   ```bash
   npm install @yuv24793/mcp-weather-server
   ```

### Issue: Server startup error
**Solution:**
1. Check Node.js version:
   ```bash
   node --version  # Should be 18+
   ```
2. Try running directly:
   ```bash
   npx @yuv24793/mcp-weather-server
   ```
3. Check for network issues (NWS API access)

### Issue: Slow response times
**Solution:**
1. Check network connectivity
2. Verify NWS API status: https://api.weather.gov
3. Try different state codes (don't use territories/invalid codes)

## Next Steps After Successful Test

### If Test PASSES ✅
1. Update documentation with results
2. Share test findings with team
3. Proceed to pilot phase
4. Plan enterprise-wide rollout

### If Test FAILS ❌
1. Document all errors
2. Contact: #mcp-weather-support Slack channel
3. Debug using troubleshooting guide
4. Retry after fixes applied

## Files in This Test

| File | Purpose |
|------|---------|
| `test.json` | Codespace configuration with MCP server |
| `verify-mcp-config.sh` | Script to validate configuration |
| `CODESPACE_TEST_GUIDE.md` | This guide |
| `build/index.js` | Compiled weather server |
| `package.json` | npm package configuration |

## Logs Location

If you need to debug:
```bash
# Copilot Chat logs
~/.vscode-server/data/logs/

# MCP server errors
Check terminal output when running: node build/index.js

# npm logs
~/.npm/_logs/
```

## Quick Reference

| Action | Command |
|--------|---------|
| Start MCP server | `node build/index.js` |
| Test package | `npm info @yuv24793/mcp-weather-server` |
| Install deps | `npm install` |
| Build TypeScript | `npm run build` |
| Run verification | `./verify-mcp-config.sh` |

## Success Criteria

You'll know it's working when:
- ✅ MCP server starts without errors
- ✅ `@weather` available in Copilot Chat
- ✅ Both tools (get-alerts, get-forecast) return data
- ✅ Error handling is graceful for invalid inputs
- ✅ Response time is < 2 seconds

---

**Questions?** Contact: #mcp-weather-support  
**Issues?** Create GitHub Issue: https://github.com/yuv24793/mcp-weather-server/issues

