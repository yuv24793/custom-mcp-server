# MCP Server Testing Guide - Weather Server

This document provides instructions for testing the custom MCP weather server (`io.github.yuv24793/weather`) in a development environment.

## Quick Start

### Prerequisites
- GitHub account with Copilot access
- GitHub Codespaces enabled
- VS Code or GitHub Codespaces

### Testing Steps

#### 1. Create Test Codespace
```bash
1. Go to: https://github.com/yuv24793/mcp-weather-server
2. Click "Code" → "Codespaces" → "Create codespace on main"
3. Wait for Codespace to initialize (2-3 minutes)
```

#### 2. Verify MCP Server is Running
Once Codespace loads:

```bash
# In terminal
node build/index.js

# Expected output:
# Weather MCP Server running on stdio
```

#### 3. Test in Copilot Chat
In VS Code (or Codespaces):

1. Open **Copilot Chat** (Ctrl+Shift+I)
2. Type one of these test prompts:

```
@weather Get weather alerts for California
```

```
@weather What's the forecast for latitude 37.7749, longitude -122.4194
```

3. Expected: Copilot uses the weather server tools to fetch real data

### Testing Scenarios

#### Scenario 1: State Alerts (get-alerts)
**Prompt:**
```
@weather Get the current weather alerts for TX
```

**Expected Response:**
- Active alerts for Texas
- Event type, Area, Severity, Status, Headline
- Or: "No active alerts for TX"

#### Scenario 2: Location Forecast (get-forecast)
**Prompt:**
```
@weather Get the weather forecast for latitude 40.7128, longitude -74.0060
```

**Expected Response:**
- Forecast for New York (40.7128, -74.0060)
- Temperature, Wind direction/speed
- Short forecast description
- Multiple forecast periods

#### Scenario 3: Error Handling
**Prompt:**
```
@weather Get forecast for latitude 99, longitude 200
```

**Expected Response:**
- Error message about invalid location
- Or: "Location not supported by NWS API"

## Validation Checklist

- [ ] Codespace initializes without errors
- [ ] MCP server starts successfully
- [ ] `@weather` prefix available in Copilot Chat
- [ ] get-alerts tool returns results or appropriate message
- [ ] get-forecast tool returns results for valid US locations
- [ ] Error handling works for invalid inputs
- [ ] Multiple consecutive requests work smoothly
- [ ] No permissions or authentication issues

## Troubleshooting

### Issue: "weather: command not found"
**Solution:**
```bash
# Rebuild the package
npm run build

# Run directly
node build/index.js
```

### Issue: "@weather not available in Copilot"
**Solution:**
1. Verify `.devcontainer.json` exists in `.devcontainer/` folder
2. Rebuild Codespace (Code → Remote → Rebuild Container)
3. Refresh Copilot Chat (reload window)

### Issue: "Failed to retrieve alerts data"
**Possible Causes:**
- Network connectivity issue
- NWS API temporarily unavailable
- Invalid state code (use 2-letter codes: CA, NY, TX, etc.)

### Issue: "invalid location" for forecast
**Possible Causes:**
- Location is outside US (NWS API only supports US)
- Invalid latitude/longitude values
- Try: latitude 37.7749, longitude -122.4194 (San Francisco)

## Server Information

**Package:** `@yuv24793/mcp-weather-server`
**Version:** 1.0.2
**Registry ID:** `io.github.yuv24793/weather`
**Tools:**
- `get-alerts` - Weather alerts by state
- `get-forecast` - Weather forecast by coordinates

**Data Source:** National Weather Service (NWS) API (https://api.weather.gov)

## Next Steps for Enterprise

Once validated in this test repository:

1. **Document Results:**
   - Note any issues or edge cases
   - Verify performance with multiple requests
   - Test across different Codespace regions

2. **Team Feedback:**
   - Share findings with team leads
   - Get approval from security/compliance
   - Plan rollout timeline

3. **Enterprise Rollout:**
   - Go to: `https://github.com/enterprises/<EnterpriseName>/ai-controls/mcp`
   - Add server: `io.github.yuv24793/weather`
   - Set status: Enabled
   - Enable for all users/organizations

4. **Communication:**
   - Announce to all teams
   - Share documentation
   - Provide support email/channel

## Support

For issues or questions:
- Repository: https://github.com/yuv24793/mcp-weather-server
- Issues: https://github.com/yuv24793/mcp-weather-server/issues
- MCP Registry: https://registry.modelcontextprotocol.io

## Rollout Timeline (Example)

| Phase | Timeline | Action |
|-------|----------|--------|
| Testing | T+0 to T+5 days | Validate in test Codespaces |
| Pilot | T+5 to T+10 days | Test with 2-3 volunteer teams |
| Review | T+10 to T+15 days | Security/performance review |
| Enterprise Rollout | T+15+ | Enable enterprise-wide |
| Monitoring | Ongoing | Track usage and issues |

