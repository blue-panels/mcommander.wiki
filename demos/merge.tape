# Merge of three files (#415, #421, #422): the git panel shows a file in
# conflict, the compare view merges it, and the file is resolved.
#
#   ./demo_stand.sh ~/dev/demo_home
#   vhs merge.tape
#
# Recorded with the mc installed on the host, the darkfar skin set by the
# stand. Function keys go as Escape and a digit; the stand moves the merge
# key of the git panel from Shift-F3 to Alt-M, which goes as Escape and m.

Output "../assets/merge.gif"

Set FontSize 18
Set FontFamily "JetBrains Mono NL"
Set Width 1400
Set Height 820
Set Padding 10
Set Framerate 12
Set TypingSpeed 60ms

# Classic DOS/VGA palette: the skin names its colors, and "blue" is navy blue as in Far.
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Hide
Type "export PS1='$ ' COLORTERM=truecolor; HOME=$HOME/dev/demo_home mcommander $HOME/dev/demo_home/work/project $HOME/dev/demo_home/work/project" Enter
Sleep 3s
Show
Sleep 1s

# Command > Plugin panel... > Git status (six above the end of the list)
Escape
Type "9"
Sleep 500ms
Type "c"
Sleep 700ms
Up@300ms 5
Sleep 500ms
Enter
Sleep 1200ms
PageDown
Sleep 300ms
PageDown
Sleep 300ms
Up@250ms 6
Sleep 800ms
Enter
Sleep 2500ms

# the file in conflict, merged on Shift-F3 (Alt-M in the stand)
Down@400ms 3
Sleep 1s
Escape
Type "m"
Sleep 3500ms

# to the conflict, and the line of the right file into the merge
Type "]"
Sleep 1500ms
Escape
Type "6"
Sleep 3s

# F2 saves the merge: no conflict is left, so the file is added to the index
Escape
Type "2"
Sleep 2s
Escape
Type "0"
Sleep 3500ms
