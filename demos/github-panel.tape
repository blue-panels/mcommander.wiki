# GitHub panel plugin (#434): the pull requests of the repository of the
# current directory, the merged ones on Alt-F, and one of them in the quick
# view.
#
#   ./demo_stand.sh ~/dev/demo_home
#   vhs github-panel.tape
#
# Recorded with the mc installed on the host, the darkfar skin set by the
# stand. The panel asks gh for everything: GH_CONFIG_DIR points gh at the
# login of the person who records, nothing is copied into the stand. The left
# panel starts in a clone of blue-panels/mcommander, ~/dev/mc here.
# Function keys go as Escape and a digit, Alt-F as Escape and f.

Output "../assets/github-panel.gif"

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
Type "export PS1='$ ' COLORTERM=truecolor GH_CONFIG_DIR=$HOME/.config/gh; HOME=$HOME/dev/demo_home mcommander $HOME/dev/mc $HOME/dev/demo_home/work" Enter
Sleep 3s
Show
Sleep 1s

# Command > Plugin panel... > GitHub: it starts at the repository of the directory
Escape
Type "9"
Sleep 500ms
Type "c"
Sleep 700ms
Up@300ms 5
Sleep 500ms
Enter
Sleep 1200ms
Down@250ms 4
Sleep 800ms
Enter
Sleep 4s

# the pull requests: the open ones, then on Alt-F the closed and the merged ones
Down
Sleep 500ms
Enter
Sleep 4s
Escape
Type "f"
Sleep 4s
Escape
Type "f"
Sleep 4s

# the duplicates plugin of this release, in the quick view
Down@300ms 9
Sleep 800ms
Escape
Type "9"
Sleep 500ms
Type "r"
Sleep 500ms
Type "q"
Sleep 5s
Up@1500ms 4
Sleep 3s
