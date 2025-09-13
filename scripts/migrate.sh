#!/usr/bin/env bash
set -e
# Wait for DB
# This is a simple example. In a real-world scenario, you might need a more robust solution.
until psql "$DATABASE_URL" -c '\l' > /dev/null 2>&1; do
  echo "Waiting for database..."
  sleep 3
done

echo "Database is up. Running migrations..."

npm run migrate:deploy

echo "Migrations finished."
