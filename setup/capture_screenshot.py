"""Capture a genuine screenshot of the running Applya web build via Chrome DevTools Protocol.

Usage:
    python setup/capture_screenshot.py --url http://127.0.0.1:8080/ \
        --output assets/screenshots/01-dashboard.png

Requires only Python standard library and a local Chrome/Chromium installation.
Start a local web server for Source-Code/build/web first, e.g.:
    python -m http.server 8080 --directory Source-Code/build/web
"""

import argparse
import base64
import hashlib
import json
import os
import socket
import struct
import subprocess
import sys
import tempfile
import time
import urllib.request


CHROME_CANDIDATES = [
    os.path.expandvars(r"%ProgramFiles%\Google\Chrome\Application\chrome.exe"),
    os.path.expandvars(r"%ProgramFiles (x86)\Google\Chrome\Application\chrome.exe"),
    os.path.expandvars(r"%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"),
]


def find_chrome():
    for path in CHROME_CANDIDATES:
        if os.path.isfile(path):
            return path
    raise RuntimeError("Chrome executable not found")


def http_json(url):
    with urllib.request.urlopen(url, timeout=10) as resp:
        return json.loads(resp.read().decode("utf-8"))


class CDPClient:
    """Minimal RFC6455 WebSocket client for Chrome DevTools Protocol."""

    def __init__(self, ws_url):
        assert ws_url.startswith("ws://")
        rest = ws_url[5:]
        host_port, path = rest.split("/", 1)
        host, port = host_port.split(":")
        self.sock = socket.create_connection((host, int(port)), timeout=30)
        key = base64.b64encode(os.urandom(16)).decode("ascii")
        req = (
            f"GET /{path} HTTP/1.1\r\n"
            f"Host: {host_port}\r\n"
            "Upgrade: websocket\r\n"
            "Connection: Upgrade\r\n"
            f"Sec-WebSocket-Key: {key}\r\n"
            "Sec-WebSocket-Version: 13\r\n\r\n"
        )
        self.sock.sendall(req.encode("ascii"))
        header = b""
        while b"\r\n\r\n" not in header:
            header += self.sock.recv(4096)
        if b"HTTP/1.1 101" not in header:
            raise RuntimeError(f"WebSocket handshake failed: {header[:400]!r}")
        self._buf = header.split(b"\r\n\r\n", 1)[1]
        self._id = 0

    def _recv_exact(self, n):
        while len(self._buf) < n:
            chunk = self.sock.recv(65536)
            if not chunk:
                raise RuntimeError("WebSocket closed")
            self._buf += chunk
        data = self._buf[:n]
        self._buf = self._buf[n:]
        return data

    def _send_frame(self, payload, opcode=0x1):
        mask = os.urandom(4)
        length = len(payload)
        header = bytearray([0x80 | opcode])
        if length < 126:
            header.append(0x80 | length)
        elif length < 65536:
            header.append(0x80 | 126)
            header.extend(struct.pack("!H", length))
        else:
            header.append(0x80 | 127)
            header.extend(struct.pack("!Q", length))
        header.extend(mask)
        masked = bytes(b ^ mask[i % 4] for i, b in enumerate(payload))
        self.sock.sendall(bytes(header) + masked)

    def _recv_frame(self):
        b0, b1 = self._recv_exact(2)
        opcode = b0 & 0x0F
        length = b1 & 0x7F
        if length == 126:
            length = struct.unpack("!H", self._recv_exact(2))[0]
        elif length == 127:
            length = struct.unpack("!Q", self._recv_exact(8))[0]
        if b1 & 0x80:
            mask = self._recv_exact(4)
            data = bytes(b ^ mask[i % 4] for i, b in enumerate(self._recv_exact(length)))
        else:
            data = self._recv_exact(length)
        if opcode == 0x8:
            raise RuntimeError("WebSocket closed by peer")
        return opcode, data

    def call(self, method, params=None):
        self._id += 1
        cid = self._id
        self._send_frame(json.dumps({"id": cid, "method": method, "params": params or {}}).encode())
        while True:
            opcode, data = self._recv_frame()
            if opcode != 0x1:
                continue
            msg = json.loads(data.decode("utf-8"))
            if msg.get("id") == cid:
                if "error" in msg:
                    raise RuntimeError(f"CDP {method} failed: {msg['error']}")
                return msg.get("result", {})

    def close(self):
        try:
            self.sock.close()
        except OSError:
            pass


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--url", required=True)
    parser.add_argument("--output", required=True)
    parser.add_argument("--width", type=int, default=412)
    parser.add_argument("--height", type=int, default=915)
    parser.add_argument("--color-scheme", choices=("light", "dark"), default="light")
    parser.add_argument("--wait", type=float, default=4.0)
    parser.add_argument("--port", type=int, default=9333)
    parser.add_argument("--click", action="append", default=[],
                        help="Click coordinates x,y before capture (repeatable)")
    parser.add_argument("--set-local-storage", action="append", default=[],
                        help="key=value to set in localStorage before reload")
    args = parser.parse_args()

    chrome = find_chrome()
    profile_dir = tempfile.mkdtemp(prefix="applya-chrome-")
    proc = subprocess.Popen([
        chrome,
        "--headless=new",
        "--disable-gpu",
        "--no-first-run",
        "--no-default-browser-check",
        f"--user-data-dir={profile_dir}",
        f"--remote-debugging-port={args.port}",
        "--remote-allow-origins=*",
        "--disable-dev-shm-usage",
        f"--window-size={args.width},{args.height}",
        "about:blank",
    ], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

    try:
        for _ in range(50):
            try:
                targets = http_json(f"http://127.0.0.1:{args.port}/json/list")
                page = next((t for t in targets if t.get("type") == "page"), None)
                if page:
                    break
            except Exception:
                pass
            time.sleep(0.2)
        else:
            raise RuntimeError("Chrome debugging endpoint did not become available")

        cdp = CDPClient(page["webSocketDebuggerUrl"])
        cdp.call("Page.enable")
        cdp.call("Runtime.enable")
        cdp.call("Emulation.setDeviceMetricsOverride", {
            "width": args.width,
            "height": args.height,
            "deviceScaleFactor": 1.0,
            "mobile": True,
        })
        cdp.call("Emulation.setEmulatedMedia", {
            "features": [{"name": "prefers-color-scheme", "value": args.color_scheme}],
        })
        cdp.call("Page.navigate", {"url": args.url})
        time.sleep(args.wait)

        if args.set_local_storage:
            pairs = []
            for item in args.set_local_storage:
                k, _, v = item.partition("=")
                if v not in ("true", "false") and not (v.startswith('"') and v.endswith('"')):
                    v = json.dumps(v)
                pairs.append(f"localStorage.setItem({json.dumps(k)}, {v})")
            expr = "; ".join(pairs)
            cdp.call("Runtime.evaluate", {"expression": expr})
            cdp.call("Page.reload")
            time.sleep(args.wait)

        for click in args.click:
            x, y = (float(v) for v in click.split(","))
            cdp.call("Input.dispatchMouseEvent", {"type": "mousePressed", "x": x, "y": y,
                                                  "button": "left", "clickCount": 1})
            cdp.call("Input.dispatchMouseEvent", {"type": "mouseReleased", "x": x, "y": y,
                                                  "button": "left", "clickCount": 1})
            time.sleep(2.5)

        shot = cdp.call("Page.captureScreenshot", {"format": "png"})
        out = os.path.abspath(args.output)
        os.makedirs(os.path.dirname(out), exist_ok=True)
        with open(out, "wb") as fh:
            fh.write(base64.b64decode(shot["data"]))
        cdp.close()
        print(f"Saved {out} ({os.path.getsize(out)} bytes)")
    finally:
        proc.terminate()
        try:
            proc.wait(timeout=5)
        except subprocess.TimeoutExpired:
            proc.kill()


if __name__ == "__main__":
    main()
