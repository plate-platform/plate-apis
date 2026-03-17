#!/bin/bash
echo "🚀 Starting all Plate Platform Backend Services..."

# Create logs directory if not exists
mkdir -p ../logs

# Function to start a service
start_service() {
    service_name=$1
    echo "Starting $service_name..."
    cd ../$service_name && go run . serve > ../logs/$service_name.log 2>&1 &
    pid=$!
    echo "Started $service_name (PID $pid)"
}

start_service "assure"
start_service "flows"
start_service "origin"
start_service "workloads"

echo "✅ All backend services started!"
echo "📋 Logs are in plate-apis/logs/"
