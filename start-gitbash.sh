#!/bin/bash

# One-Click Starter for social-auto-upload (Git Bash Version)

echo "=================================================="
echo "  Starting social-auto-upload Servers..."
echo "=================================================="
echo ""

echo "[1/2] Starting Python Backend Server in a new window..."
# 使用 mintty 启动新窗口运行后端
mintty -w full -t "SAU Backend" -e bash -c "cd '$(pwd)' && python sau_backend.py; read -p 'Press Enter to exit...'" &

echo "[2/2] Starting Vue.js Frontend Server in another new window..."
# 使用 mintty 启动新窗口运行前端
mintty -w full -t "SAU Frontend" -e bash -c "cd '$(pwd)/sau_frontend' && npm run dev -- --host 0.0.0.0; read -p 'Press Enter to exit...'" &

echo ""
echo "=================================================="
echo "  Done."
echo "  Two new windows have been opened for the backend"
echo "  and frontend servers. You can monitor logs there."
echo "=================================================="
echo ""

echo "This window will close in 10 seconds..."
sleep 10
