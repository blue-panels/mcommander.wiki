# Tables of a database (#441, and #440, #443, #444 for MongoDB and
# PostgreSQL): Enter opens a SQLite file as a panel, F3 shows a table, a view
# or the schema.
#
#   ./demo_stand.sh ~/dev/demo_home
#   vhs sqlite-tables.tape
#
# Recorded with the mc installed on the host, the darkfar skin set by the
# stand. Function keys go as Escape and a digit.

Output "../assets/sqlite-tables.gif"

Set FontSize 18
Set FontFamily "JetBrains Mono NL"
Set Width 1400
Set Height 820
Set Padding 10
Set Framerate 12
Set TypingSpeed 60ms

Hide
Type "export PS1='$ ' COLORTERM=truecolor; HOME=$HOME/dev/demo_home mcommander $HOME/dev/demo_home/work/db $HOME/dev/demo_home/work/db" Enter
Sleep 3s
Show
Sleep 1s

# the database file opens as a panel of its tables and views
Down
Sleep 700ms
Enter
Sleep 2500ms

# customers
Down@400ms 2
Sleep 700ms
Escape
Type "3"
Sleep 3s
Escape
Type "0"
Sleep 1s

# orders, a page further down
Down
Sleep 700ms
Escape
Type "3"
Sleep 2500ms
PageDown
Sleep 2500ms
Escape
Type "0"
Sleep 1s

# a view with a join
Up@400ms 2
Sleep 700ms
Escape
Type "3"
Sleep 3500ms
Escape
Type "0"
Sleep 1s

# the schema of the database
Down@300ms 3
Sleep 700ms
Escape
Type "3"
Sleep 3500ms
Escape
Type "0"
Sleep 1500ms
