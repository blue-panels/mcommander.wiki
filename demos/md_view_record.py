#!/usr/bin/env python3
"""Record the markdown viewer demo (assets/md-view.gif).

VHS cannot send function keys, and the shell of mcterm eats Ctrl and Alt
combinations at the command line, so this driver runs mc in a pty of its own
and writes the raw function key sequences.  It saves an asciicast, which agg
turns into the GIF:

    python3 md_view_record.py md.cast "$HOME/.cache/md-demo-home" sample.md 110 36
    agg --font-family "Fira Code,DejaVu Sans" \
        --font-size 14 \
        --theme '000000,aaaaaa,000000,aa0000,00aa00,aa5500,0000aa,aa00aa,00aaaa,aaaaaa,555555,ff5555,55ff55,ffff55,5555ff,ff55ff,55ffff,ffffff' \
        md.cast ../assets/md-view.gif

The HOME argument must be a directory of its own, so the demo does not read
the settings of the user running it.

The font is Fira Code (the fonts-firacode package).  No monospace font
carries the braille block, so DejaVu Sans is named after it as the fallback
that draws the dots of a decision.
"""
import fcntl, json, os, pty, select, struct, sys, termios, time

OUT = sys.argv[1]
HOME = sys.argv[2]
DOC = sys.argv[3]
COLS, ROWS = int(sys.argv[4]), int(sys.argv[5])

pid, fd = pty.fork()
if pid == 0:
    os.environ.update({
        "TERM": "xterm-256color", "LANG": "C.UTF-8", "LC_ALL": "C.UTF-8",
        "HOME": HOME, "SHELL": "/bin/bash", "COLUMNS": str(COLS), "LINES": str(ROWS),
    })
    os.execvp("mc", ["mc", os.path.dirname(DOC), os.path.dirname(DOC)])

fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", ROWS, COLS, 0, 0))
start = time.time()
events = []

def pump(seconds):
    end = time.time() + seconds
    while time.time() < end:
        r, _, _ = select.select([fd], [], [], 0.02)
        if r:
            try:
                data = os.read(fd, 65536)
            except OSError:
                return
            if data:
                events.append([round(time.time() - start, 3), "o",
                               data.decode("utf-8", "replace")])

def send(keys, seconds=0.8):
    os.write(fd, keys)
    pump(seconds)

F3, F8, F10, ESC = b"\x1bOR", b"\x1b[19~", b"\x1b[21~", b"\x1b"
PGDN = b"\x1b[6~"

pump(2.0)
send(b"\x13", 0.4)          # quick search
send(b"sample.m", 1.0)
send(F3, 2.5)               # render the document
for _ in range(6):
    send(PGDN, 1.1)
send(F8, 2.0)               # raw markdown
send(PGDN, 1.2)
send(F8, 1.8)               # back to the rendered page
send(F10, 0.8)
send(F10, 0.5)
send(b"y", 0.5)

os.kill(pid, 9)
head = {"version": 2, "width": COLS, "height": ROWS,
        "env": {"TERM": "xterm-256color", "SHELL": "/bin/bash"}}
with open(OUT, "w") as f:
    f.write(json.dumps(head) + "\n")
    for e in events:
        f.write(json.dumps(e) + "\n")
print("wrote", OUT, len(events), "events")
