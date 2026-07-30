# Hide the left panel and run a shell command under it (#77 toggle).
# Record with:  ./record.sh panel-hide
#
# No function keys:
#   Ctrl-W  hides/shows the left panel (rebound from Ctrl-F1 in demo.keymap)
#
# Needs the subshell (so the command output shows under the hidden panel),
# hence NO --nosubshell here.

Output "/out/panel-hide.gif"

Set FontSize 18
Set FontFamily "JetBrainsMonoNL NFM Thin"
Set Width 1000
Set Height 620
Set Padding 10
Set Framerate 12

# Classic DOS/VGA palette so mc's ANSI "blue" is a real navy blue.
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Hide
# Both panels show src.
Type "mc /src/mc/src /src/mc/src" Enter
Sleep 2s
Show

# Two panels visible.
Sleep 1500ms

# Hide the left panel (Ctrl-W = rebound Ctrl-F1); the subshell area opens
# where it was.
Ctrl+w
Sleep 1500ms

# Run a command in the freed area. Both panels are src, so cwd is src
# -> `ls` lists the src tree.
Type "ls"
Sleep 600ms
Enter
Sleep 2500ms

# Show the panel again.
Ctrl+w
Sleep 1200ms
