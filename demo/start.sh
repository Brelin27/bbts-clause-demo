#!/usr/bin/env bash
set -euo pipefail

alembic -c backend/alembic.ini upgrade heads
python -m app.import_collection /app/demo

python -m app.worker &
worker_pid=$!
uvicorn demo.server:app --host 0.0.0.0 --port "${PORT:-10000}" &
api_pid=$!

trap 'kill "$worker_pid" "$api_pid" 2>/dev/null || true' EXIT
trap 'exit 0' TERM INT
wait -n "$worker_pid" "$api_pid"
