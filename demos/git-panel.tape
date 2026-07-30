# Git panel plugin (#12, #44): browse a repo as panel contents, and
# view a file's changes with Ctrl-D (git diff, default hotkey_diff).
# Record with:  ./record.sh git-panel
#
# No function keys:
#   Ctrl-K  opens the plugin drive menu (rebound from Alt-F1 in demo.keymap)
#   Ctrl-D  opens the diff of the selected file (git plugin default)
#
# TUNE: the two Down counts below were tuned against a host build with a
# different plugin set. The image pins the plugin set (see Dockerfile), so
# re-verify both counts once against the image and then they stay stable.

Output "/out/git-panel.gif"

Set FontSize 18
Set FontFamily "JetBrainsMonoNL NFM Thin"
Set Width 1000
Set Height 620
Set Padding 10
Set Framerate 12

# Classic DOS/VGA palette so mc's ANSI "blue" is a real navy blue.
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Hide
# Left panel: the mc doc tree; right panel: the src tree. Both live inside
# the cloned repo, which is where the git plugin has something to report.
Type "mc --nosubshell /src/mc/doc /src/mc/src" Enter
Sleep 2s
Show

# Open the plugin drive menu (Ctrl-K = rebound Alt-F1).
Ctrl+k
Sleep 1200ms
# [TUNE] "Git status" position in the drive menu.
Down@350ms 4
Sleep 500ms
Enter
Sleep 2s

# Move to the file modified by the image build (arcmc.c) and open its diff
# with Ctrl-D (git plugin default hotkey_diff; Shift-F3 is only the alt).
# [TUNE] distance from the top of the git panel listing.
Down@450ms 4
Sleep 1s
Ctrl+d
Sleep 1500ms
# Jump to the change (Enter moves the cursor to the next diff hunk).
Enter
Sleep 2500ms

# Leave the diff viewer.
Escape
Sleep 800ms
