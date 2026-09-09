Output "/out/skineditor.gif"

Set FontSize 16
Set FontFamily "JetBrains Mono"
Set Width 1200
Set Height 700
Set Padding 10
Set Framerate 12

Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Set TypingSpeed 2ms

# "JetBrains Mono" is the family name fontconfig knows in the image; the
# "NL Thin" name of the older tapes matches nothing and falls back to a
# proportional font.

# The skin editor needs 68x16 and its Color dialog 72x21, hence the wider
# window than the other tapes.

# Skin editor on the gruvbox256 skin: open it from the Plugin panel list,
# walk the keys, recolour two of them with the live preview, save the
# result as a user skin.

Sleep 100ms
Type "mc -S gruvbox256 /src/mc/src /src/mc/misc/skins" Enter
Sleep 1500ms

# Alt-P (Esc p): the Plugin panel chooser; "3" jumps to Skin editor.
Escape
Type "p"
Sleep 1200ms
Type "3"
Sleep 800ms
Enter
Sleep 2000ms

# Walk the keys of the skin: the sample on the right follows the cursor.
Down
Sleep 900ms
Down
Sleep 900ms
Up
Sleep 900ms

# Space: everything that is not this key turns gray.
Space
Sleep 1500ms
Space
Sleep 800ms

# Enter: the Color dialog for "File under cursor". The cursor starts on
# the current foreground, so Up and Left x7 first bring it to black, the
# corner of the 16-color grid; then the second row, seventh cell is yellow.
# Space picks the cell under the cursor and the sample, the pane behind the
# dialog and the screen follow at once. "b" is Bold, "o" OK.
Enter
Sleep 1500ms
Up
Left
Left
Left
Left
Left
Left
Left
Sleep 400ms
Down
Sleep 400ms
Right
Sleep 250ms
Right
Sleep 250ms
Right
Sleep 250ms
Right
Sleep 250ms
Right
Sleep 250ms
Right
Sleep 400ms
Space
Sleep 1200ms
Type "b"
Sleep 1200ms
Type "o"
Sleep 1200ms

# The next key, "Marked file": a new foreground, bright green: the corner
# again, then the second row, third cell.
Down
Sleep 900ms
Enter
Sleep 1500ms
Up
Left
Left
Left
Left
Left
Left
Left
Sleep 400ms
Down
Sleep 300ms
Right
Sleep 250ms
Right
Sleep 400ms
Space
Sleep 1200ms
Type "o"
Sleep 1200ms

# F2 (Esc 2): save. A system skin is saved as a copy under a new name.
Escape
Type "2"
Sleep 1200ms
Type "demo"
Sleep 600ms
Enter
Sleep 1500ms

# Esc: leave. mc runs with the new skin; Insert marks a few files to show it.
Escape
Sleep 1500ms
Insert
Sleep 300ms
Insert
Sleep 300ms
Insert
Sleep 2500ms
