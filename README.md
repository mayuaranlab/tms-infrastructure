# TMS Infrastructure

Infrastructure configurations and deployment scripts for Trade Management System.

## Repository Contents

```
tms-infrastructure/
├── docker/
│   ├── docker-compose.infra.yml      # Kafka, MSSQL, Redis, Schema Registry
│   ├── docker-compose.observability.yml  # Prometheus, Grafana, Jaeger
│   ├── docker-compose.services.yml   # All microservices
│   ├── prometheus/
│   │   └── prometheus.yml
│   ├── grafana/
│   │   └── provisioning/
│   └── promtail/
│       └── promtail-config.yml
│
├── scripts/
│   ├── start-infra.sh                # Start infrastructure
│   ├── start-observability.sh        # Start monitoring
│   ├── stop-all.sh                   # Stop everything
│   ├── create-topics.sh              # Create Kafka topics
│   └── test-trade.sh                 # Send test trade
│
├── kubernetes/                        # (Future)
│   ├── base/
│   ├── overlays/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   └── kustomization.yaml
│
└── terraform/                         # (Future)
    ├── modules/
    ├── environments/
    └── main.tf
```

## Quick Start

### Prerequisites
- Docker Desktop installed and running
- 16GB+ RAM recommended

### Start Infrastructure
```bash
cd docker
docker-compose -f docker-compose.infra.yml up -d
```

### Create Kafka Topics
```bash
./scripts/create-topics.sh
```

### Start Observability (Optional)
```bash
docker-compose -f docker-compose.observability.yml up -d
```

## Service Ports

### Infrastructure
| Service | Port |
|---------|------|
| Kafka | 9092 |
| Schema Registry | 8081 |
| Kafka UI | 8080 |
| MSSQL | 1433 |
| Redis | 6379 |
| Redis Commander | 8079 |

### Observability
| Service | Port |
|---------|------|
| Prometheus | 9090 |
| Grafana | 3000 |
| Jaeger | 16686 |

## Kafka Topics

| Topic | Description |
|-------|-------------|
| oms.trades.raw | Raw trades from OMS |
| trades.validated | Validated trades |
| trades.enriched | Enriched trades |
| trades.rejected | Rejected trades |
| positions.updated | Position updates |
| risk.alerts | Risk alerts |
| settlements | Settlement events |
| notifications | Notifications |

## Database

- **Type**: Microsoft SQL Server 2022
- **Database**: TradeManagement
- **User**: sa
- **Password**: YourStrong@Password123 (change in production!)

## Related Repositories

| Repository | Description |
|------------|-------------|
| [tms-common-events](../tms-common-events) | Avro schemas |
| [tms-common-config](../tms-common-config) | Shared configs |
| [tms-common-observability](../tms-common-observability) | Logging/metrics |
| [trade-ingestion-service](../trade-ingestion-service) | Trade ingestion |
| [trade-enrichment-service](../trade-enrichment-service) | Trade enrichment |
| [position-service](../position-service) | Position management |
| [risk-service](../risk-service) | Risk monitoring |
| [settlement-service](../settlement-service) | Settlement |
| [notification-service](../notification-service) | Notifications |
