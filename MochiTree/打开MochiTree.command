#!/bin/bash
# MochiTree · 直接用默认浏览器打开（无需服务器）
cd "$(dirname "$0")" || exit 1
open "index.html"
