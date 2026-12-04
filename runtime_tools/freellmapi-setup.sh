#!/bin/sh
# FreeLLMAPI setup script for Alpine Linux via PRoot
# Compatible with busybox/Alpine

set -e

apk add --no-cache nodejs npm git build-base python3

git clone https://github.com/tashfeenahmed/freellmapi.git /root/freellmapi 2>/dev/null || true

cd /root/freellmapi
npm install --no-audit --no-fund
npm run build:server

cd /root/freellmapi/server
nohup node dist/index.js > /root/freellmapi.log 2>&1 &

# Wait for port 3001 to respond (up to 60s)
for i in $(seq 1 60); do
    if nc -z localhost 3001 2>/dev/null; then
        echo "FreeLLMAPI server is ready on port 3001"
        exit 0
    fi
    sleep 1
done

echo "Warning: FreeLLMAPI server did not start within 60 seconds"
exit 1