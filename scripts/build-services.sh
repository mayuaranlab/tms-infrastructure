#!/bin/bash
# Build all microservices

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "============================================"
echo "Building Trade Management System"
echo "============================================"

cd "$PROJECT_ROOT"

# Build the parent POM and all modules
echo "Building all modules..."
./mvnw clean install -DskipTests

echo ""
echo "============================================"
echo "Build complete!"
echo "============================================"
echo ""
echo "To run services locally:"
echo "  1. Start infrastructure: ./scripts/start-infra.sh"
echo "  2. Run services: ./scripts/run-services.sh"
echo ""
