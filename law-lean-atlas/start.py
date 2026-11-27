#!/usr/bin/env python3
"""在本机运行四法关系图，不需要安装第三方 Python 包。"""
import argparse
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import webbrowser


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--no-browser", action="store_true", help="仅打印地址，不自动打开浏览器")
    args = cli.parse_args()
    directory = Path(__file__).resolve().parent / "web" / "dist"
    if not (directory / "atlas.json").is_file() or not (directory / "index.html").is_file():
        cli.exit(1, "缺少网站文件，请完整解压项目后再运行。\n")
    handler = partial(SimpleHTTPRequestHandler, directory=str(directory))
    with ThreadingHTTPServer(("127.0.0.1", 0), handler) as server:
        url = f"http://127.0.0.1:{server.server_port}/"
        print(url, flush=True)
        print("四法关系图已启动。在浏览器打开上方地址。按 Ctrl+C 结束。", flush=True)
        if not args.no_browser:
            webbrowser.open_new_tab(url)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass


if __name__ == "__main__":
    main()
