#!/bin/sh
# Record the demo GIFs into ../assets/.
#
#   ./record.sh build            build the image (pass MC_REF=... to pin)
#   ./record.sh                  record every tape
#   ./record.sh viewer-tree      record one tape
#
# MC_REF selects the mc revision that gets built and demoed (default master).

set -eu

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
assets=$here/../assets
image=${IMAGE:-mcdev-demos}
mc_ref=${MC_REF:-master}

tapes='arcmc git-panel panel-hide viewer-filter viewer-tree mcterm fold mcstruct skineditor'

if [ "${1:-}" = build ]; then
    docker build --build-arg MC_REF="$mc_ref" -t "$image" "$here"
    exit 0
fi

if ! docker image inspect "$image" >/dev/null 2>&1; then
    echo "$0: image '$image' not found, run '$0 build' first" >&2
    exit 1
fi

[ $# -gt 0 ] && tapes=$*

mkdir -p "$assets"

for tape in $tapes; do
    if [ ! -f "$here/$tape.tape" ]; then
        echo "$0: no such tape: $tape" >&2
        exit 1
    fi
    echo "recording $tape"
    docker run --rm -v "$assets:/out" "$image" "/demo/tapes/$tape.tape"
done
