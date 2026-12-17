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
| `.mcp.json`, `scripts/solidcraft-mcp` | Starts `solidcraft-cli mcp`, finding the CLI in SolidCraft.app, on `PATH`, or through `uvx solidcraft`, and lets Claude save into one workspace folder |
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

By default the server bridges to the SolidCraft window that is open when the app allows it, so
you see every step, like a person modelling: in SolidCraft, turn on **Preferences > Assistant >
Agents through MCP > Let AI agents connect**. With the app closed (or the preference off), Claude
models headless and you open the saved `.sc` file afterwards.

## Settings

The launcher reads these environment variables (in Claude Code, set them in the `env` of
`settings.json`):

| Variable | Default | Effect |
|---|---|---|
| `SOLIDCRAFT_WORKSPACE` | `~/Documents/SolidCraft Claude` | The folder Claude may save and export into (created if missing), besides the open design's own folder |
| `SOLIDCRAFT_CLI` | found automatically | Full path of `solidcraft-cli` |
| `SOLIDCRAFT_MCP_ARGS` | none | More arguments for `solidcraft-cli mcp`, such as `--headless` or `--connect 127.0.0.1:7878` |

SolidCraft can also add itself to Claude without the plugin (**Help > Connect AI assistants…**,
or `solidcraft-cli mcp setup`): that adds the server but not the skills or commands. Use one or
the other, so Claude does not see two `solidcraft` servers.
