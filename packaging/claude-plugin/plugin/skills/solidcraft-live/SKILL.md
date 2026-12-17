---
name: solidcraft-live
description: Use first, before any SolidCraft tool call through this plugin (building, changing, checking or exporting a design, or a question about what is open in SolidCraft) - which of the plugin's two servers to use, and what to tell the user when the SolidCraft window cannot be reached.
---

# Live in the SolidCraft window first

This plugin starts two MCP servers with the same tools:

- `solidcraft`: drives the SolidCraft window that is open on this computer. The user watches every
  step there, like a person modelling, and can undo it there. **Always start here.**
- `solidcraft-headless`: models without a window. Only a fallback.

## Choosing

1. Make the first call on `solidcraft` (for example `inspect_design` with
   `{"bodies": "names", "timeline": false, "sketches": false, "measure": false}`).
2. It answers: work live. The design it reports is the one in the user's window; changing it
   changes what they see. To start a new part without touching their design, create it in a new
   tab (`file.new` with `new_tab: true`) when their design has content, and say so.
3. It fails with "no SolidCraft app is listening" or "did not answer": SolidCraft is closed, or
   its preference **Preferences > Assistant > Agents through MCP > Let AI agents connect** is off
   (off after a new install). Tell the user plainly, in their language, and give that fix. The
   next call on `solidcraft` connects as soon as it is on; Claude does not need restarting. Do not
   tell them to run `solidcraft --control`, which the error text suggests: the preference does it.
4. If they want the work done now anyway, or are not there to answer, use `solidcraft-headless`,
   and say clearly, before you start and in your final answer, that it is built **without the
   window** and where you saved it (`~/Documents/SolidCraft Claude`, which they can open in
   SolidCraft).

Never move to the other server in the middle of a design: a design started on one server does not
exist on the other. If the window goes away mid-design ("did not answer"), inspect the design once
it is back before sending a change again; it may have run.

## Saving

- Live: Claude may save a design that already has a file (to that file or beside it). A new design
  has no file yet, so ask the user to save it in the window (Cmd+S / Ctrl+S, in any folder); after
  that Claude can save and export beside it.
- Headless: save into `~/Documents/SolidCraft Claude` (or `$SOLIDCRAFT_WORKSPACE`), and export
  STEP unless asked otherwise.
