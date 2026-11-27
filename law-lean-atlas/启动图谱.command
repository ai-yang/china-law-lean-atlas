#!/bin/sh
cd "$(dirname "$0")" || exit 1
if ! command -v python3 >/dev/null 2>&1; then
  echo "请安装 Python 3.8 或更高版本，然后再次打开本文件。"
  read -r _
  exit 1
fi
exec python3 start.py "$@"
