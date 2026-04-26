#!/bin/bash

PORT=$1

if [ -z "$PORT" ]; then
  echo "Usage: $0 <port>"
  exit 1
fi

PID=$(netstat -ano | grep LISTENING | grep ":$PORT" | awk '{print $NF}')

if [ -z "$PID" ]; then
  echo "No process found listening on port $PORT"
  exit 0
fi

echo "Killing process $PID on port $PORT"
taskkill //PID $PID //F
