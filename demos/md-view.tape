# The markdown viewer: F3 on a document, the rendered page, F8 for the source.
# Record with:  ./record.sh md-view   (or: vhs md-view.tape)
#
# md_drive.py runs mc and presses the keys: VHS cannot send function keys and
# the shell of mcterm takes Ctrl and Alt at the command line.

Output "/home/holmes/dev/mcdev.wiki/assets/md-view.gif"

Set FontSize 16
Set FontFamily "JetBrains Mono NL"
Set Width 1200
Set Height 800
Set Padding 10
Set Framerate 12

Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Set TypingSpeed 2ms

Hide
Type "clear; python3 /home/holmes/dev/mcdev.wiki/demos/md_drive.py /home/holmes/dev/mcdev.wiki/demos/sample.md" Enter
Sleep 2s
Show
Sleep 31s
