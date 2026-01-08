#!/bin/bash
# Start Observability Stack (Prometheus, Grafana, Jaeger, Loki)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "============================================"
echo "Starting Observability Stack"
echo "============================================"

cd "$PROJECT_ROOT/docker"

# Create network if not exists
docker network create tms-network 2>/dev/null || true

# Start observability services
echo "Starting Prometheus, Grafana, Jaeger, Loki..."
docker-compose -f docker-compose.observability.yml up -d

echo ""
echo "============================================"
echo "Observability Stack is ready!"
echo "============================================"
echo ""
echo "Services available at:"
echo "  - Prometheus:  http://localhost:9090"
echo "  - Grafana:     http://localhost:3000 (admin/admin)"
echo "  - Jaeger:      http://localhost:16686"
echo ""
