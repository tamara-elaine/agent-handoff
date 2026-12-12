#!/bin/sh
# Launch an executor on a handoff file, in the background, with stdin closed.
# Usage: EXECUTOR_CMD="your-agent-cli run" ./dispatch.sh HANDOFF-topic-date.md
set -e
[ -n "$EXECUTOR_CMD" ] || { echo "set EXECUTOR_CMD"; exit 2; }
[ -f "$1" ] || { echo "handoff file not found: $1"; exit 2; }
HANDOFF=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
nohup $EXECUTOR_CMD "Read $HANDOFF and execute it fully. Append what you did and the proof to its Result section." \
  < /dev/null > "$HANDOFF.run.log" 2>&1 &
echo "started pid $! ; log: $HANDOFF.run.log"
