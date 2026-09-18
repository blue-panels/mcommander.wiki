#!/usr/bin/env python3
"""Run mc on a document and press the keys of the markdown demo.

VHS cannot send function keys, and the shell of mcterm takes Ctrl and Alt
combinations at the command line, so md-view.tape starts this driver instead
of mc.  It keeps mc in a pty of its own, copies what mc draws to this
terminal, and writes the real key sequences into that pty.

    python3 md_drive.py <document>
"""

import fcntl
import os
import pty
import select
import struct
import sys
import termios
import time

F3, F8, F10 = b"\x1bOR", b"\x1b[19~", b"\x1b[21~"
PGDN = b"\x1b[6~"
CTRL_S = b"\x13"
TOP = b"g"          # back to the first line of the document
SKIN = "darkfar"


def main():
    if len(sys.argv) < 2:
        sys.stderr.write("usage: md_drive.py <document>\n")
        return 2
    doc = os.path.abspath(sys.argv[1])
    home = os.environ.get("MD_DEMO_HOME", os.path.expanduser("~/.cache/md-demo-home"))
    os.makedirs(home + "/.config/mc6", exist_ok=True)
    with open(home + "/.config/mc6/ini", "w") as ini:
        ini.write("[Midnight-Commander]\nskin=%s\n" % SKIN)

    size = fcntl.ioctl(sys.stdout.fileno(), termios.TIOCGWINSZ, b"\0" * 8)
    rows, cols = struct.unpack("HHHH", size)[:2]

    pid, fd = pty.fork()
    if pid == 0:
        os.environ.update({"HOME": home, "SHELL": "/bin/bash"})
        os.execvp("mc", ["mc", os.path.dirname(doc), os.path.dirname(doc)])

    fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", rows, cols, 0, 0))

    def pump(seconds):
        end = time.time() + seconds
        while time.time() < end:
            ready, _, _ = select.select([fd], [], [], 0.02)
            if ready:
                try:
                    data = os.read(fd, 65536)
                except OSError:
                    return
                if data:
                    sys.stdout.buffer.write(data)
                    sys.stdout.buffer.flush()

    def send(keys, seconds=0.8):
        os.write(fd, keys)
        pump(seconds)

    pump(2.0)
    send(CTRL_S, 0.4)
    send(os.path.basename(doc)[:-1].encode(), 1.0)

    # the markdown itself first
    send(F3, 1.5)
    send(F8, 2.0)
    for _ in range(5):
        send(PGDN, 1.3)

    # then the same document rendered, with a stop at every drawing
    send(TOP, 0.8)
    send(F8, 2.5)
    for step in range(6):
        send(PGDN, 3.0 if step in (2, 3, 4) else 1.6)
    pump(2.0)

    # mc is left on the screen: quitting it would put the replies of the
    # terminal queries on the shell prompt, and the tape would record them
    os.kill(pid, 9)
    return 0


if __name__ == "__main__":
    sys.exit(main())
