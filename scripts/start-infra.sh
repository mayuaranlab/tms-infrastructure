#!/bin/bash
# Start Infrastructure Services (Kafka, MSSQL, Redis)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "============================================"
echo "Starting Trade Management System Infrastructure"
echo "============================================"

cd "$PROJECT_ROOT/docker"

# Create network if not exists
docker network create tms-network 2>/dev/null || true

# Start infrastructure services
echo "Starting Zookeeper, Kafka, Schema Registry, MSSQL, Redis..."
docker-compose -f docker-compose.infra.yml up -d

# Wait for services to be healthy
echo ""
echo "Waiting for services to be healthy..."
echo ""

# Wait for MSSQL
echo "Waiting for MSSQL..."
until docker exec mssql /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'YourStrong@Password123' -C -Q "SELECT 1" &>/dev/null; do
    printf '.'
    sleep 2
done
echo " MSSQL is ready!"

# Create database if not exists
echo "Creating TradeManagement database..."
docker exec mssql /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'YourStrong@Password123' -C -Q "IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'TradeManagement') CREATE DATABASE TradeManagement"

# Wait for Kafka
echo "Waiting for Kafka..."
until docker exec kafka kafka-topics --bootstrap-server localhost:9092 --list &>/dev/null; do
    printf '.'
    sleep 2
done
echo " Kafka is ready!"

# Create Kafka topics
echo "Creating Kafka topics..."
docker exec kafka kafka-topics --bootstrap-server localhost:9092 --create --if-not-exists --topic oms.trades.raw --partitions 3 --replication-factor 1
docker exec kafka kafka-topics --bootstrap-server localhost:9092 --create --if-not-exists --topic trades.validated --partitions 3 --replication-factor 1
docker exec kafka kafka-topics --bootstrap-server localhost:9092 --create --if-not-exists --topic trades.enriched --partitions 3 --replication-factor 1
docker exec kafka kafka-topics --bootstrap-server localhost:9092 --create --if-not-exists --topic trades.rejected --partitions 3 --replication-factor 1
docker exec kafka kafka-topics --bootstrap-server localhost:9092 --create --if-not-exists --topic positions.updated --partitions 3 --replication-factor 1
docker exec kafka kafka-topics --bootstrap-server localhost:9092 --create --if-not-exists --topic risk.alerts --partitions 3 --replication-factor 1
docker exec kafka kafka-topics --bootstrap-server localhost:9092 --create --if-not-exists --topic settlements --partitions 3 --replication-factor 1
docker exec kafka kafka-topics --bootstrap-server localhost:9092 --create --if-not-exists --topic notifications --partitions 3 --replication-factor 1
docker exec kafka kafka-topics --bootstrap-server localhost:9092 --create --if-not-exists --topic audit.log --partitions 3 --replication-factor 1

echo ""
echo "============================================"
echo "Infrastructure is ready!"
echo "============================================"
echo ""
echo "Services available at:"
echo "  - Kafka:           localhost:9092"
echo "  - Schema Registry: http://localhost:8081"
echo "  - Kafka UI:        http://localhost:8080"
echo "  - MSSQL:           localhost:1433"
echo "  - Redis:           localhost:6379"
echo "  - Redis Commander: http://localhost:8079"
echo ""
