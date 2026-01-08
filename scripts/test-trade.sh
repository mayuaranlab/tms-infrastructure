#!/bin/bash
# Send a test trade to the system

echo "============================================"
echo "Sending Test Trade"
echo "============================================"

# Send a test trade via Kafka
echo "Publishing test trade to Kafka topic: oms.trades.raw"

docker exec kafka kafka-console-producer --bootstrap-server localhost:9092 --topic oms.trades.raw <<EOF
{"externalTradeId":"OMS-TEST-001","orderId":"ORD-001","accountCode":"ACC001","symbol":"AAPL","side":"BUY","quantity":"100","price":"150.50","currency":"USD","tradeDate":"$(date +%Y-%m-%d)","settlementDate":"$(date -v+2d +%Y-%m-%d 2>/dev/null || date -d '+2 days' +%Y-%m-%d)","counterpartyCode":"CP001","venue":"NYSE","tradeTime":"$(date -u +%Y-%m-%dT%H:%M:%SZ)"}
EOF

echo ""
echo "Test trade sent! Check the service logs to see the trade flow."
echo ""
echo "You can also submit trades via REST API:"
echo ""
echo 'curl -X POST http://localhost:8081/api/v1/trades \
  -H "Content-Type: application/json" \
  -d '"'"'{
    "externalTradeId": "OMS-REST-001",
    "orderId": "ORD-002",
    "accountCode": "ACC001",
    "symbol": "GOOGL",
    "side": "BUY",
    "quantity": 50,
    "price": 2800.00,
    "currency": "USD",
    "tradeDate": "'"$(date +%Y-%m-%d)"'",
    "settlementDate": "'"$(date -v+2d +%Y-%m-%d 2>/dev/null || date -d '+2 days' +%Y-%m-%d)"'",
    "counterpartyCode": "CP001",
    "venue": "NASDAQ"
  }'"'"
echo ""
