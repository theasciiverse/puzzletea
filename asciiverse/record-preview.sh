#!/bin/sh
# Records the catalog preview, asciiverse/puzzletea.cast, to hub/RECORDING.md
# (100x30): the main menu, Play, the Create screen and its puzzle pool,
# Netwalk picked and generated, then tiles turned towards the server.
# asciinema runs in a detached 100x30 tmux pane, a real terminal that
# answers Bubble Tea's start-up queries (a scripted pty that does not
# leaves stray redraws), and the keys go in through tmux. A throwaway HOME
# keeps the recording machine's saves and stats out of it.
#
#   go build -o out/puzzletea . && asciiverse/record-preview.sh
set -eu
cd "$(dirname "$0")/.."
out=asciiverse/puzzletea.cast
tmp=$(mktemp -d)
s=puzzletea-rec
trap 'tmux kill-session -t $s 2>/dev/null || true; rm -rf "$tmp"' EXIT
cp out/puzzletea "$tmp/"
rm -f "$out"
tmux new-session -d -s $s -x 100 -y 30 -c "$tmp" \
  "env -i PATH=/usr/bin:/bin HOME=$tmp USER=player LOGNAME=player \
     TERM=xterm-256color COLORTERM=truecolor LANG=C.UTF-8 \
   asciinema rec --window-size 100x30 --idle-time-limit 2 \
     --capture-env TERM,COLORTERM,LANG --title PuzzleTea \
     --command ./puzzletea $PWD/$out"
k() { tmux send-keys -t $s "$@"; }
w() { sleep "$1"; }
w 3; k Enter; w 1.5; k Enter; w 2.5
for i in 1 2 3 4; do k Down; w 0.35; done
w 0.4; k Space; w 1.2; k Tab; w 0.3; k Tab; w 0.3; k Tab; w 0.8; k Enter; w 3
for step in Space Space Right Space Down Space Space Left Space Down Space Right Right Space Up Space; do
  k "$step"; w 0.5
done
w 2.5; k q; w 1; k C-c; w 2
ls -la "$out"
