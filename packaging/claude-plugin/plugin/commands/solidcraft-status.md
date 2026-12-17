---
description: Check that Claude can reach SolidCraft, and whether it models live in the open window or headless
---

Check the connection to SolidCraft:

1. Call the `version` tool (`{}`, on its own) on the `solidcraft` MCP server. If the server is missing or does not answer, say so and point to the plugin's README (install the SolidCraft app into /Applications, or install uv; then restart Claude).
2. Call `inspect_design`, then report the SolidCraft version, whether the session models in the open SolidCraft window (`mode: "app"`) or headless (`mode: "headless"`), and which design is open (its name and path, or that it is a new unsaved design).
3. If it is headless and the user wants to watch Claude model live, explain: open SolidCraft, turn on Preferences > Assistant > Agents through MCP > Let AI agents connect, then start a new Claude conversation (the server switches to the window on the next call if no design work has happened yet).
