#!/bin/bash

echo "🛑 Stopping Kafka Cannon services..."

# ปิด Node.js app ใน PM2
echo "🔴 Stopping Node.js app..."
npm run pm2:stop

#!/bin/bash

echo "🛑 Stopping Kafka Cannon services..."

# หยุด Node.js Application ก่อน
echo "🛑 Stopping Node.js Application..."
pm2 stop kafka-cannon 2>/dev/null || echo "kafka-cannon app was not running"

# หยุด Kafka Server
echo "� Stopping Kafka Server..."
pm2 stop kafka-server 2>/dev/null || echo "kafka-server was not running"

# ลบ processes จาก PM2
echo "🗑️  Removing processes from PM2..."
pm2 delete kafka-cannon 2>/dev/null || echo "kafka-cannon app was not in PM2"
pm2 delete kafka-server 2>/dev/null || echo "kafka-server was not in PM2"

# ล้างข้อมูล PM2
echo "🧹 Cleaning up PM2..."
pm2 flush

echo ""
echo "✅ All services stopped successfully!"
echo ""
echo "To start again: ./start-pm2.sh"
BASEDIR="$(cd "$(dirname "$0")" && pwd)"
KAFKA_DIR="$BASEDIR/kafka/kafka_2.13-4.2.0"

if [ -f "$KAFKA_DIR/bin/kafka-server-stop.sh" ]; then
    "$KAFKA_DIR/bin/kafka-server-stop.sh"
    echo "✅ Kafka stopped"
else
    echo "⚠️  Kafka stop script not found, trying to kill processes..."
    pkill -f "kafka.Kafka"
fi

echo "🎉 All services stopped!"
echo "💡 To completely remove PM2 app: npm run pm2:delete"