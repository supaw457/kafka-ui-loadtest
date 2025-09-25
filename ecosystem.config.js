module.exports = {
  apps: [
    {
      name: 'kafka-server',
      script: './kafka/kafka_2.13-4.0.0/bin/kafka-server-start.sh',
      args: './kafka/kafka_2.13-4.0.0/kraft-server.properties',
      instances: 1,
      autorestart: true,
      watch: false,
      max_memory_restart: '2G',
      env: {
        KAFKA_HEAP_OPTS: '-Xmx1G -Xms1G'
      },
      error_file: './logs/kafka-error.log',
      out_file: './logs/kafka-out.log',
      log_file: './logs/kafka-combined.log',
      time: true,
      kill_timeout: 10000,
      min_uptime: '30s',
      max_restarts: 3
    },
    {
      name: 'kafka-cannon',
      script: 'app.js',
      instances: 1,
      autorestart: true,
      watch: false, // เปิดเป็น true ถ้าต้องการให้ restart เมื่อมีการเปลี่ยนไฟล์
      max_memory_restart: '1G',
      env: {
        NODE_ENV: 'development',
        PORT: 3000
      },
      env_production: {
        NODE_ENV: 'production',
        PORT: 3000
      },
      error_file: './logs/pm2-error.log',
      out_file: './logs/pm2-out.log',
      log_file: './logs/pm2-combined.log',
      time: true,
      // Kill timeout เมื่อ graceful shutdown
      kill_timeout: 5000,
      // ปิด automatic restart เมื่อโค้ดมีปัญหา
      min_uptime: '10s',
      max_restarts: 5,
      // รอให้ kafka-server เริ่มก่อน
      wait_ready: true
    }
  ]
};