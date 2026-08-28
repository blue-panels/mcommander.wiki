# mcstruct: a DBF table as a tree of fields, the hex dump in sync, records
# as a grid. Record with:  ./record.sh mcstruct
#
# VHS-friendly keys only: arrows, Enter, Tab, Escape. Escape leaves the
# grid, Escape again quits mcstruct.

Output "/out/mcstruct.gif"

Set FontSize 18
Set FontFamily "JetBrainsMonoNL NFM Thin"
Set Width 1200
Set Height 720
Set Padding 10
Set Framerate 12

# Classic DOS/VGA palette so mc's ANSI "blue" is a real navy blue.
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Hide
Type "mcstruct /demo/sample.dbf" Enter
Sleep 1500ms
Show

# 1) The header of the DBF as named fields, the def-file that describes it
#    on the right, the hex dump below with the current field highlighted.
Sleep 2s
Screenshot "/out/mcstruct-tree.png"

# 2) Walk the header: the dump and the def-file line follow the cursor.
Down@400ms 6
Sleep 1500ms

# 3) Down to the records: each one is laid out from the field descriptors.
Down@250ms 14
Sleep 1s
Enter
Sleep 1500ms
Screenshot "/out/mcstruct-grid.png"

# 4) Move through the cells of the grid.
Right@400ms 2
Down@400ms 2
Sleep 1500ms

# Back to the tree, then quit.
Escape
Sleep 1s
Escape
Sleep 500ms
