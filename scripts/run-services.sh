#!/bin/bash
# Run all microservices locally (for development)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "============================================"
echo "Starting Microservices (Local Profile)"
echo "============================================"

# Check if infrastructure is running
if ! docker ps | grep -q mssql; then
    echo "ERROR: Infrastructure not running. Please run start-infra.sh first."
    exit 1
fi

cd "$PROJECT_ROOT"

# Function to run a service in background
run_service() {
    local service_name=$1
    local service_dir=$2
    local port=$3

    echo "Starting $service_name on port $port..."
    cd "$PROJECT_ROOT/services/$service_dir"
    nohup java -jar target/*.jar --spring.profiles.active=local > "$PROJECT_ROOT/logs/$service_name.log" 2>&1 &
    echo $! > "$PROJECT_ROOT/logs/$service_name.pid"
    cd "$PROJECT_ROOT"
}

# Create logs directory
mkdir -p "$PROJECT_ROOT/logs"

# Start services with delays to ensure proper ordering
echo ""
echo "Starting Trade Ingestion Service..."
run_service "trade-ingestion" "trade-ingestion-service" 8081
sleep 10

echo "Starting Trade Enrichment Service..."
run_service "trade-enrichment" "trade-enrichment-service" 8082
sleep 5

echo "Starting Position Service..."
run_service "position" "position-service" 8083
sleep 5

echo "Starting Risk Service..."
run_service "risk" "risk-service" 8084
sleep 5

echo "Starting Settlement Service..."
run_service "settlement" "settlement-service" 8085
sleep 5

echo "Starting Notification Service..."
run_service "notification" "notification-service" 8086

echo ""
echo "============================================"
echo "All services started!"
echo "============================================"
echo ""
echo "Services available at:"
echo "  - Trade Ingestion:   http://localhost:8081/swagger-ui.html"
echo "  - Trade Enrichment:  http://localhost:8082/swagger-ui.html"
echo "  - Position:          http://localhost:8083/swagger-ui.html"
echo "  - Risk:              http://localhost:8084/swagger-ui.html"
echo "  - Settlement:        http://localhost:8085/swagger-ui.html"
echo "  - Notification:      http://localhost:8086/swagger-ui.html"
echo ""
echo "Logs are available in: $PROJECT_ROOT/logs/"
echo ""
echo "To stop services: ./scripts/stop-services.sh"
echo ""
