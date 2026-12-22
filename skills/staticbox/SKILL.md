---
name: staticbox
description: "Use StaticBox persistent desktop Chrome on a fixed US residential IP to inspect pages, run staging QA, and continue authorized signed-in workflows across sessions via Remote MCP, REST API, or Playwright CDP."
author: staticbox-co
version: 1.0.2
tags: [browser, chrome, mcp, playwright, qa, staging, cdp]
repository: https://github.com/staticbox-co/staticbox
license: MIT
---

# StaticBox

Persistent desktop Chrome browser on a fixed US residential ISP IP for Claude Code and MCP agents. Tabs, cookies, and authorized logins stay intact between runs instead of resetting on every session. Source and full documentation: [staticbox-co/staticbox](https://github.com/staticbox-co/staticbox) and [staticbox.co/docs](https://staticbox.co/docs).

## Quick Setup

The workflow below uses the `browser_*` tools, so connect the StaticBox MCP server first. In Claude Code, run:

```bash
claude mcp add --transport http staticbox https://staticbox.co/mcp
```

Then run `/mcp` and approve the connection. The same server is available as a config file in `mcp-configs/staticbox.json`:

```json
{
  "mcpServers": {
    "staticbox": {
      "type": "http",
      "url": "https://staticbox.co/mcp"
    }
  }
}
```

This skill does not add those tools by itself.

## Core Workflow

1. Open a public or user-authorized page with `browser_navigate` and verify the final resolved URL and page title.
2. Read visible content with `browser_read`, inspect errors and layout with `browser_check_page`, or capture visual proof with `browser_screenshot`.
3. When a page requires interactive sign-in or 2FA, call `browser_handoff` to generate a private live-view link and send it only to the user, so passwords and codes remain in the browser. Then poll `browser_handoff_status` and resume once the user finishes.
4. For scripted Playwright checks, request a CDP ticket via the StaticBox API and reconnect with `connectOverCDP` against the same live session.
