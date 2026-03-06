#!/bin/bash

# One-Click Starter for social-auto-upload (Git Bash Simple Version)
# 此版本在后台启动服务，日志输出到文件

echo "=================================================="
echo "  Starting social-auto-upload Servers..."
echo "=================================================="
echo ""

# 创建日志目录
mkdir -p logs

echo "[1/2] Starting Python Backend Server..."
nohup python sau_backend.py > logs/backend.log 2>&1 &
BACKEND_PID=$!
echo "  Backend PID: $BACKEND_PID"

echo "[2/2] Starting Vue.js Frontend Server..."
cd sau_frontend
nohup npm run dev -- --host 0.0.0.0 > ../logs/frontend.log 2>&1 &
FRONTEND_PID=$!
echo "  Frontend PID: $FRONTEND_PID"
cd ..

echo ""
echo "=================================================="
echo "  Servers started in background!"
echo ""
echo "  Backend PID:  $BACKEND_PID"
echo "  Frontend PID: $FRONTEND_PID"
echo ""
echo "  Logs:"
echo "    - Backend:  logs/backend.log"
echo "    - Frontend: logs/frontend.log"
echo ""
echo "  To stop servers:"
echo "    kill $BACKEND_PID $FRONTEND_PID"
echo "=================================================="

# 保存 PID 到文件方便后续管理
echo "$BACKEND_PID $FRONTEND_PID" > .server_pids
echo "  PID saved to .server_pids"
