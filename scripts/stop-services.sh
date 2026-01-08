#!/bin/bash
# Stop all locally running microservices

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "============================================"
echo "Stopping Microservices"
echo "============================================"

cd "$PROJECT_ROOT/logs"

for pidfile in *.pid; do
    if [ -f "$pidfile" ]; then
        service_name="${pidfile%.pid}"
        if [ -f "$pidfile" ]; then
            pid=$(cat "$pidfile")
            if ps -p "$pid" > /dev/null 2>&1; then
                echo "Stopping $service_name (PID: $pid)..."
                kill "$pid" 2>/dev/null || true
            fi
            rm -f "$pidfile"
        fi
    fi
done

echo ""
echo "All services stopped."
echo ""
