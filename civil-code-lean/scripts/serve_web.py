#!/usr/bin/env python3
"""Serve the Civil Code explorer and its native Lean evaluator on loopback."""
import argparse
import json
import mimetypes
import os
import re
import subprocess
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import unquote, urlsplit


ROOT = Path(__file__).resolve().parents[1]
WEB = ROOT / "web" / "dist"
BINARY = ROOT / ".lake" / "build" / "bin" / "civil-audit"
MAX_BODY = 65536


def input_args(value):
    required = {"article", "asserted", "denied", "quantities"}
    if not isinstance(value, dict) or value.keys() != required:
        raise ValueError("请求需要条号、肯定事实、否定事实与数值")
    article = value["article"]
    if type(article) is not int or not 1 <= article <= 1260:
        raise ValueError("条号须为 1 至 1260 的整数")
    args = [str(article)]
    for field, sign in (("asserted", "+"), ("denied", "-")):
        facts = value[field]
        if not isinstance(facts, list) or not all(valid_key(k) for k in facts):
            raise ValueError("事实名称应为字符串列表")
        args.extend(sign + k for k in facts)
    quantities = value["quantities"]
    if not isinstance(quantities, dict):
        raise ValueError("数值应按名称填写")
    for key, amount in quantities.items():
        if (not valid_key(key) or "=" in key or not isinstance(amount, str)
                or not re.fullmatch(r"[0-9]+", amount)):
            raise ValueError("数值须为非负整数字符串")
        args.append(f"{key}={amount}")
    return args


def valid_key(key):
    return isinstance(key, str) and key and key.isprintable()


def run_lean(args):
    process = subprocess.run(
        [str(BINARY), "eval-json", *args], cwd=ROOT, capture_output=True,
        encoding="utf-8", timeout=10, check=False,
    )
    if process.returncode:
        error = process.stderr.strip().removeprefix("uncaught exception: ")
        raise ValueError(error or "模型未能识别该组事实")
    return json.loads(process.stdout)


def native_available():
    if not os.access(BINARY, os.X_OK):
        return False
    try:
        return bool(run_lean(["17"]).get("results"))
    except (ValueError, OSError, subprocess.TimeoutExpired):
        return False


class Handler(BaseHTTPRequestHandler):
    def send_bytes(self, status, data, mime, head=False):
        self.send_response(status)
        self.send_header("Content-Type", mime)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Cache-Control", "no-cache")
        self.end_headers()
        if not head:
            self.wfile.write(data)

    def respond(self, status, payload, head=False):
        self.send_bytes(status, json.dumps(payload, ensure_ascii=False).encode(),
                        "application/json; charset=utf-8", head)

    def get_content(self, head=False):
        path = unquote(urlsplit(self.path).path)
        if path == "/api/capabilities":
            self.respond(200, {"nativeLean": self.server.native_lean}, head)
            return
        if path.startswith("/api/") or "\x00" in path:
            self.respond(404, {"error": "未找到此资源"}, head)
            return
        file = (WEB / (path.lstrip("/") or "index.html")).resolve()
        if WEB not in file.parents or not file.is_file():
            self.respond(404, {"error": "未找到此资源"}, head)
            return
        self.send_bytes(200, file.read_bytes(), mimetypes.guess_type(file)[0]
                        or "application/octet-stream", head)

    def do_GET(self):
        self.get_content()

    def do_HEAD(self):
        self.get_content(head=True)

    def do_POST(self):
        if self.path != "/api/eval":
            self.respond(404, {"error": "未找到此接口"})
            return
        if self.headers.get_content_type() != "application/json":
            self.respond(415, {"error": "请以 JSON 提交事实"})
            return
        port = self.server.server_port
        local_hosts = {f"127.0.0.1:{port}", f"localhost:{port}"}
        if port == 80:
            local_hosts.update(("127.0.0.1", "localhost"))
        host = self.headers.get("Host", "").lower()
        origin = self.headers.get("Origin")
        if host not in local_hosts or (origin is not None and origin != "http://" + host):
            self.respond(403, {"error": "仅本机网页可调用求值"})
            return
        if not self.server.native_lean:
            self.respond(503, {"error": "请先运行 lake build 构建 Lean 求值器"})
            return
        try:
            size = int(self.headers.get("Content-Length", "0"))
        except ValueError:
            size = 0
        if not 0 < size <= MAX_BODY:
            self.respond(413 if size > MAX_BODY else 400, {"error": "请求体长度无效"})
            return
        try:
            payload = json.loads(self.rfile.read(size))
            result = run_lean(input_args(payload))
        except (json.JSONDecodeError, UnicodeError, RecursionError):
            self.respond(400, {"error": "JSON 解析失败"})
            return
        except ValueError as error:
            self.respond(400, {"error": str(error)})
            return
        except (OSError, subprocess.TimeoutExpired):
            self.respond(503, {"error": "本机 Lean 求值器暂不可用"})
            return
        self.respond(200, result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=8765)
    args = parser.parse_args()
    with ThreadingHTTPServer(("127.0.0.1", args.port), Handler) as server:
        server.native_lean = native_available()
        mode = "本机 Lean" if server.native_lean else "浏览器求值"
        print(f"http://127.0.0.1:{server.server_port}/  ({mode})", flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass


if __name__ == "__main__":
    main()
