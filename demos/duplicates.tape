# Duplicates panel plugin (#463): find copies and similar pictures, look at
# one in the quick view, and see F8 refuse to take the last copy of a group.
#
#   ./demo_stand.sh ~/dev/demo_home
#   vhs duplicates.tape
#
# Recorded with the mc installed on the host, the darkfar skin set by the
# stand.
#
# Function keys go as Escape and a digit: mc reads Escape 9 as F9.

Output "../assets/duplicates.gif"

Set FontSize 18
Set FontFamily "JetBrains Mono NL"
Set Width 1400
Set Height 820
Set Padding 10
Set Framerate 12
Set TypingSpeed 60ms

Hide
Type "export PS1='$ ' COLORTERM=truecolor; HOME=$HOME/dev/demo_home mcommander $HOME/dev/demo_home/work/photos $HOME/dev/demo_home/work/photos" Enter
Sleep 3s
Show
Sleep 1s

# Command > Find duplicates... (F9, the Command menu, the fourth item from its end)
Escape
Type "9"
Sleep 500ms
Type "c"
Sleep 700ms
Up@300ms 4
Sleep 700ms
Enter
Sleep 3s

# OK: the search runs; similar content is on in the stand
Enter
Sleep 4s

# both texts of the last group, which differ only in their line endings: F8 asks first
Down@200ms 13
Insert
Sleep 400ms
Insert
Sleep 700ms
Escape
Type "8"
Sleep 1500ms
Enter
Sleep 3s
# the default answer keeps the files
Enter
Sleep 2s

# the smaller copy of the sunset, 97% alike, in the quick view of the right panel
Up@300ms 8
Sleep 700ms
Escape
Type "9"
Sleep 500ms
Type "r"
Sleep 500ms
Type "q"
Sleep 3s
Up@600ms 3
Sleep 2500ms

