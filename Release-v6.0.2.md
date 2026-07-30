# v6.0.2 (2026-07-30)

This release centres on updates to the **mcview**, **mcedit**, **mcterm**, and
various **Plugins**. The **mcview** has a rewritten **XML viewer** that uses a
built-in parser, while the **shell-link** plugin now handles file transfer over
SSH using a library. The **mcedit** has improved terminal performance when
pasting large amounts of text, and the **mcterm** has improved support for zsh
and preserves the output of the first command run in it.

The release also includes fixes for the core, such as a fix for column
calculation in the editor, and updates to plugins like **arcmc**, which now
allows users to customize the "Create archive" hotkey. Additionally, the
**mcterm** now waits briefly for the shell's initial prompt after creating it,
and the **core** has fixed a pointer type mismatch that could cause incorrect
writing or reading of data. These changes are made up of updates to the **XML
viewer**, **shell-link** plugin, **mcedit**, **mcterm**, and **arcmc** plugin,
as well as fixes for the core.

---

## Features

### mcview

- **XML viewer.** The XML viewer has been rewritten to use a built-in parser
  instead of relying on an external library, allowing it to parse XML files
  without validating them, and covering the necessary elements such as
  elements, attributes, text, and comments. This new parser also handles
  declared encodings by converting non-UTF-8 input up front, and it is bounded
  by a maximum depth to prevent excessive nesting. The HTML provider has also
  been removed, as its main benefit was the recovering tag-soup parser provided
  by the external library, which is not compatible with a well-formedness
  parser.
  ([#88](https://github.com/ilia-maslakov/mcdev/pull/88))

### Plugins

#### shell-link

- **File transfer over SSH.** The shell-link panel plugin now uses a library to
  handle the protocol, instead of relying on a VFS class in the core, which
  means that the core no longer needs to link libssh2. The plugin API has been
  extended with functions like `stat`, `exists`, `resume` and streaming
  read/write, allowing for copying, overwriting and resuming to work between
  plugin panels. The `shfs-tool` can be used to run the library without the UI,
  helping to identify protocol bugs. This change replaces the old approach
  where the FISH VFS was part of the core, and the shell-link plugin was a thin
  wrapper over it.
  ([#90](https://github.com/ilia-maslakov/mcdev/pull/90))

---

## Fixes

### mcedit

- **Terminal performance.** When you paste a large amount of text into the
  editor, the UI will no longer freeze, because Midnight Commander has been
  updated to stop repainting the screen for every key of a paste, which
  previously caused the terminal to become overwhelmed with data. This fix
  prevents the editor from drowning the terminal with escape sequences,
  allowing it to handle large paste operations more efficiently. The update
  checks the screen library's buffer and Midnight Commander's own decoded key
  queue, in addition to the system file descriptor, to prevent a frantic
  repaint loop. As a result, the screen will now show progress without flooding
  the terminal when you paste a large amount of text.
  ([#92](https://github.com/ilia-maslakov/mcdev/pull/92))

### mcterm

- **Embedded terminal.** The embedded terminal now preserves the output of the
  first command run in it, which was previously lost if run before the first
  `Ctrl-O` press, and it also adds support for zsh, in addition to bash, and
  waits briefly for the shell's initial prompt after creating it, falling back
  to the legacy execution path if initialization times out to prevent losing
  the command.
  ([#93](https://github.com/ilia-maslakov/mcdev/pull/93))

### Core

- **Column calculation.** The column calculation in the editor has been fixed
  to prevent a pointer type mismatch that could cause incorrect writing or
  reading of data. This issue arose because the visual column was stored in a
  type that could be either 4 or 8 bytes, depending on the system, but was
  being passed to a function that expected a 4-byte type. The fix changes the
  type of the visual column to a long, which is consistent with its use
  elsewhere in the editor, and adds a cast to indicate when a byte distance is
  being read into it.
  ([#97](https://github.com/ilia-maslakov/mcdev/pull/97))

### Plugins

#### arcmc

- **Panel plugins.** The handling of hotkey configurations has been unified and
  the arcmc hotkey is now reassignable, allowing users to customize the "Create
  archive" hotkey via `arcmc.ini` by setting the `[arcmc]/hotkey_create` value,
  with the default being `shift-f1` and `"none"` disabling it, and the menu
  shortcut label will be updated to reflect the new binding, keeping the text
  and key in sync.
  ([#87](https://github.com/ilia-maslakov/mcdev/pull/87))
