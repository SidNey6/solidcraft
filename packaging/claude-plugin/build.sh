#!/usr/bin/env bash
# Builds the Claude plugin for SolidCraft (README.md in this folder) from plugin/ and the
# repository's agent skills (skills/), so the skills are never copied by hand and stay in step.
#
#   packaging/claude-plugin/build.sh [OUT_DIR]       (default: target/claude-plugin)
#
# Writes OUT_DIR/solidcraft-claude-plugin/          a local marketplace with the plugin in it
#                                                    (Claude Code: /plugin marketplace add <dir>)
#        OUT_DIR/solidcraft-claude-plugin.zip       the same folder, zipped
#        OUT_DIR/solidcraft.plugin                  the plugin alone, for uploading to the
#                                                    Claude desktop app (Customize > Plugins)
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"
OUT="${1:-$ROOT/target/claude-plugin}"
SKILLS=(solidcraft-modeling solidcraft-editing solidcraft-checking solidcraft-mechanisms solidcraft-sheetmetal solidcraft-reporting)

market="$OUT/solidcraft-claude-plugin"
plugin="$market/solidcraft"
rm -rf "$market" "$OUT/solidcraft-claude-plugin.zip" "$OUT/solidcraft.plugin"
mkdir -p "$plugin/skills" "$market/.claude-plugin"

cp -R "$HERE/plugin/." "$plugin/"
for skill in "${SKILLS[@]}"; do
  cp -R "$ROOT/skills/$skill" "$plugin/skills/"
done
cp "$ROOT/LICENSE-MIT" "$ROOT/LICENSE-APACHE" "$plugin/"
cp "$HERE/README.md" "$plugin/README.md"
chmod +x "$plugin/scripts/solidcraft-mcp"

version="$(sed -n 's/^ *"version": *"\([^"]*\)".*/\1/p' "$HERE/plugin/.claude-plugin/plugin.json" | head -n 1)"
cat > "$market/.claude-plugin/marketplace.json" <<JSON
{
  "name": "solidcraft-local",
  "owner": { "name": "SolidCraft contributors" },
  "metadata": { "description": "SolidCraft for Claude, installed from a local folder" },
  "plugins": [
    {
      "name": "solidcraft",
      "source": "./solidcraft",
      "version": "$version",
      "description": "Lets Claude model, change, check and export SolidCraft designs."
    }
  ]
}
JSON

(cd "$OUT" && zip -qr -X "solidcraft-claude-plugin.zip" "solidcraft-claude-plugin")
(cd "$plugin" && zip -qr -X "$OUT/solidcraft.plugin" .)
echo "Built $market"
echo "      $OUT/solidcraft-claude-plugin.zip"
echo "      $OUT/solidcraft.plugin"
