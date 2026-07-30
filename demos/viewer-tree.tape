# Viewer structured (tree) mode on a JSON file (#80).
# Record with:  ./record.sh viewer-tree
#
# All keys are VHS-friendly (no function keys):
#   t toggle tree, arrows/Enter navigate, "/" search, Ctrl-Y copy path,
#   q quit. Sample file: sample.json (avoids JSON quoting in Type).

Output "/out/viewer-tree.gif"

Set FontSize 18
Set FontFamily "JetBrainsMonoNL NFM Thin"
Set Width 1000
Set Height 620
Set Padding 10
Set Framerate 12

# Classic DOS/VGA palette so mc's ANSI "blue" is a real navy blue.
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Hide
Type "mcview /demo/sample.json" Enter
Sleep 1s
Show

# 1) The file first as raw JSON text.
Sleep 2s

# 2) Press t: the same file becomes an expandable tree (the point of #80).
Type "t"
Sleep 2s

# 3) Walk into the nested structure; the status line shows the jq path
#    of the current node as the cursor moves.
Down@450ms 4
Sleep 1s
Enter
Sleep 1500ms
Down@450ms 2
Sleep 1500ms

# 4) Search jumps to a match and expands the path to it through collapsed
#    nodes -- something the text view cannot do. "/" = SearchForward.
Type "/"
Sleep 500ms
Type "copy_path"
Enter
Sleep 2s

# 5) Copy the jq path of that node (Ctrl-Y = rebound Alt-Enter).
Ctrl+y
Sleep 1500ms

# Back to text, then quit.
Type "t"
Sleep 800ms
Type "q"
Sleep 500ms
