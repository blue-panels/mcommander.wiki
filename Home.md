# Midnight Commander 6.0.1

[Русская версия](https://github.com/ilia-maslakov/mcdev/wiki/Home-ru)

Version 6.0.1 is based on GNU Midnight Commander 4.8.33.

For building, testing and contributing, see [Coding style](https://github.com/ilia-maslakov/mcdev/wiki/Coding-style), [QA testing](https://github.com/ilia-maslakov/mcdev/wiki/QA-Testing), which describes the Docker sandbox the panel plugins are tried in, and [Local build check](https://github.com/ilia-maslakov/mcdev/wiki/Local-build-check), which runs the CI build locally.

For developing extensions with the embedded Lua runtime, see [Lua](Lua).

The main change of the release is the new panel plugin framework. Panel contents can now be supplied by a dynamically loaded plugin, not only by the local filesystem or the built-in VFS modules.

Along with the new architecture, plugins for archives, Git, Docker, Kubernetes, MongoDB, S3, FTP, SFTP, Samba and others were added. The editor and the file viewer were extended considerably as well, and an embedded terminal appeared.

![General view of MC with two panels and the embedded terminal open](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/htop_mcterm.png)

## Panel plugins

A plugin panel works like a regular file panel: it supports navigation, file viewing and the standard operations through F4, F5 and F6.

Plugins can add:

* their own data sources;
* entries in the panel menus and in the drive menu;
* settings and help;
* loading and saving of files;
* navigation history inside the plugin.

User plugins are loaded from `~/.local/lib/mc/panel-plugins`.

![The panel plugin menu](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/pluguns.png)

## Structured binary files

The **mcstruct** plugin shows a binary file as a tree of named fields from a
text description of the format (STL5 def-files), synced with a hex dump, and
edits fields in place. See the [mcstruct guide](Mcstruct): starting it,
keys, the language, shipped def-files, settings and skin.

## Working with archives

The **arcmc** plugin makes it possible to open archives directly in a panel.

See the [complete arcmc guide](Arcmc) for keyboard actions, external archiver
configuration, extfs helpers and adding formats without recompiling mc.

Supported:

* browsing archives and nested archives;
* adding and deleting files;
* creating ZIP, 7z, TAR and CPIO;
* compression settings;
* passwords and encryption for the formats that support them;
* bulk extraction;
* display of progress, speed and remaining time;
* cancellation of long operations.

During extraction, absolute paths and `..` components are checked, so the contents of an archive cannot escape the selected directory.

![Creating an archive from tagged files](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/arcmc.gif)

## Structured data viewing

`mcview` gained a tree mode for:

* PNG/JPEG;
* JSON;
* YAML;
* XML;
* HTML.

It is available both in the fullscreen viewer and in Quick View.

In tree mode you can expand and collapse nodes, set the expansion depth, search the whole structure and copy the path to the selected element in a format similar to `jq`.

The `mcview_structured_auto` option makes supported files open in structured mode automatically.

![JSON in tree mode](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/viewer-tree.gif)

### Images

PNG, JPEG and other raster images open directly in the viewer. The picture is rendered by [Chafa](https://hpjansson.org/chafa/) into terminal characters and colours and is redrawn to fit the viewer when the window is resized. Any file with an `image/*` MIME type is handled this way; the rule lives in `magic.ini` and can be changed by the user.

The renderer is a Lua file handler, `lua-chafa`, and needs the `chafa` binary. F8 switches between the rendered picture and the raw bytes of the file.

![A PNG image rendered in the viewer](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/pla2.png)

## Viewing and filtering logs

The viewer can now work with commands that never finish their output, for example:

```shell
docker logs -f
journalctl -f
```

Data is read without blocking the interface and is updated as it arrives.

The filter offers:

* plain search;
* regular expressions;
* case sensitivity;
* whole word search;
* charset selection;
* checking the expression beforehand.

The filter applies to the current data source and shows only the matching lines, without creating a second file or a separate process.

![Live filter over a log file](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/viewer-filter.gif)

### Configuring and formatting logs

The log fetch parameters can be changed directly in the viewer, without closing it or returning to the panel. You can set the number of records loaded, the time interval, fetching the log of the previous container instance, and continuous refresh mode.

The fetched data can also be passed to an external command for transformation or formatting. This is available both for Docker logs, in the **Container logs source** dialog, and for Kubernetes logs, in the **Pod logs source** dialog.

Without extra processing, structured logs, such as Serilog records in JSON, can be inconvenient to read:

![A raw log stream](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/log_source_before.png)

In the source dialog you can set the log fetch parameters and specify the processing command in the **Pipe through** field:

![The log source dialog](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/log_source_dialog.png)

After processing, the data is shown in a more readable form:

![The formatted stream](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/log_source_after.png)

## ANSI and terminal recordings

`mcview` gained support for ANSI colours and a terminal replay mode.

Standard and bright colours, the 256-colour palette, True Color, bold and underlined text, italics and reverse video are supported.

Terminal mode handles the control sequences for positioning, screen erasing and scrolling regions. This makes it possible to view `script(1)` recordings and saved output of fullscreen terminal programs.

The `None`, `SGR` and `Term` modes are switched with F9. ANSI colour rendering can be turned on and off with Shift+F9.

## Embedded terminal

The **mcterm** component adds an interactive command shell directly into the file manager.

The terminal is toggled with `Ctrl+O`, starts in the directory of the active panel and keeps the current path in sync with it through OSC 7.

Supported:

* interactive input;
* mouse;
* focus switching between the panels and the terminal;
* command line passthrough;
* shell prompt tracking.

Terminal emulation is done by the viewer's own engine, without an external library.

## Editor changes

### Editor plugins

The editor has a plugin framework of its own. A plugin can register actions, add entries to the editor menus and handle keys.

Plugins are enabled and disabled per user in the Manage Plugins dialog, which also opens the settings of the selected plugin.

Three plugins ship with the editor:

* the spell checker;
* etags support;
* the ctags navigator.

The spell checker and etags support were moved out of the editor core into plugins. The ctags navigator is new: it jumps to definitions and declarations, searches symbols and files, finds references, browses members, completes symbols and keeps the history of jumps. Indexes are managed per repository and can be rebuilt from the plugin.

User plugins are loaded from `~/.local/lib/mc/editor-plugins`.

### Drawing frames and tables

The editor draws box-drawing characters by itself. The Drawing menu turns single or double lines on, `Shift`+arrows then draw from the cursor, and the same menu stops drawing.

Every cell is recomputed from the lines that meet in it, so corners, tees and crossings appear on their own, and a single line crossing a double one gets the mixed glyph. With overwrite mode on (`Insert`) the text of the cells is typed without moving the frame.

This is a Lua editor script, `draw-table`, shipped in `lua/scripts/editor/draw-table`.

![Drawing a table in mcedit with the draw-table script](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/draw-table.gif)

### Code folding

`mcedit` can fold multi-line blocks by the `{}`, `[]` and `()` brackets.

Folding is available:

* through the indicator in the editor gutter;
* through the Command menu;
* through `Alt+Shift+F`.

The command uses the selected area, or determines the nearest enclosing block relative to the cursor.

![Folding and unfolding a block in mcedit](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/fold.gif)

### Undo history

`Alt+Shift+U` opens the list of undo and redo operations.

For every group the line, the operation type, the number of characters and a fragment of the changed content are shown. From the list you can jump to any available point of the history.

### Macro explorer

`Alt+Shift+M` opens the list of recorded macros.

For the selected macro you can look at the sequence of actions, run it, delete it, or open the corresponding definition in `mc.macros`.

### Saving through sudo

If a file cannot be saved because of insufficient permissions, the editor offers to repeat the operation through `sudo -S tee`.

A failed attempt does not close the editor and does not lose the current buffer.

### Performance on long lines

Caching of character positions inside long lines was added. This reduces the delays during navigation, selection and redrawing of logs, CSV files and minified data.

## Main plugins

### Git

The Git plugin shows commits, branches and changed files. The built-in diff viewer is used for comparison.

Repositories can be saved as favorites. When a changed file is selected, the other panel moves to the corresponding file in the working directory.

![Git panel with a file diff](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/git-panel.gif)

### Docker

The Docker plugin gives access to:

* containers;
* container files;
* images;
* volumes;
* networks;
* mounts;
* command execution;
* logs.

Local and SSH profiles are supported. For logs you can configure the number of lines, the time range, the previous run and the continuous reading mode.

A formatting script for .NET and Serilog logs is included.

![Configuring container logs in the viewer](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/cont_source.png)

### Kubernetes

The Kubernetes plugin works through `kubectl` and makes it possible to browse pods, nodes, services and workloads.

Contexts, namespaces, describe, YAML, exec, resource deletion and log viewing are also available.

### MongoDB

The plugin makes it possible to browse connections, databases, collections and documents.

Filtering, projection, sorting, limiting the number of results, paged reading of large collections and document editing are supported.

### S3

The S3 plugin supports uploading, downloading and deleting objects, creating buckets, viewing metadata and streaming objects into the viewer.

Compatible storages can be used, including MinIO, Ceph and Cloudflare R2.

### FTP, SFTP and Samba

The FTP plugin supports FTP and FTPS, active and passive mode, proxies, keepalive and IP version settings.

The SFTP plugin supports password and key authentication, compression, progress display and streaming of files.

The Samba plugin gives access to SMB servers and shared resources.

## Panel and key configuration

Users can create their own panel display modes and choose the set and the width of the columns.

Three separate dialogs were added.

**Key Bindings** changes the key bindings and finds conflicts between them, with the bindings grouped by area into tabs.

![The Key Bindings dialog](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/bindings.png)

**Learn Keys** recognises the modifiers, so Ctrl, Alt and Shift are captured together with the base key.

![Learn keys with modifier checkboxes](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/learn.png)

**Key Sniffer** shows the escape sequence the terminal sends for a key, along with the shortcut, the mapped action and the keycode.

![The Key Sniffer dialog](https://raw.githubusercontent.com/wiki/ilia-maslakov/mcdev/assets/keysn.png)

Terminal settings are stored in:

```text
~/.config/mc/term/<TERM>
```

## Additional changes

The release also includes:

* Markdown rendering in the viewer;
* rectangular column selection in the editor;
* an internal implementation of the diff viewer instead of a separate `mcdiff` process;
* history filtering as you type;
* copying and pasting between input lines and the editor;
* the use of Procyon for decompiling Java classes;
* faster horizontal scrolling of very long lines;
* a fix for viewing DOCX, PPTX and XLSX;
* preserved extensions of the temporary files created by plugins;
* fixes for navigation and for restoring the panel format.

## Summary

Version 6.0.1 is mostly devoted to four directions:

1. The move to extensible panel plugins.
2. The development of the viewer for structured data, logs and terminal recordings.
3. Improvements to the editor.
4. The addition of an embedded command shell.

Five screenshots are enough to illustrate the page:

1. The general interface with the embedded terminal.
2. The panel plugin menu.
3. JSON or YAML in tree mode.
4. Docker logs with a filter.
5. Code folding in `mcedit`.
