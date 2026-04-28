#!/bin/bash

echo "🛑 Stopping App (nodemon/node)..."

APP_PID=$(ps aux | grep 'nodemon\|node app.js' | grep -v grep | awk '{print $2}')
if [ -n "$APP_PID" ]; then
  kill -15 $APP_PID
  echo "✔️ Sent SIGTERM to App (PID $APP_PID)"
else
  echo "⚠️ App is not running"
fi

echo "🛑 Stopping Kafka..."

KAFKA_PID=$(ps aux | grep kafka.Kafka | grep -v grep | awk '{print $2}')
if [ -n "$KAFKA_PID" ]; then
  kill -15 $KAFKA_PID
  echo "✔️ Sent SIGTERM to Kafka (PID $KAFKA_PID)"
else
  echo "⚠️ Kafka is not running"
fi

echo "🎉 All services stopped!"