#!/bin/bash
echo "🚀 Starting all Plate Platform Backend Services..."

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLATE_APIS_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
LOG_DIR="$PLATE_APIS_DIR/logs"

# Create logs directory if not exists
mkdir -p "$LOG_DIR"

# Stop an existing service process if one is already running.
stop_existing_service() {
    service_name=$1

    # Assure always serves on :8085; kill port owner to avoid stale instances.
    if [ "$service_name" = "assure" ]; then
        old_pid=$(lsof -ti tcp:8085 2>/dev/null | head -n 1)
        if [ -n "$old_pid" ]; then
            echo "Stopping existing assure listener on :8085 (PID $old_pid)..."
            kill -9 "$old_pid" >/dev/null 2>&1 || true
            sleep 1
        fi
    fi

    local pattern="${PLATE_APIS_DIR}/${service_name}.*serve"
    if pgrep -f "$pattern" >/dev/null 2>&1; then
        echo "Stopping existing $service_name process..."
        pkill -f "$pattern" >/dev/null 2>&1 || true
        sleep 1
    fi
}

# Function to start a service
start_service() {
    service_name=$1
    stop_existing_service "$service_name"
    echo "Starting $service_name..."
    (
        cd "$PLATE_APIS_DIR/$service_name" || exit 1
        go run . serve > "$LOG_DIR/$service_name.log" 2>&1 &
        pid=$!
        echo "Started $service_name (PID $pid)"
    )
}

start_service "assure"
start_service "flows"
start_service "origin"
start_service "workloads"

echo "✅ All backend services started!"
echo "📋 Logs are in plate-apis/logs/"
