#!/bin/sh
# Make the stand the v6.2.0 demos run in: a HOME of their own, so mc reads no
# settings of the person who records, and the files each demo shows.
#
#   ./demo_stand.sh <dir>
#
# The tapes start mc with HOME=<dir> and the darkfar skin.

set -eu

stand=${1:?usage: $0 <dir>}
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

rm -rf "$stand"
mkdir -p "$stand/.config/mc6" "$stand/.local/share" "$stand/.cache" "$stand/work"

cat > "$stand/.config/mc6/ini" <<'INI'
[Midnight-Commander]
skin=darkfar
confirm_exit=false
use_internal_view=true

[Duplicates]
similar=true
similar_method=0
similarity=90
recursive=true
same_content=true
other_panel=false
shell_patterns=true
name=
INI

# The terminal of vhs tells its size in pixels but draws no sixel: pictures go
# to chafa's symbols, which it does draw.
cat > "$stand/.config/mc6/magic.ini" <<'MAGIC'
[image]
Mime=^image/
View=%plugin{lua(lua-chafa):view}
MAGIC

# duplicates: the pictures and texts of dup_images.py
python3 "$here/dup_images.py" "$stand/work/photos"

# merge: a repository with one file in conflict. Shift-F3 merges it; vhs
# sends no function key with a modifier, so the stand moves it to Alt-M.
cat > "$stand/.config/mc6/panels.git.ini" <<'INI'
[git-panel]
hotkey_diff_alt=alt-m
INI

repo=$stand/work/project
mkdir -p "$repo"
(
    cd "$repo"
    export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
    git init -q -b master .
    git config user.name demo
    git config user.email demo@example.org
    printf '[server]\nhost = localhost\nport = 8080\n\n# threads that serve requests\nworkers = 4\n\n# seconds before a request is dropped\ntimeout = 30\n\n# error, info or debug\nlog = info\n' > server.conf
    printf '# demo project\n' > README
    git add . && git commit -qm base
    git switch -qc feature
    sed -i 's/^workers = 4/workers = 16/; s/^log = info/log = debug/' server.conf
    git commit -qam 'feature: more workers, debug log'
    git switch -q master
    sed -i 's/^workers = 4/workers = 8/; s/^timeout = 30/timeout = 60/' server.conf
    git commit -qam 'master: workers and timeout'
    git merge -q feature >/dev/null 2>&1 || true
)

# tables: a small database of a shop for the sqlite panel
mkdir -p "$stand/work/db"
python3 - "$stand/work/db/shop.sqlite" <<'PY'
import random, sqlite3, sys
rnd = random.Random(7)
db = sqlite3.connect(sys.argv[1])
db.executescript("""
CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT, city TEXT, since TEXT);
CREATE TABLE orders (id INTEGER PRIMARY KEY, customer_id INTEGER, item TEXT,
                     qty INTEGER, price REAL, placed TEXT);
CREATE VIEW big_orders AS
    SELECT o.id, c.name, o.item, o.qty * o.price AS total
    FROM orders o JOIN customers c ON c.id = o.customer_id
    WHERE o.qty * o.price > 100;
""")
names = ["Anna Petrova", "Ben Clarke", "Chen Wei", "Dmitri Orlov", "Eva Novak",
         "Farid Haddad", "Greta Lind", "Hugo Martin", "Ines Costa", "Jonas Berg",
         "Kira Sato", "Liam Walsh", "Maya Cohen", "Nils Dahl", "Olga Ivanova"]
cities = ["Berlin", "Belgrade", "Lisbon", "Oslo", "Tallinn", "Prague", "Riga"]
for i, n in enumerate(names, 1):
    db.execute("INSERT INTO customers VALUES (?,?,?,?)",
               (i, n, rnd.choice(cities), "2025-%02d-%02d" % (rnd.randint(1, 12), rnd.randint(1, 28))))
# prices a double holds exactly: the panel prints a REAL with all its digits
items = [("keyboard", 49.5), ("monitor", 189.0), ("mouse", 19.5), ("cable", 7.25),
         ("headset", 64.0), ("dock", 129.0), ("webcam", 39.5), ("lamp", 24.5)]
for i in range(1, 61):
    it, pr = rnd.choice(items)
    db.execute("INSERT INTO orders VALUES (?,?,?,?,?,?)",
               (i, rnd.randint(1, len(names)), it, rnd.randint(1, 4), pr,
                "2026-%02d-%02d" % (rnd.randint(1, 10), rnd.randint(1, 28))))
db.commit()
PY
