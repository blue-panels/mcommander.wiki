# arcmc pack: create an archive from tagged files (#21).
# Record with:  ./record.sh arcmc
#
# Notes:
#  - VHS cannot send F-keys, so "Create archive" (F11 in the plugin) is
#    reached through the menu bar instead: Ctrl-G (rebound from F9 in
#    demo.keymap) opens the menu where arcmc registers it.
#  - Launched with --nosubshell so mc shows no shell/host prompt.
#  - mc starts inside the Hide block, so no shell prompt is ever visible.
#
# TUNE: this tape previously pressed Ctrl-A, which demo.keymap never bound,
# so the create-archive dialog never opened. It now goes through the menu
# bar; the menu path (Right count, the item hotkey) and the pack-dialog
# fields still need verifying by hand once.

Output "/out/arcmc.gif"

Set FontSize 18
Set FontFamily "JetBrainsMonoNL NFM Thin"
Set Width 1000
Set Height 620
Set Padding 10
Set Framerate 12

# Classic DOS/VGA palette so mc's ANSI "blue" is a real navy blue,
# not the purplish blue of VHS's default palette.
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Set TypingSpeed 0ms

Hide
Type "rm -rf /tmp/arcdemo && mkdir -p /tmp/arcdemo && cd /tmp/arcdemo" Enter
Type "printf 'alpha\n' > report.txt"                                   Enter
Type "printf 'beta\n'  > notes.txt"                                    Enter
Type "printf 'gamma\n' > data.csv"                                     Enter
Type "clear"                                                           Enter
# Left panel: /tmp/arcdemo, right panel: the mc src tree.
Type "mc --nosubshell /tmp/arcdemo /src/mc/src"                        Enter
Sleep 2s
Show

# Tag all three files with Insert (each press tags and moves down).
Down@250ms 1
Insert@250ms 3
Sleep 600ms

# Open the menu bar and pick arcmc's "Create archive".
# [TUNE] menu position of the item.
Ctrl+g
Sleep 1200ms
Right@350ms 2
Sleep 500ms
Enter
Sleep 1500ms

# Pick the 7z format radio: Tab to the Format group, Down to the 7z item,
# Space to select it.
# [TUNE] verify Tab lands on Format and Down moves onto 7z.
Tab
Sleep 500ms
Down
Sleep 400ms
Space
Sleep 1s
# Confirm (default button OK).
Enter
Sleep 500ms

# Show the pack progress (per-file + total, speed, ETA).
Sleep 2s
# The new archive appears in the panel.
Sleep 2s
