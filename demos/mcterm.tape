# Embedded terminal (mcterm, #61): open a shell inside the file manager.
# Record with:  ./record.sh mcterm
#
# No function keys:
#   Ctrl-O toggles the embedded terminal (default Shell binding, VHS-friendly).
#
# Needs mc built with --enable-mcterm (set in the Dockerfile).

Output /out/mcterm.gif

Set FontSize 18
Set FontFamily "JetBrainsMonoNL NFM Thin"
Set Width 1000
Set Height 620
Set Padding 10
Set Framerate 12

# Classic DOS/VGA palette so mc's ANSI "blue" is a real navy blue.
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Hide
# Both panels show the mc source tree.
Type "mc /src/mc/src /src/mc/src" Enter
Sleep 2s
Show

# The two panels first.
Sleep 1500ms

# Ctrl-O opens the embedded terminal; the shell starts in the panel directory.
Ctrl+o
Sleep 1500ms

# Run a command in it. cwd is the panel's, so git sees the repo.
Type "git status -s"
Sleep 600ms
Enter
Sleep 2500ms

# A second command, to show it is a live shell and not a one-shot.
Type "ls -1 | head"
Sleep 600ms
Enter
Sleep 2500ms

# Ctrl-O again returns focus to the panels.
Ctrl+o
Sleep 1500ms
