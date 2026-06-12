#!/bin/bash

echo "========================================"
echo "  防灾害专家问答机器人"
echo "  Disaster Prevention Expert Q&A Bot"
echo "========================================"
echo ""
echo "正在启动本地服务器..."
echo "Starting local server..."
echo ""
echo "请在浏览器中访问:"
echo "Please visit in your browser:"
echo "http://localhost:8080"
echo ""
echo "按 Ctrl+C 停止服务器"
echo "Press Ctrl+C to stop the server"
echo ""

cd "$(dirname "$0")"
python3 -m http.server 8080 || python -m http.server 8080
