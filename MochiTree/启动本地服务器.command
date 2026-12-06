#!/bin/bash
# MochiTree · 启动本地服务器，浏览器访问 http://127.0.0.1:8123/
cd "$(dirname "$0")" || exit 1

PORT=8123
PY="/Users/henry-macbookair/.dsh/dsh-runtimes/dsh-primary-runtime/dependencies/python/bin/python3"
if [ ! -x "$PY" ]; then
  PY="$(command -v python3 || true)"
fi

if [ -n "$PY" ] && "$PY" -c "import http.server" >/dev/null 2>&1; then
  ( sleep 0.8; open "http://127.0.0.1:$PORT/" ) &
  echo ""
  echo "  MochiTree 本地服务器已启动"
  echo "  地址：http://127.0.0.1:$PORT/"
  echo ""
  echo "  关闭这个终端窗口即可停止服务器。"
  echo ""
  "$PY" -m http.server "$PORT" --bind 127.0.0.1
else
  echo "未找到可用的 Python，改为直接打开页面。"
  open "index.html"
fi
