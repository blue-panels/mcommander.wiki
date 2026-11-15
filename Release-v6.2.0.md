# M-Commander v6.2.0

[Русская версия](https://github.com/blue-panels/mcommander/wiki/Release-v6.2.0-ru)

### Major changes

A new **duplicates** panel plugin finds copies of files. Command > Find duplicates... searches a directory, and the other panel too if you want, by size, name or content; files are compared by size, then by a hash of their first and last 4 KiB, then by a hash of the whole file, and the hashes are kept for the next search. "Similar content" also groups pictures that look the same and texts that differ only in line endings and spaces. The other panel can be a reference directory whose files are never moved or deleted. The search runs in the background: "Show found" opens the panel with the groups found so far, and the drive menu brings it back. ([#463](https://github.com/blue-panels/mcommander/pull/463))

![Find duplicates: similar pictures in groups, a picture in the quick view, F8 asking before a group loses its last copy](https://raw.githubusercontent.com/wiki/blue-panels/mcommander/assets/duplicates.gif)

Panel plugins now reach databases and GitHub. The **postgres** plugin browses PostgreSQL servers and shows the rows of a query as a table; the **gh** plugin lists the pull requests and issues of GitHub; the **mongo** and **sqlite** plugins show a collection, a table, a view or a page of rows as a table on F3. Panel plugin modules are opened only when they are first used, so they no longer slow down the start. ([#434](https://github.com/blue-panels/mcommander/pull/434), [#435](https://github.com/blue-panels/mcommander/pull/435), [#438](https://github.com/blue-panels/mcommander/pull/438), [#440](https://github.com/blue-panels/mcommander/pull/440), [#441](https://github.com/blue-panels/mcommander/pull/441), [#443](https://github.com/blue-panels/mcommander/pull/443), [#444](https://github.com/blue-panels/mcommander/pull/444), [#462](https://github.com/blue-panels/mcommander/pull/462))

![A SQLite database as a panel: tables, a view and the schema shown as tables on F3](https://raw.githubusercontent.com/wiki/blue-panels/mcommander/assets/sqlite-tables.gif)

![The GitHub panel: the merged pull requests of the repository, one of them in the quick view](https://raw.githubusercontent.com/wiki/blue-panels/mcommander/assets/github-panel.gif)

The panels and the built-in terminal speak the full **kitty keyboard protocol**. Keys such as Ctrl with a digit work, the key bar follows the modifier you hold, and programs that run in mcterm get the protocol as well. The Win32 input mode of Windows Terminal is supported too. ([#346](https://github.com/blue-panels/mcommander/pull/346), [#383](https://github.com/blue-panels/mcommander/pull/383), [#398](https://github.com/blue-panels/mcommander/pull/398), [#399](https://github.com/blue-panels/mcommander/pull/399), [#401](https://github.com/blue-panels/mcommander/pull/401))

The compare view merges three files. It compares with the xdiff code of git inside the program instead of running diff, lets you pick the base of a merge and shows which file is active and in which direction a change is copied. The git panel shows merge conflicts and opens this merge on Shift-F3. ([#413](https://github.com/blue-panels/mcommander/pull/413), [#415](https://github.com/blue-panels/mcommander/pull/415), [#421](https://github.com/blue-panels/mcommander/pull/421), [#422](https://github.com/blue-panels/mcommander/pull/422))

![A file in conflict in the git panel, merged in the compare view and added to the index](https://raw.githubusercontent.com/wiki/blue-panels/mcommander/assets/merge.gif)

An opt-in **Far mode** gives the panels the keys of Far Manager, including the fast find on Alt with a character. ([#403](https://github.com/blue-panels/mcommander/pull/403), [#437](https://github.com/blue-panels/mcommander/pull/437))

---

## Features

### Panel plugins

* **Duplicate files.** The duplicates plugin, described above, with similar pictures (JPEG and PNG, by a perceptual hash) and texts, a reference directory, F8 that keeps a file changed since the search and asks before a group loses its last copy, and help on F1. ([#463](https://github.com/blue-panels/mcommander/pull/463))

* **PostgreSQL.** A panel plugin for PostgreSQL servers, databases and relations; the rows below the SQL of a query are shown as a table. ([#438](https://github.com/blue-panels/mcommander/pull/438), [#444](https://github.com/blue-panels/mcommander/pull/444))

* **GitHub.** The gh plugin lists the pull requests and issues of a repository. ([#434](https://github.com/blue-panels/mcommander/pull/434))

* **MongoDB.** Alt-F3 opens the query editor for the cluster and the database, the login works through SCRAM proxies, and F3 shows a collection or a bucket as a table. ([#435](https://github.com/blue-panels/mcommander/pull/435), [#440](https://github.com/blue-panels/mcommander/pull/440), [#443](https://github.com/blue-panels/mcommander/pull/443))

* **SQLite.** F3 shows a table, a view or a page of rows as a table. ([#441](https://github.com/blue-panels/mcommander/pull/441))

* **Git panel.** The panel runs the bluerig editor for its Git window, shows merge conflicts and merges them on Shift-F3. ([#407](https://github.com/blue-panels/mcommander/pull/407), [#421](https://github.com/blue-panels/mcommander/pull/421))

* **Access control lists.** An editor of POSIX and Windows ACLs, from the Attributes menu. ([#409](https://github.com/blue-panels/mcommander/pull/409))

* **sftp and shell-link.** sftp uses the default keys and keyboard-interactive authentication; shell-link reports the errors of a remote write or unlink. ([#411](https://github.com/blue-panels/mcommander/pull/411), [#412](https://github.com/blue-panels/mcommander/pull/412))

* **Loading on first use.** Panel plugin modules are opened the first time they are used, with what is known about them kept in a cache. ([#462](https://github.com/blue-panels/mcommander/pull/462))

* **bluerig.** The editor that the git, MongoDB and PostgreSQL panels run is called bluerig now, after coole was renamed; the old settings are still read. ([#467](https://github.com/blue-panels/mcommander/pull/467))

* **Recoding.** Alt-e recodes the names of a plugin panel, as on a local one. ([#442](https://github.com/blue-panels/mcommander/pull/442))

### Built-in terminal (mcterm)

* **Kitty keyboard protocol.** The full protocol in the panels and for the programs in mcterm, Ctrl with a digit, and a key bar that follows the held modifiers. ([#346](https://github.com/blue-panels/mcommander/pull/346), [#383](https://github.com/blue-panels/mcommander/pull/383), [#398](https://github.com/blue-panels/mcommander/pull/398), [#399](https://github.com/blue-panels/mcommander/pull/399))

* **Wide characters and attributes.** Wide characters take two cells, and more SGR attributes are shown. ([#354](https://github.com/blue-panels/mcommander/pull/354))

* **Clipboard of programs.** The OSC 52 clipboard text of a program in mcterm reaches the clipboard. ([#378](https://github.com/blue-panels/mcommander/pull/378))

* **Sessions.** mc can outlive its terminal and be taken over from a new one. ([#423](https://github.com/blue-panels/mcommander/pull/423))

### Editor

* **Embedded syntaxes.** One syntax can be embedded in another, and rule sets can be layered; there is new highlighting for Jinja2, Mermaid, Smarty and git commit messages. ([#404](https://github.com/blue-panels/mcommander/pull/404), [#405](https://github.com/blue-panels/mcommander/pull/405))

* **Bracketed paste.** A paste comes in as one block and is undone in one step. ([#397](https://github.com/blue-panels/mcommander/pull/397))

* **File chooser.** Open file in the editor uses a new file chooser. ([#419](https://github.com/blue-panels/mcommander/pull/419))

### Viewer

* **Plain byte search.** The viewer looks for plain bytes without building a regular expression. ([#458](https://github.com/blue-panels/mcommander/pull/458))

### Compare view

* **Three-way merge.** The compare view merges three files, with a chosen base, the active file and the copy direction shown; files are compared with the xdiff code of git. ([#413](https://github.com/blue-panels/mcommander/pull/413), [#415](https://github.com/blue-panels/mcommander/pull/415), [#422](https://github.com/blue-panels/mcommander/pull/422))

* **Program name and keys.** The compare view is installed as `mcdiff6`; it compares files on "f", and Ctrl-A selects all in the editor. ([#343](https://github.com/blue-panels/mcommander/pull/343), [#416](https://github.com/blue-panels/mcommander/pull/416))

### Interface and core

* **Far mode.** An opt-in mode with the keys of Far Manager and its fast find on Alt with a character. ([#403](https://github.com/blue-panels/mcommander/pull/403), [#437](https://github.com/blue-panels/mcommander/pull/437))

* **Windows Terminal.** The keys of the Win32 input mode are read. ([#401](https://github.com/blue-panels/mcommander/pull/401))

* **Widgets.** Lists and tables draw scrollbars as the skin sets them, a drop-down menu taller than the screen scrolls, and the check boxes of a table row get a cursor. ([#408](https://github.com/blue-panels/mcommander/pull/408), [#432](https://github.com/blue-panels/mcommander/pull/432), [#436](https://github.com/blue-panels/mcommander/pull/436))

* **Clipboard of the terminal.** Copying goes to the clipboard of the terminal by OSC 52. ([#430](https://github.com/blue-panels/mcommander/pull/430))

* **Pictures.** Sixel pictures are drawn again after the screen is refreshed. ([#384](https://github.com/blue-panels/mcommander/pull/384))

* **User menu.** Entries can have conditions, and the menu has a file to edit by hand. ([#388](https://github.com/blue-panels/mcommander/pull/388))

---

## Fixes

### Editor

* A ctags jump no longer crashes the editor: the highlighting read the window that had been freed. ([#466](https://github.com/blue-panels/mcommander/pull/466))
* The memory errors valgrind found are fixed, among them a character read past the end of a buffer chunk. ([#469](https://github.com/blue-panels/mcommander/pull/469))
* Undo and redo take a UTF-8 character as a whole. ([#406](https://github.com/blue-panels/mcommander/pull/406))
* The text is drawn when a late answer of the terminal comes at the start, and a dropped answer ends only its own wait. ([#445](https://github.com/blue-panels/mcommander/pull/445), [#447](https://github.com/blue-panels/mcommander/pull/447))
* ctags no longer leaks pointer buffers in tag lookups. ([#459](https://github.com/blue-panels/mcommander/pull/459))

### Viewer and quick view

* The quick view shows the file at once, and pictures in plugin panels with local files. ([#464](https://github.com/blue-panels/mcommander/pull/464), [#465](https://github.com/blue-panels/mcommander/pull/465))
* A plugin entry is fetched once for F3 and the quick view. ([#439](https://github.com/blue-panels/mcommander/pull/439))
* A source gets its own display mode back when the view is done, and hex bytes are shown on a line of their own. ([#400](https://github.com/blue-panels/mcommander/pull/400), [#424](https://github.com/blue-panels/mcommander/pull/424))
* Markdown keeps table rows whole, keeps long code lines inside their frame and shows plain text as text. ([#380](https://github.com/blue-panels/mcommander/pull/380), [#381](https://github.com/blue-panels/mcommander/pull/381), [#446](https://github.com/blue-panels/mcommander/pull/446))

### Built-in terminal (mcterm)

* mcterm answers DSR, starts bash with its own startup file, passes a paste to the shell as one block and waits for the echo only after a whole UTF-8 character. ([#342](https://github.com/blue-panels/mcommander/pull/342), [#356](https://github.com/blue-panels/mcommander/pull/356), [#379](https://github.com/blue-panels/mcommander/pull/379), [#382](https://github.com/blue-panels/mcommander/pull/382))
* Home, End and Shift-Tab reach the shell and the programs as in xterm, and the scroll and tag keys work with the embedded terminal. ([#390](https://github.com/blue-panels/mcommander/pull/390), [#391](https://github.com/blue-panels/mcommander/pull/391), [#393](https://github.com/blue-panels/mcommander/pull/393))
* No line break shows right after Enter, APC, PM and SOS strings are skipped, the right prompt is not read as typed text, and mc quits when the shell behind the panels ends. ([#387](https://github.com/blue-panels/mcommander/pull/387), [#394](https://github.com/blue-panels/mcommander/pull/394), [#431](https://github.com/blue-panels/mcommander/pull/431), [#456](https://github.com/blue-panels/mcommander/pull/456))

### Panel plugins

* mongo: the last bucket keeps the last document of its range. ([#448](https://github.com/blue-panels/mcommander/pull/448), [#450](https://github.com/blue-panels/mcommander/pull/450))
* arcmc reads the table of contents through a hash of the paths. ([#451](https://github.com/blue-panels/mcommander/pull/451))
* F7 makes a directory inside an ftp or sftp connection, and shell-link makes the missing parent directories. ([#452](https://github.com/blue-panels/mcommander/pull/452), [#453](https://github.com/blue-panels/mcommander/pull/453))
* The git panel adds diff to the commit list and the quick view of a commit. ([#425](https://github.com/blue-panels/mcommander/pull/425))
* A plugin goes to the other panel only when it is a panel. ([#427](https://github.com/blue-panels/mcommander/pull/427))

### Interface and core

* A turn of the mouse wheel is no longer taken for a press of a button. ([#433](https://github.com/blue-panels/mcommander/pull/433))
* An external editor or viewer keeps the alternate screen. ([#428](https://github.com/blue-panels/mcommander/pull/428))
* The Win32 input mode is preferred to the kitty protocol, and a paste that comes as its keys is read. ([#402](https://github.com/blue-panels/mcommander/pull/402), [#426](https://github.com/blue-panels/mcommander/pull/426))
* The compare view folds the case of each line on its own. ([#420](https://github.com/blue-panels/mcommander/pull/420))
* The user menu uses the normal terminal handoff outside the panel shell. ([#410](https://github.com/blue-panels/mcommander/pull/410))
* The terminal title names the program by its package. ([#396](https://github.com/blue-panels/mcommander/pull/396))

### Documentation and build

* The documentation lists the real configure options, and configure stops on unknown ones. ([#353](https://github.com/blue-panels/mcommander/pull/353))
* Ordinary builds keep the translation sources unchanged. ([#344](https://github.com/blue-panels/mcommander/pull/344))
