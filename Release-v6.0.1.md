# mcdev v6.0.1 (2026-07-19)

Based on GNU Midnight Commander 4.8.33.

## mcedit

### Features

- Improve highlighting and navigation for plain-text / long-line files (#78)
- editor: add Macro Explorer dialog (CK_MacroExplorer, Alt-Shift-M) (#65)
- Undo History  (#63)
- Editor: add sudo save fallback on permission denied (EACCES) (#10)
- editor: Add code folding with bracket-scope detection and visual fold indicators (#3)

### Fixes

- editor: make vertical (column) blocks rectangular (#79)
- editor: fix 'Paste output of external command' to work correctly in TUI (#64)

## mcview

### Features

- viewer: structured (tree) display mode for JSON, YAML, XML and HTML (#80)
- vterm: track last TUI frame inside alt-screen bracket for viewer (#58)
- viewer/filter: add Filter Check dialog with match highlight (#56)
- viewer: add search-type/options dialog to filter mode (#55)
- viewer: add scroll-region, VPA, ECH and fix cursor/erase bounds (#54)
- Dev viewer terminal support (#53)
- viewer: add grep-style live filter mode (#51)
- Title: viewer: add ANSI SGR color rendering (#47)
- Dev viewer stream cleanup (#41)
- mcview: markdown (#30)

### Fixes

- vterm: fix alt-screen handling and ESC[J in viewer/vterm (#57)
- viewer: fix filter integration -- empty-state, hex, mode guards (#52)
- viewer: fix crash when viewing files with PK/ZIP magic bytes (#26)

## Panel

### Features

- filemanager: add FAR-style panel view modes (#75)
- persistent PTY terminal widget with cmdline input integration (#61)
- panel: use built-in diff viewer instead of external mcdiff (#35)

### Fixes

- filemanager: switch panel back to listing before toggling visibility (#77)

## Core

### Features

- mc.ext: add procyon as Java class decompiler (#46)
- Add Key Bindings, Learn Terminal Keys and Key Sniffer dialogs (#36)
- history: add incremental text filter to history popups (#27)
- ext: add markdown nroff view with table formatting in doc.sh (#23)
- Issue #7: Learn keys with Ctrl/Meta/Shift modifiers (#8)

## Plugins

### arcmc

- Dev arcmc jar support (#48)
- arcmc: improvements (#22)
- arcmc: new archive browser (#21)

### ctags

- mcedit ctags navigator plugin  (#66)

### docker

- Docker container logs: tunable fetch (Alt-s) (#74)
- docker: add connection profiles and SSH support (#45)

### ftp

- ftp-panel: add FTP/FTPS plugin on top of panel cache core improvements (#18)

### git

- fix: git: fix commits view range and default sort order (#50)
- git: add favorites panel, Enter navigates other panel (#44)
- Core plugin host API cleanup + Git panel plugin with commits/branches navigation and internal diff integration (#12)

### k8s

- k8s panel plugin (#73)

### mongodb

- panel-plugins: add MongoDB browser plugin (#72)

### panelize

- panel-plugins: convert External Panelize to a panel plugin (#70)

### plugin API / infra

- fix: Dev pp ext preservation (#49)
- history support for panel plugins (#43)
- fix: panel: restore column format after plugin close (#40)
- panel: add Alt-F1/Alt-F2 drive menu for plugin panels (#33)
- plugins: load from user directory in addition to system directory (#31)
- integrate plugin menu (#20)
- plugins: adopt new panel plugin API (mc_pp_add_entry, put_file/save_file, MC_PPR_CLOSE) (#17)
- Dev mcedit plugins (#6)
- Panel Plugin Framework: dynamic loading and new panel plugins (#4)

### s3

- S3 plugin: R2 compatibility, help, plugin subdirectory layout (#32)
- s3 panel plugin (#25)

### samba

- fix: samba: fix navigation, add help (#34)

### sftp

- sftp: fix troubles (#29)
-  sftp: extend SFTP plugin with tabbed dialog (#19)

## Internal

- build(deps): bump actions/checkout from 6 to 7 (#76)
- ci: skip transifex upload in forks (#69)
- ci: skip update-skins in forks (#68)
- ci: skip call-update-sources in forks (#67)
- build(deps): bump actions/github-script from 7 to 9 (#62)
- docker: split panel plugin into domain modules and improve mount flow (#42)
- vfs: remove old built-in sftpfs VFS module (#39)
- vfs: remove old built-in ftpfs VFS module (#38)
- table: switch WTable to model-backed datasource API (#37)
- panel-plugins: replace custom hotkey parsers with tty_keyname_to_keyc… (#28)
- build: use pkg-config to detect libsmbclient (#24)
- Build panel plugins: always include hello and build samba only when libsmbclient is available (#13)
- spell: switch debug logging to mc_log/g_debug (#11)
