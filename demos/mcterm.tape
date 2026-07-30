Output "/home/holmes/dev/mcdev.wiki/assets/mcterm.gif"

Set FontSize 18
Set FontFamily "JetBrains Mono NL Thin"
Set Width 1000
Set Height 620
Set Padding 10
Set Framerate 12

Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Set TypingSpeed 2ms

Sleep 100ms
Type "mc /home/holmes/dev/mc/src /home/holmes/dev/mc/src" Enter
Sleep 1200ms

# Ctrl-O opens the embedded terminal; the shell starts in the panel dir.
Ctrl+o
Sleep 900ms

Type "git status -s"
Sleep 300ms
Enter
Sleep 1600ms

Type "ls | head"
Sleep 300ms
Enter
Sleep 1600ms

# Ctrl-O again returns focus to the panels.
Ctrl+o
Sleep 900ms
