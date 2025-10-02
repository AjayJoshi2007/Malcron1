#!/bin/bash

echo "Testing support ticket API..."

# Test data
TEST_DATA='{
  "name": "Test User",
  "email": "test@example.com",
  "subject": "Test Support Ticket",
  "priority": "medium",
  "category": "general",
  "message": "This is a test message for the support ticket system."
}'

echo "Sending POST request to /api/support-ticket..."
echo "Data: $TEST_DATA"

curl -X POST http://localhost:8085/api/support-ticket \
  -H "Content-Type: application/json" \
  -d "$TEST_DATA" \
  --connect-timeout 10 \
  --max-time 30 \
  -v

echo ""
echo "Test completed."