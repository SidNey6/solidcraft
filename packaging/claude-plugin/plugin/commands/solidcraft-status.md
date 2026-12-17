---
description: Check that Claude can reach SolidCraft, and whether it models live in the open window or headless
---

Check the connection to SolidCraft. The plugin has two MCP servers: `solidcraft` drives the open SolidCraft window (live: the user watches every step), `solidcraft-headless` models without a window.

1. Call `inspect_design` on the `solidcraft` server with `{"bodies": "names", "timeline": false, "sketches": false, "measure": false}`.
   - It answers: report **live**: Claude works in the open SolidCraft window, and the user sees each step there. Name the design that is open (its name and path, or that it is new and unsaved).
   - It fails with "no SolidCraft app is listening" or "did not answer": report that the window cannot be reached, and give the two steps: open SolidCraft, then turn on **Preferences > Assistant > Agents through MCP > Let AI agents connect** (it is off after a new install, and takes effect at once). No restart of Claude is needed: the next call connects. If the user changed the port in that preference, the plugin reads it from the running app when Claude starts; otherwise restart Claude once.
   - The server is missing: the plugin's server did not start. Point to the plugin's README (install SolidCraft.app into /Applications, or install uv; then restart Claude).
2. Only when the window cannot be reached: call `inspect_design` the same way on `solidcraft-headless` and report whether the headless fallback works (it saves into `~/Documents/SolidCraft Claude`).
3. Answer in the user's language, in two or three sentences: live or not, what is open, and the one thing to do if it is not live.
