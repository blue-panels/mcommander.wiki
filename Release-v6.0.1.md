# mcdev v6.0.1 (2026-07-19)

Based on GNU Midnight Commander 4.8.33.

The headline of this release is the **panel plugin framework**: panels are no
longer limited to the local filesystem and the built-in VFS. Twelve plugins ship
with it — git, docker, Kubernetes, MongoDB, S3, FTP, SFTP, Samba, archives,
systemd, shell-link and External Panelize — and the legacy `ftpfs`/`sftpfs` VFS
modules are gone in favour of their plugin replacements. Alongside that, the
viewer gained a live filter, an ANSI/terminal replay mode and a structured
JSON/YAML/XML/HTML tree, and the editor gained code folding, an undo history
browser and a macro explorer.

---

## Features

### mcedit

- **Code folding** — fold a block by bracket scope (`{`, `[`, `(`) from the
  gutter, the Command menu or `Alt+Shift+F`. Folded lines keep their text and
  get a summary of the matching bracket and line count; the cursor is kept out
  of folded regions the way it is kept out of the middle of a tab. Only lines
  with an unmatched opening bracket get an indicator, so `for()` and `array[i]`
  stay clean. ([#3](https://github.com/ilia-maslakov/mcdev/pull/3))
- **Undo history browser** (`Alt+Shift+U`) — a dialog listing every undoable and
  redoable group with line number, operation, character count and a content
  preview. Selecting an entry replays exactly as many undo/redo steps as needed
  to get there. Runs of the same operation are coalesced into one entry.
  ([#63](https://github.com/ilia-maslakov/mcdev/pull/63))
- **Macro explorer** (`Alt+Shift+M`) — replaces the old blind "delete macro by
  hotkey" prompt. Lists all recorded macros with their hotkeys, shows the full
  action list of the selected one, and can run it, delete it or open
  `mc.macros` at the right line. ([#65](https://github.com/ilia-maslakov/mcdev/pull/65))
- **Save as root when permission is denied** — on `EACCES` the editor now offers
  a sudo password prompt and saves through `sudo tee` instead of pushing you
  into the Save As dialog. ([#10](https://github.com/ilia-maslakov/mcdev/pull/10))
- **Highlighting and speed for plain-text and very long lines** — files without
  a syntax definition are no longer flat text: a cheap per-line mode colours
  numbers, quoted strings and punctuation (configurable through
  `unknown.syntax`). A per-line layout cache makes cursor movement, marking and
  redraw independent of line length, so multi-megabyte single-line files stay
  responsive. ([#78](https://github.com/ilia-maslakov/mcdev/pull/78))

### mcview

- **Structured (tree) view for JSON, YAML, XML and HTML** — a third display mode
  next to text and hex, rendering the file as an expandable tree in both the
  fullscreen viewer and the quick view panel. `Alt+s` toggles it; inside, Enter
  expands a node, digits expand to depth N, `Alt+Enter` copies the jq-style path
  and F7 searches the whole model including collapsed nodes. JSON and YAML use
  dependency-free built-in parsers. ([#80](https://github.com/ilia-maslakov/mcdev/pull/80))
- **Grep-style live filter** (F6) — show only lines matching a pattern without
  spawning a pipe or a second buffer. Built for infinite sources such as
  container logs: activation is instant, indexing runs incrementally within a
  per-tick budget so the UI never stalls. `Ctrl+T` follows new matches, `[` and
  `]` jump between them. ([#51](https://github.com/ilia-maslakov/mcdev/pull/51))
- **Full search options for the filter** — the one-line filter prompt became a
  proper search dialog with search type radio buttons and Case sensitive /
  Whole words / All charsets checkboxes. An invalid regex no longer destroys the
  active filter. ([#55](https://github.com/ilia-maslakov/mcdev/pull/55))
- **"Check pattern" helper** — a modal that tests a filter expression against
  already-loaded data and shows the first matching lines before you commit to a
  full indexing pass; invalid patterns report the error inline.
  ([#56](https://github.com/ilia-maslakov/mcdev/pull/56))
- **ANSI terminal replay mode** — replays escape-coded files as a virtual screen
  instead of a byte stream, which finally makes `script(1)` captures and
  `mc.log` readable. F9 cycles None / SGR / Term; navigation, mouse, filter keys
  and encoding changes all understand the replayed screen.
  ([#53](https://github.com/ilia-maslakov/mcdev/pull/53))
- **Wider terminal emulation coverage** — scroll regions (DECSTBM), VPA and ECH,
  plus correct cursor and erase bounds, so TUI captures like `htop` replay
  correctly and background colours survive to the right edge.
  ([#54](https://github.com/ilia-maslakov/mcdev/pull/54))
- **ANSI colour rendering** — a full SGR parser covering the 8 base and 8 bright
  colours, 256-colour and truecolor (approximated to the nearest palette entry),
  plus bold, underline and italic, wired into the text rendering pipeline.
  ([#47](https://github.com/ilia-maslakov/mcdev/pull/47))
- **Viewing never-ending command output** — a non-blocking streaming datasource
  lets the viewer show `docker logs -f`, `journalctl -f` and friends: the pipe
  is drained from the event loop and redraws are deferred, so the viewer no
  longer hangs waiting for EOF. ([#41](https://github.com/ilia-maslakov/mcdev/pull/41))
- **Markdown rendering** — `.md` files are rendered with bold/italic/code,
  formatted tables with box-drawing borders, coloured headings, and LaTeX math
  substitution inside `$...$` (Greek letters, operators, `\frac`, `\sqrt`,
  sub/superscripts). ([#30](https://github.com/ilia-maslakov/mcdev/pull/30))

### Panel

- **FAR-style panel view modes** — a user-editable list of named listing formats
  shared by both panels, switchable without `Ctrl+0..9` (which a terminal cannot
  deliver). ([#75](https://github.com/ilia-maslakov/mcdev/pull/75))
- **Built-in terminal widget** — an embedded PTY running a real shell inside the
  file manager (`Ctrl+O` to toggle, `Ctrl+F1`/`Ctrl+F2` for the panel overlay),
  emulated with libvterm and synced to the panels through OSC 7 directory
  tracking, with command-line passthrough.
  ([#61](https://github.com/ilia-maslakov/mcdev/pull/61))
- **Internal diff viewer instead of external `mcdiff`** — diffs opened from a
  panel plugin now call the built-in viewer directly, removing the extra process
  and the visible screen save/restore flicker.
  ([#35](https://github.com/ilia-maslakov/mcdev/pull/35))

### Core

- **Key Bindings, Learn Terminal Keys and Key Sniffer dialogs** — browse and
  edit every keymap section from a tabbed dialog with translated command
  descriptions, learn terminal sequences into a per-terminal file
  (`~/.config/mc/term/<TERM>`), and inspect raw key input. Keymaps reload live
  across open dialogs. ([#36](https://github.com/ilia-maslakov/mcdev/pull/36))
- **Learn keys understands modifiers** — Ctrl / Alt / Shift toggles in the Learn
  keys dialog, with the modifiers applied to the learned code and stored as
  modifier-prefixed names (`shift-up`, `ctrl-f9`, `meta-right`).
  ([#8](https://github.com/ilia-maslakov/mcdev/pull/8))
- **Incremental filter in history popups** — typing narrows the history list to
  matching entries (case-insensitive, UTF-8 aware), Backspace widens it again,
  and the current filter is shown in the title. Directory history also got an
  `Alt+F12` binding. ([#27](https://github.com/ilia-maslakov/mcdev/pull/27))
- **Better Java class viewing** — `.class` files are decompiled with procyon
  first (it handles modern bytecode far better), falling back to jad and then
  javap. ([#46](https://github.com/ilia-maslakov/mcdev/pull/46))
- **Standalone markdown renderer for `mc.ext`** — the markdown/table formatting
  logic moved out of `doc.sh` into its own awk-based renderer used for `.md`
  files. ([#23](https://github.com/ilia-maslakov/mcdev/pull/23))

### Plugins

**Framework**

- **Panel plugin framework** — panels can now be backed by dynamically loaded
  plugins, with navigation, directory history and the panel command set wired
  through a host API. Landed together with the first four plugins: systemd,
  Samba, SFTP and Docker. ([#4](https://github.com/ilia-maslakov/mcdev/pull/4))
- **Editor plugin framework** — the same idea for mcedit: plugins register named
  actions, contribute menu entries and handle keys through a host API, with a
  Manage Plugins dialog and per-user enable/disable state. The existing etags
  and spellchecker code moved into plugins.
  ([#6](https://github.com/ilia-maslakov/mcdev/pull/6),
  [#66](https://github.com/ilia-maslakov/mcdev/pull/66))
- **Plugin host API and menu integration** — generic host hooks so plugins can
  drive the panel, and a plugin menu integrated into the file manager.
  ([#12](https://github.com/ilia-maslakov/mcdev/pull/12),
  [#20](https://github.com/ilia-maslakov/mcdev/pull/20))
- **Writable plugin panels** — the API gained `put_file`/`save_file`, so F5 copy,
  F6 move and F4 edit-and-save-back work into a plugin panel, plus a shared
  entry-adding helper and an explicit "close me" return code.
  ([#17](https://github.com/ilia-maslakov/mcdev/pull/17))
- **Drive menu for plugin panels** — `Alt+F1`/`Alt+F2` open a Far Manager-style
  drive dialog listing the plugins that opt in, with a second list for
  plugin-specific actions. ([#33](https://github.com/ilia-maslakov/mcdev/pull/33))
- **Directory history for plugin panels** — history entries are recorded and
  replayed correctly while a plugin panel is active.
  ([#43](https://github.com/ilia-maslakov/mcdev/pull/43))
- **Per-plugin help and settings** — dialogs can open a plugin's own help file
  instead of `mc.hlp`, plugins install into their own subdirectory, and Manage
  Plugins opens a plugin's settings dialog with Enter or F4.
  ([#32](https://github.com/ilia-maslakov/mcdev/pull/32),
  [#72](https://github.com/ilia-maslakov/mcdev/pull/72))
- **Viewer source controller** — infrastructure that lets a plugin re-drive the
  viewer's data source in place (atomic two-phase swap, plugin state draft and
  commit, filter snapshots), which is what makes re-fetchable log views
  possible. ([#73](https://github.com/ilia-maslakov/mcdev/pull/73))

**git**

- **Git panel** — browse a repository as panel contents: commits, branches and
  changed files, with the internal diff viewer.
  ([#12](https://github.com/ilia-maslakov/mcdev/pull/12))
- **Favorites and cross-panel navigation** — outside a repository the plugin now
  shows a list of saved repositories instead of an error (`Shift+F4` adds, F8
  removes, `Ctrl+B` bookmarks the current one). In the status view, Enter on a
  changed file moves the *other* panel to that file's directory with the cursor
  on it. ([#44](https://github.com/ilia-maslakov/mcdev/pull/44))

**docker**

- **Docker panel** — containers and images with compose-project grouping and
  image sizes. ([#4](https://github.com/ilia-maslakov/mcdev/pull/4))
- **Connection profiles and SSH** — saved local and SSH profiles with edit
  dialogs, so container browsing works against a remote daemon (mounts stay
  local-only). ([#45](https://github.com/ilia-maslakov/mcdev/pull/45))
- **Tunable container logs** (`Alt+s`) — instead of a fixed
  `docker logs --tail 1000`, a dialog re-drives the stream: tail/head N, a time
  window via `--since`, live follow, and an optional formatter to pipe the
  output through. Ships `dlog.sh`, which strips Serilog `SourceContext` tags
  from .NET logs. ([#74](https://github.com/ilia-maslakov/mcdev/pull/74))

**k8s**

- **Kubernetes panel** — a kubectl-backed plugin covering pods, nodes, services
  and workloads with describe / yaml / exec / delete, context and namespace
  handling (including per-pod namespaces in all-namespaces mode) and favorites.
  Pod logs open in the viewer with re-fetch parameters (`--since`, `--tail`,
  `--previous`, follow) and an optional formatter pipeline.
  ([#73](https://github.com/ilia-maslakov/mcdev/pull/73))

**mongodb**

- **MongoDB browser** — navigate a deployment as connections → databases →
  collections → documents, F3 shows a document as pretty Relaxed Extended JSON.
  Connections live in `~/.config/mc/mongo.ini` (mode 0600) and are created and
  edited from the cluster list; large collections are bucketed.
  ([#72](https://github.com/ilia-maslakov/mcdev/pull/72))

**arcmc (archives)**

- **Archive browser** — open archives from the panel, browse their contents
  including nested archives, add and delete entries, and create new archives
  (zip, 7z, tar.\*, cpio) with compression, encryption and path-storage options.
  Pack and extract show per-file and total progress with throughput, ETA and a
  working cancel. Formats libarchive does not cover fall back to extfs helpers.
  ([#21](https://github.com/ilia-maslakov/mcdev/pull/21))
- **Bulk operations, settings and hardening** — bulk extract workflows and a
  settings dialog, plus fixes for Zip Slip path traversal, cross-filesystem
  renames, silently ignored pack read errors and lost child exit status.
  ([#22](https://github.com/ilia-maslakov/mcdev/pull/22))
- **Java archives** — `.jar`, `.war` and `.ear` are recognised and handled as
  ZIP. ([#48](https://github.com/ilia-maslakov/mcdev/pull/48))

**s3**

- **S3 object storage panel** — connections → buckets → objects over libcurl
  with native SigV4 signing: download, upload, delete, create bucket, object
  metadata (F3) and content streaming (`Shift+F3`). Works against custom
  endpoints such as MinIO and Ceph. Passwords use a shared obfuscation helper
  keyed off the username, replacing per-plugin copies.
  ([#25](https://github.com/ilia-maslakov/mcdev/pull/25))
- **Cloudflare R2 compatibility and help** — a `buckets` setting for providers
  without ListBuckets, parsed S3 XML error messages, a connection progress
  dialog and F1 help. ([#32](https://github.com/ilia-maslakov/mcdev/pull/32))

**ftp / sftp / samba**

- **FTP/FTPS panel plugin** — a libcurl-based replacement for the old `ftpfs`
  VFS, built on new panel caching in the core.
  ([#18](https://github.com/ilia-maslakov/mcdev/pull/18))
- **SFTP connection dialog** — the connection editor became a two-tab dialog
  with timeouts, SSH keepalive and IP version settings, obfuscated passwords,
  F3 view / F4 edit of a connection and configurable hotkeys.
  ([#19](https://github.com/ilia-maslakov/mcdev/pull/19))
- **SFTP transfers** — zlib compression, public-key auth with passphrase prompt,
  a transfer progress dialog with speed and ETA, a connection status dialog, a
  64K buffer, and F3 streaming view that no longer downloads the whole file
  first. ([#29](https://github.com/ilia-maslakov/mcdev/pull/29))
- **Samba network browser** — browse SMB shares as panel contents.
  ([#4](https://github.com/ilia-maslakov/mcdev/pull/4))

**panelize**

- **External Panelize is now a panel plugin** — the legacy in-tree
  implementation was replaced by a real plugin that owns its data and registers
  itself into the Command and panel menus. Find File results are routed through
  a capability-based sink, so the core no longer hard-codes panelize.
  ([#70](https://github.com/ilia-maslakov/mcdev/pull/70))

**ctags**

- **ctags navigator for mcedit** — jump to definitions from a tags database
  through the editor plugin API.
  ([#66](https://github.com/ilia-maslakov/mcdev/pull/66))

---

## Fixes

### mcedit

- **Column blocks are drawn as real rectangles** — a vertical block spanning
  lines shorter than its right edge used to look ragged; short lines are now
  filled with marked spaces up to the block's right column. Pasting a column
  block back from the clip file also reconstructs the correct width instead of
  taking it from the first line.
  ([#79](https://github.com/ilia-maslakov/mcdev/pull/79))
- **"Paste output of external command" works in the TUI** — the command runs
  under `sh -c` with `TERM=dumb` so every stage of a pipeline is affected,
  arguments are shell-quoted, stdin comes from `/dev/null` so interactive
  programs cannot hang, and stderr no longer ends up pasted into the buffer.
  ([#64](https://github.com/ilia-maslakov/mcdev/pull/64))

### mcview

- **Crash on files with archive magic bytes** — opening a file starting with
  `PK` or a gzip signature made the VFS try to decompress it, and a failed
  attempt left the viewer without a valid descriptor, segfaulting on the second
  F3. The failed descriptor is now closed and the file reopened directly.
  ([#26](https://github.com/ilia-maslakov/mcdev/pull/26))
- **Filter edge cases** — a single huge line can no longer stall the UI (the
  scanner works byte-by-byte within its budget), movement is blocked while the
  filter has no matches yet, and the filter is deactivated before entering hex
  mode. ([#52](https://github.com/ilia-maslakov/mcdev/pull/52))
- **Alt-screen handling in terminal replay** — the cursor position is restored
  when an application leaves the alternate screen, the alt-screen bracket is
  tracked so TUI redraws cannot clobber the main-screen snapshot, and `ESC[J` /
  `ESC[1J` are handled instead of being silently swallowed (which left stale
  content on screen). ([#57](https://github.com/ilia-maslakov/mcdev/pull/57))
- **Blank output for logs with two alt-screen brackets** — each complete TUI
  frame is now captured before it is cleared, so logs where the application
  erases everything before exiting (mc, some htop configurations) show their
  last frame instead of nothing.
  ([#58](https://github.com/ilia-maslakov/mcdev/pull/58))

### Panel

- **`Ctrl+F1`/`Ctrl+F2` on a non-listing panel** — when the target panel showed
  Quick view, Info or Tree, the first press hid the panel instead of returning
  it to the file listing. It now switches back to the listing first, and only
  toggles visibility when the listing is already shown.
  ([#77](https://github.com/ilia-maslakov/mcdev/pull/77))
- **Column format restored after a plugin closes** — the plugin's custom format
  survived the panel reload, so directories lost their trailing `/` in the
  normal panel. ([#40](https://github.com/ilia-maslakov/mcdev/pull/40))
- **Directory history corruption** — three bugs fixed: adding a path could wipe
  the entire history, the popup showed only one entry because the list was left
  pointing at the oldest element, and selecting a plain path while in a plugin
  panel turned `/home` into `docker:/home`.
  ([#43](https://github.com/ilia-maslakov/mcdev/pull/43))
- **Filename scroll markers with a custom format** — the truncation markers were
  positioned assuming the name column is leftmost, so a user format with the
  name last drew the marker over the owner field (`holmes` → `h}lmes`). They are
  now anchored to the actual name column.
  ([#75](https://github.com/ilia-maslakov/mcdev/pull/75))

### Plugins

- **Plugins in the user directory were never loaded** — the loader only scanned
  the system directory even though `mc -F` advertised
  `~/.local/lib/mc/panel-plugins`. Both directories are scanned now, for panel
  and editor plugins alike. ([#31](https://github.com/ilia-maslakov/mcdev/pull/31))
- **git: commits view showed the wrong range** — commits are now listed as
  `base..branch` (base detected via `@{upstream}`, falling back to local
  `master`/`main`) with mtime-descending sort by default, and diff/stage hotkeys
  load when a repository is entered from favorites.
  ([#50](https://github.com/ilia-maslakov/mcdev/pull/50))
- **samba: could not get back to the connection list** — Backspace at the server
  level returned `smb://` instead of nothing, trapping you in the panel. Also
  adds F1 help. ([#34](https://github.com/ilia-maslakov/mcdev/pull/34))
- **File extension lost when viewing from a plugin** — extracted temporary files
  had no extension, so `mc.ext.ini` rules never matched and syntax highlighting
  and custom viewers (procyon for `.class`, for example) silently did not run.
  Affected both arcmc and git.
  ([#49](https://github.com/ilia-maslakov/mcdev/pull/49))
- **sftp: streaming view lifetime and signal handling** — a dedicated raw-pipe
  datasource keeps the VFS pipe contract intact, the streaming thread is joined
  after the viewer closes (no use-after-free of the session), and `SIGPIPE` is
  blocked in that thread.
  ([#29](https://github.com/ilia-maslakov/mcdev/pull/29))
- **viewer and diff viewer ignored Esc / F10** — both dialogs now close.
  ([#66](https://github.com/ilia-maslakov/mcdev/pull/66))

---

## Internal

### Removed

- **Old `ftpfs` VFS module** — superseded by the FTP panel plugin; the module,
  its tests, build macro and every `ENABLE_VFS_FTP` conditional (config,
  dialogs, `--ftplog`, keybindings) are gone.
  ([#38](https://github.com/ilia-maslakov/mcdev/pull/38))
- **Old `sftpfs` VFS module** — superseded by the SFTP panel plugin; the libssh2
  detection macro is kept because the plugin needs it.
  ([#39](https://github.com/ilia-maslakov/mcdev/pull/39))

### Refactoring

- **WTable is model-backed** — the table widget no longer owns its rows; a
  datasource with `get_nrows`/`get_text`/`get_checked`/`set_checked` callbacks
  supplies data on draw, which also fixed a scrollbar off-by-one and a cursor
  crash on empty tables. ([#37](https://github.com/ilia-maslakov/mcdev/pull/37))
- **Shared hotkey parsing and path helpers** — five hand-rolled key-name parsers
  in the sftp, ftp, git, s3 and shell-link plugins were replaced by the standard
  `tty_keyname_to_keycode()`, and the duplicated join-path/path-up helpers moved
  into the shared plugin header.
  ([#28](https://github.com/ilia-maslakov/mcdev/pull/28))
- **Docker plugin split into domain modules** — plus test coverage and a cleaner
  mount flow. ([#42](https://github.com/ilia-maslakov/mcdev/pull/42))
- **Spell plugin logs through `mc_log`/`g_debug`** instead of its own scheme.
  ([#11](https://github.com/ilia-maslakov/mcdev/pull/11))
