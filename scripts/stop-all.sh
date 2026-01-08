#!/bin/bash
# Stop all services and infrastructure

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "============================================"
echo "Stopping Everything"
echo "============================================"

# Stop microservices
"$SCRIPT_DIR/stop-services.sh"

cd "$PROJECT_ROOT/docker"

# Stop observability
echo "Stopping observability stack..."
docker-compose -f docker-compose.observability.yml down 2>/dev/null || true

# Stop infrastructure
echo "Stopping infrastructure..."
docker-compose -f docker-compose.infra.yml down 2>/dev/null || true

echo ""
echo "============================================"
echo "All services and infrastructure stopped."
echo "============================================"
