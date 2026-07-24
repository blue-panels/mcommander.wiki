# Code folding in mcedit (#3): fold and unfold brace-scoped blocks.
# Record with:  ./record.sh fold
#
# No function keys:
#   Ctrl-G toggles the fold at the cursor (rebound from Alt+Shift+F in
#   demo.keymap, which VHS cannot send).
#
# Fixture: sample.c, a small C file with a few foldable blocks.

Output /out/fold.gif

Set FontSize 18
Set FontFamily "JetBrainsMonoNL NFM Thin"
Set Width 1000
Set Height 620
Set Padding 10
Set Framerate 12

# Classic DOS/VGA palette so mc's ANSI "blue" is a real navy blue.
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Hide
Type "mcedit /demo/sample.c" Enter
Sleep 1s
Show

# The whole file, unfolded.
Sleep 2s

# Move into the clamp() body and fold its enclosing block (Ctrl-G).
Down@120ms 15
Sleep 800ms
Ctrl+g
Sleep 1800ms

# Down to sum_range(), fold it too. The file keeps shrinking as blocks
# collapse to a one-line summary with the matching bracket.
Down@120ms 6
Sleep 800ms
Ctrl+g
Sleep 1800ms

# Down to main(), fold it.
Down@120ms 4
Sleep 800ms
Ctrl+g
Sleep 2s

# Unfold main() again (Ctrl-G on a folded line unfolds it).
Ctrl+g
Sleep 1800ms

# Quit without saving.
Escape
Sleep 500ms
