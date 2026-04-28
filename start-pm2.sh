#!/bin/bash

BASEDIR="$(cd "$(dirname "$0")" && pwd)"
KAFKA_DIR="$BASEDIR/kafka/kafka_2.13-4.2.0"
KAFKA_CONFIG="$KAFKA_DIR/kraft-server.properties"
KAFKA_STORAGE_DIR="$BASEDIR/kafka-logs"
LOG_DIR="$BASEDIR/logs"

echo "🚀 Starting Kafka Cannon with PM2..."

# สร้างโฟลเดอร์ logs ถ้ายังไม่มี
mkdir -p logs

# ตรวจสอบว่า Kafka cluster ID มีหรือไม่ ถ้าไม่มีให้สร้าง
if [ ! -f "./kafka/cluster-id.txt" ]; then
    echo "📝 Generating Kafka cluster ID..."
    cd kafka/kafka_2.13-4.2.0
    KAFKA_CLUSTER_ID=$(bin/kafka-storage.sh random-uuid)
    echo $KAFKA_CLUSTER_ID > ../cluster-id.txt
    echo "📝 Formatting storage with cluster ID: $KAFKA_CLUSTER_ID"
    bin/kafka-storage.sh format -t $KAFKA_CLUSTER_ID -c kraft-server.properties --standalone
    cd ../..
fi

# เริ่ม Kafka Server ก่อน
echo "📂 Starting Kafka Server..."
pm2 start ecosystem.config.js --only kafka-server

# รอ Kafka Server เริ่มขึ้นมา
echo "⏳ Waiting for Kafka Server to be ready..."
sleep 10

# ตรวจสอบว่า Kafka Server พร้อมใช้งานหรือไม่
echo "🔍 Checking Kafka Server status..."
until ./kafka/kafka_2.13-4.2.0/bin/kafka-broker-api-versions.sh --bootstrap-server localhost:9092 > /dev/null 2>&1; do
    echo "⏳ Waiting for Kafka to be ready..."
    sleep 5
done

echo "✅ Kafka Server is ready!"

# เริ่ม Node.js Application
echo "🚀 Starting Node.js Application..."
pm2 start ecosystem.config.js --only kafka-cannon

echo ""
echo "🎉 All services started successfully!"
echo ""
echo "📊 View status: pm2 status"
echo "📖 View logs: pm2 logs"
echo "🖥️  Monitor: pm2 monit"
echo "🌐 Open browser: http://localhost:3000"
echo ""
echo "To stop all services: ./stop-pm2.sh"