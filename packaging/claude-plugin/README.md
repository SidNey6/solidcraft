# SolidCraft plugin for Claude

Lets Claude build, change, check and export SolidCraft designs for you, in the Claude desktop
app (Cowork and the Code tab) and in Claude Code. You describe a part ("a 60 x 40 x 3 mm
mounting plate with four M4 holes 5 mm from the edges and 2 mm fillets"); Claude models it
through SolidCraft's own commands, measures the result against its own numbers, shows a
screenshot and saves a `.sc` design and a STEP file.

It is packaging only: everything it does goes through SolidCraft's MCP server
(`solidcraft-cli mcp`, see [docs/mcp.md](../../docs/mcp.md)) and the agent skills in
[skills/](../../skills/README.md). The plugin adds:

| Part | What it is |
|---|---|
| `.mcp.json`, `scripts/solidcraft-mcp` | Two servers: `solidcraft` bridged to the open SolidCraft window (`mcp --connect`), `solidcraft-headless` without a window (`mcp --headless`, saving into one workspace folder). The launcher finds the CLI in SolidCraft.app, on `PATH`, or through `uvx solidcraft` |
| `skills/solidcraft-live` | Tells Claude to work in the window first and to say plainly when it falls back to headless |
| `skills/` | `solidcraft-modeling`, `-editing`, `-checking`, `-mechanisms`, `-sheetmetal` and `-reporting`, copied from `skills/` when the plugin is built |
| `commands/` | `/solidcraft:model <part>`, `/solidcraft:edit <change>`, `/solidcraft:solidcraft-status` |

Local MCP servers do not run in plain claude.ai chats, so use a **Cowork** task or the **Code**
tab of the desktop app, or Claude Code in a terminal.

## Build

```sh
packaging/claude-plugin/build.sh            # writes target/claude-plugin/
```

This gives `solidcraft.plugin` (a zip of the plugin, for **Upload plugin** in the desktop app),
and the folder `solidcraft-claude-plugin/` (and its zip), a local marketplace for Claude Code.

## Install

1. Install SolidCraft: copy **SolidCraft.app** from the release's `.dmg` into `/Applications`.
   (Without the app, the plugin falls back to `uvx solidcraft`, which needs
   [uv](https://docs.astral.sh/uv/) and downloads the CLI on first start.)
2. Claude desktop app: **Customize > Plugins > Add > Upload plugin**, choose `solidcraft.plugin`.
   Claude Code: `claude plugin marketplace add /path/to/solidcraft-claude-plugin`, then
   `claude plugin install solidcraft@solidcraft-local`.
3. Start a new Cowork task or Claude Code session and run `/solidcraft:solidcraft-status`.

## Watch Claude model in the SolidCraft window

Claude works in the open SolidCraft window, so you see every step and can undo it there. In
SolidCraft, turn on **Preferences > Assistant > Agents through MCP > Let AI agents connect** (off
after a new install) and keep the app open.

Why not the CLI's automatic mode (`solidcraft-cli mcp` with no flag): Claude keeps a plugin's
servers running across conversations, and the automatic mode stays headless for the rest of that
run once a headless session has done any work, so a window opened later is never used. The
`solidcraft` server is bridged instead (`--connect 127.0.0.1:PORT`): it connects on every call,
so it reaches the window whenever the app is open, and answers `no SolidCraft app is listening`
while it is not. Then the `solidcraft-live` skill has Claude say so with the fix, and use
`solidcraft-headless` only when the work should go on without the window, saying that it does.

Live, the app decides which files Claude may write: the design open in the window and the folder
it is saved in. A new design has no file yet, so you save it once in the window (Cmd+S); after
that Claude can save and export beside it.

## Settings

The launcher reads these environment variables (in Claude Code, set them in the `env` of
`settings.json`):

| Variable | Default | Effect |
|---|---|---|
| `SOLIDCRAFT_WORKSPACE` | `~/Documents/SolidCraft Claude` | Headless: the folder Claude may save and export into (created if missing), besides the open design's own folder |
| `SOLIDCRAFT_CONTROL_PORT` | the running app's port, else 27878 | Live: the port of the app's control channel |
| `SOLIDCRAFT_CLI` | found automatically | Full path of `solidcraft-cli` |
| `SOLIDCRAFT_MCP_ARGS` | none | More arguments for `solidcraft-cli mcp`, for both servers, such as `--compact` |

SolidCraft can also add itself to Claude without the plugin (**Help > Connect AI assistants…**,
`solidcraft-cli mcp setup`, and on every start while **Preferences > Assistant > Add SolidCraft to
AI apps** is on): that adds the server but not the skills or commands. With the plugin, untick that
preference, so Claude does not see two `solidcraft` servers.
