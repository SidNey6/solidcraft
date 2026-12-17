---
description: Build a new part in SolidCraft from a description (dimensions, holes, fillets, export)
argument-hint: <what to build, with sizes>
---

Build this part in SolidCraft: $ARGUMENTS

Work through the `solidcraft` MCP server and follow the `solidcraft-modeling` skill (and `solidcraft-checking` alongside it; `solidcraft-sheetmetal` for bent sheet, `solidcraft-mechanisms` for assemblies):

1. If a size, material thickness or other number the part depends on is missing and cannot be inferred sensibly, ask once, listing every question together. Otherwise state the assumptions you made.
2. Write down the checks the result must pass (overall size, volume or mass, hole positions, wall thickness) as numbers you computed yourself, before building.
3. Build the part in a few `batch` calls with named parameters, so it stays editable.
4. Check each stage with `measure` against your numbers, fix what differs, and take a `screenshot` at the end.
5. Save the design as a `.sc` file in the workspace folder (default `~/Documents/SolidCraft Claude`) and export STEP too, unless the user asked for another format (STL or 3MF for 3D printing).

Finish with the file paths, the main dimensions and the parameters the user can change later.
