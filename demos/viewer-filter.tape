# Viewer grep-style live filter (#51, #55).
# Record with:  ./record.sh viewer-filter
#
# No function keys:
#   Ctrl-L  activate the filter (rebound from F6 in demo.keymap)
#   ] / [   jump to next / previous match
#   Ctrl-T  toggle follow mode
#   q       quit
# Sample log: sample.log.

Output "/out/viewer-filter.gif"

Set FontSize 18
Set FontFamily "JetBrainsMonoNL NFM Thin"
Set Width 1000
Set Height 620
Set Padding 10
Set Framerate 12

# Classic DOS/VGA palette so mc's ANSI "blue" is a real navy blue.
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Hide
Type "mcview /demo/sample.log" Enter
Sleep 1s
Show

# 1) The full log first (INFO / WARN / ERROR mixed).
Sleep 2s

# 2) Activate the filter (Ctrl-L = rebound F6) and keep only ERROR lines.
Ctrl+l
Sleep 800ms
Type "ERROR"
Sleep 800ms
Enter
Sleep 2s

# 3) Jump between matches.
Type "]"
Sleep 900ms
Type "]"
Sleep 900ms
Type "]"
Sleep 1500ms

# Quit.
Type "q"
Sleep 500ms
