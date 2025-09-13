#!/usr/bin/env bash
set -e

URL=$1

if [ -z "$URL" ]; then
  echo "Usage: $0 <graphql-endpoint-url>"
  exit 1
fi

echo "Running smoke test against $URL..."

# Simple query to check if the server is responding
response=$(curl -s -X POST -H "Content-Type: application/json" --data '{"query": "{ __typename }"}' $URL)

if echo "$response" | grep -q '"__typename":"Query"'; then
  echo "Smoke test passed!"
  exit 0
else
  echo "Smoke test failed!"
  echo "Response: $response"
  exit 1
fi
