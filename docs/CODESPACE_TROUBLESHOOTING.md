# Codespace MCP Server Troubleshooting Guide

## Issue: Custom MCP Server Not Installing in New Codespace

This guide helps debug why the weather MCP server doesn't auto-start in a new Codespace.

---

## Diagnosis Steps

### Step 1: Check if postCreateCommand Ran

In your Codespace terminal:

```bash
# Check if npm install completed
npm list @yuv24793/mcp-weather-server

# Expected output:
# @yuv24793/mcp-weather-server@1.0.2
```

If you see an error:
```
npm error: could not resolve to a manifest for @yuv24793/mcp-weather-server
```

**→ Proceed to Step 2**

### Step 2: Check npm Registry Access

```bash
# Test npm registry connectivity
npm info @yuv24793/mcp-weather-server

# If this fails, you have network access issues
# Solution: Check Codespace firewall/proxy settings
```

### Step 3: Manually Install the Package

```bash
# Install directly
npm install -g @yuv24793/mcp-weather-server

# Or install locally
npm install @yuv24793/mcp-weather-server
```

### Step 4: Verify Copilot Extensions

In VS Code:
1. Click **Extensions** (Ctrl+Shift+X)
2. Search: "GitHub Copilot"
3. Verify both installed:
   - ✅ GitHub Copilot
   - ✅ GitHub Copilot Chat

If missing:
- Click **Install** on each
- Reload VS Code

### Step 5: Check MCP Configuration

In VS Code:
1. Press `Ctrl+,` (Settings)
2. Search: "modelContextProtocol"
3. Verify: **Enable** is checked

### Step 6: Test MCP Server Directly

In terminal:

```bash
# Run the server directly
npx @yuv24793/mcp-weather-server

# Expected output:
# Weather MCP Server running on stdio
```

If it starts successfully, press `Ctrl+C` to stop it.

---

## Common Issues & Solutions

### Issue 1: "Command not found: weather"

**Cause:** Package not installed globally

**Solution:**
```bash
# Install globally
npm install -g @yuv24793/mcp-weather-server

# Or use npx (works without global install)
npx @yuv24793/mcp-weather-server
```

### Issue 2: "@weather not available in Copilot Chat"

**Cause:** MCP not enabled or not recognized

**Solution:**
1. Reload VS Code (F1 → "Reload Window")
2. Wait 10 seconds for MCP to reinitialize
3. Re-open Copilot Chat (Ctrl+Shift+I)
4. Try again: `@weather Get alerts for CA`

### Issue 3: "npm info" command doesn't work

**Cause:** npm registry not accessible

**Solutions:**
1. Check internet connection
2. Clear npm cache:
   ```bash
   npm cache clean --force
   ```
3. Try again:
   ```bash
   npm info @yuv24793/mcp-weather-server
   ```

### Issue 4: postCreateCommand Didn't Run

**Cause:** Codespace initialization incomplete

**Solution:**
```bash
# Manually run post-create setup
npm install
npm info @yuv24793/mcp-weather-server

# Then reload VS Code
```

### Issue 5: "Failed to start MCP server"

**Cause:** Version mismatch or Node.js issue

**Solutions:**
```bash
# Check Node version (should be 18+)
node --version

# Check npm version
npm --version

# Update npm if needed
npm install -g npm@latest
```

---

## Verification Checklist

Work through each step:

- [ ] Codespace initializes without errors
- [ ] `npm list @yuv24793/mcp-weather-server` shows v1.0.2
- [ ] GitHub Copilot extensions installed
- [ ] GitHub Copilot Chat working
- [ ] `npx @yuv24793/mcp-weather-server` starts successfully
- [ ] Server shows: "Weather MCP Server running on stdio"
- [ ] MCP setting enabled in VS Code
- [ ] @weather available in Copilot Chat
- [ ] `@weather Get alerts for CA` returns data

---

## Debug Commands

Run these in Codespace terminal to gather diagnostic info:

```bash
# System information
echo "=== Node.js & npm ===" && \
node --version && \
npm --version && \
echo "" && \
echo "=== Package Check ===" && \
npm list -g @yuv24793/mcp-weather-server 2>/dev/null || npm info @yuv24793/mcp-weather-server && \
echo "" && \
echo "=== Test MCP Server ===" && \
timeout 3 npx @yuv24793/mcp-weather-server 2>&1 || true && \
echo "" && \
echo "=== File Check ===" && \
ls -la ~/.npm/ | head -5 && \
echo "" && \
echo "=== Environment ===" && \
env | grep -i node || echo "No NODE env vars set"
```

Copy the output and share if you need help.

---

## Updated .devcontainer.json

The fixed `.devcontainer/devcontainer.json` now includes:

```json
{
  "postCreateCommand": "npm install && npm info @yuv24793/mcp-weather-server && echo 'MCP server package verified'",
  "waitFor": "postCreateCommand",
  "customizations": {
    "vscode": {
      "settings": {
        "modelContextProtocol.enabled": true
      }
    }
  }
}
```

**Changes:**
- ✅ Added explicit MCP enable setting
- ✅ Added `waitFor` to ensure postCreateCommand completes
- ✅ Added verification step in postCreateCommand
- ✅ Better logging for debugging

---

## Rebuild Codespace

If you've updated `.devcontainer.json`:

1. In your Codespace: **Ctrl+Shift+P**
2. Search: "Rebuild Container"
3. Select: **Dev Containers: Rebuild Container**
4. Wait 2-3 minutes
5. After rebuild, test again

---

## Still Not Working?

Try the **Nuclear Option** - Full clean rebuild:

```bash
# In Codespace terminal
# 1. Clean npm cache
npm cache clean --force

# 2. Remove node_modules
rm -rf node_modules package-lock.json

# 3. Reinstall
npm install

# 4. Test
npx @yuv24793/mcp-weather-server
```

Or **Rebuild Codespace from scratch**:
1. Go to Codespaces settings
2. **Stop** the Codespace
3. **Delete** the Codespace
4. Create new Codespace (from updated `.devcontainer.json`)

---

## Quick Test Template

Copy this and run in Codespace terminal:

```bash
#!/bin/bash
echo "🔍 MCP Server Diagnostic Check"
echo "=============================="
echo ""
echo "1️⃣  Node & npm versions:"
node -v && npm -v
echo ""
echo "2️⃣  Package availability:"
npm info @yuv24793/mcp-weather-server 2>&1 | head -5
echo ""
echo "3️⃣  Server startup test (3 sec timeout):"
timeout 3 npx @yuv24793/mcp-weather-server 2>&1 | head -10 || true
echo ""
echo "4️⃣  Copilot extensions:"
code --list-extensions | grep -i copilot || echo "⚠️  Copilot not installed"
echo ""
echo "✅ Diagnostic complete"
```

---

## Support

If still experiencing issues:

1. **Check GitHub Issues:**
   https://github.com/yuv24793/mcp-weather-server/issues

2. **Create New Issue with:**
   - Error message (full output)
   - Node.js version (`node -v`)
   - npm version (`npm -v`)
   - Codespace OS (usually Ubuntu 22.04)
   - Output from debug commands above

3. **Share in:** #mcp-weather-support Slack channel

---

## Expected Behavior After Fix

When Codespace starts:

```
✅ postCreateCommand runs
  ├─ npm install
  ├─ Verifies @yuv24793/mcp-weather-server@1.0.2
  └─ Shows: "MCP server package verified"

✅ Copilot Chat loads
  ├─ Detects weather MCP server
  └─ Makes @weather available

✅ Test in Copilot Chat
  └─ @weather Get alerts for CA
     Returns: Weather information from NWS API
```

---

**Last Updated:** February 4, 2026  
**Version:** 1.0

