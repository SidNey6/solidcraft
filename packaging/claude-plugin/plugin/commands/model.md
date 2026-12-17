---
description: Build a new part in SolidCraft from a description (dimensions, holes, fillets, export)
argument-hint: <what to build, with sizes>
---

Build this part in SolidCraft: $ARGUMENTS

Work live in the open SolidCraft window: follow the `solidcraft-live` skill first (the `solidcraft` server; `solidcraft-headless` only as a fallback you announce clearly). Then follow the `solidcraft-modeling` skill (and `solidcraft-checking` alongside it; `solidcraft-sheetmetal` for bent sheet, `solidcraft-mechanisms` for assemblies):

1. If a size, material thickness or other number the part depends on is missing and cannot be inferred sensibly, ask once, listing every question together. Otherwise state the assumptions you made.
2. Write down the checks the result must pass (overall size, volume or mass, hole positions, wall thickness) as numbers you computed yourself, before building.
3. Build the part in a few `batch` calls with named parameters, so it stays editable.
4. Check each stage with `measure` against your numbers, fix what differs, and take a `screenshot` at the end.
5. Saving. Live: the design stays open in the user's window; ask them to save it there (Cmd+S / Ctrl+S, any folder they like), because a live session may only save beside a design that already has a file. Headless: save it as a `.sc` file in the workspace folder (default `~/Documents/SolidCraft Claude`) and export STEP too, unless the user asked for another format (STL or 3MF for 3D printing).

Finish with where the design is (open in the window, or the file paths), the main dimensions and the parameters the user can change later.
