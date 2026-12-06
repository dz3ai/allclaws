#!/usr/bin/env python3
"""Rate-limit-tolerant OpenAI-compatible proxy for free-tier LLM APIs.

Free tiers (Groq, OpenRouter ":free", Z.AI flash, Gemini, ...) enforce
requests/minute, tokens/minute and requests/day with HTTP 429 + Retry-After.
Agent harnesses do not wait on 429s, and they should never hold the real key.
This proxy sits in between:

    harness --(dummy key)--> this proxy --(real key, retries)--> provider

- injects the provider key (read from --api-key-env at start-up, never logged)
- one upstream request at a time, at least --min-interval seconds apart
- on 429 / 5xx / connection errors — and on providers that report a rate limit
  as HTTP 200 with an error body — waits Retry-After (or a backoff), retries up
  to --max-retries, then returns the provider's error unchanged
- passes GET/POST for any /v1/* path through (chat, embeddings, models),
  streaming responses included (retries happen only before a response starts)
- GET /stats returns counters for CI summaries

Standard library only; nothing is written to disk.

Local check without a provider (a stub upstream that 429s twice, then answers):
    python3 scripts/free_llm_proxy.py --upstream http://127.0.0.1:9999/v1 \
        --api-key-env HOME --port 8787
"""

from __future__ import annotations

import argparse
import json
import os
import re
import sys
import threading
import time
import urllib.error
import urllib.request
from datetime import datetime, timezone
from email.utils import parsedate_to_datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

# Headers that must not be copied from the provider's response to ours.
HOP_BY_HOP = {
    "connection", "keep-alive", "proxy-authenticate", "proxy-authorization",
    "te", "trailer", "transfer-encoding", "upgrade", "content-length",
}
# Provider statuses worth waiting for. 4xx other than 429 (bad key, unknown
# model, bad request) are passed straight through: retrying cannot fix them.
RETRY_STATUS = {408, 425, 429, 500, 502, 503, 504, 529}
RESET_HEADERS = (
    "x-ratelimit-reset-requests",
    "x-ratelimit-reset-tokens",
    "x-ratelimit-reset-input-tokens",
    "x-ratelimit-reset-output-tokens",
)

ARGS = None
API_KEY = ""
LOCK = threading.Lock()          # one upstream exchange at a time
LAST_UPSTREAM = 0.0              # monotonic time of the last upstream send
STATS = {
    "requests": 0,
    "by_path": {},
    "upstream_calls": 0,
    "retries": 0,
    "rate_limited": 0,
    "waited_seconds": 0.0,
    "in_bytes": 0,
    "out_bytes": 0,
    "last_status": None,
    "last_path": None,
    "status_counts": {},   # final upstream status -> number of requests
}


def log(msg: str) -> None:
    print(f"[proxy {time.strftime('%H:%M:%S')}] {msg}", flush=True)


def pace() -> None:
    """Keep upstream sends at least --min-interval apart."""
    global LAST_UPSTREAM
    wait = ARGS.min_interval - (time.monotonic() - LAST_UPSTREAM)
    if wait > 0:
        time.sleep(wait)
    LAST_UPSTREAM = time.monotonic()


def retry_after_seconds(headers, attempt: int) -> float:
    """How long the provider asks us to wait (Retry-After, reset headers, or backoff)."""
    cands = []
    ra = headers.get("retry-after")
    if ra:
        try:
            cands.append(float(ra))
        except ValueError:
            try:
                delta = parsedate_to_datetime(ra) - datetime.now(timezone.utc)
                cands.append(delta.total_seconds())
            except Exception:
                pass
    for name in RESET_HEADERS:
        value = headers.get(name)
        if not value:
            continue
        m = re.match(r"^\s*([\d.]+)\s*(ms|s|m|h)?", value)
        if m:
            x = float(m.group(1))
            scale = {"ms": 0.001, "s": 1, "m": 60, "h": 3600}.get(m.group(2) or "s", 1)
            cands.append(x * scale)
    if not cands:
        cands.append(min(60.0, ARGS.backoff * (2 ** (attempt - 1))))
    return max(0.0, max(cands))


# Some providers (Zhipu BigModel, for one) report rate limits as HTTP 200 with an
# error object in the body. Zhipu's codes: 1302 concurrency limit, 1304 daily
# call limit, 1305 requests too frequent.
EMBEDDED_RATE_LIMIT_CODES = {"1302", "1304", "1305"}
EMBEDDED_RATE_LIMIT_TEXT = re.compile(r"rate|frequen|concurren|too many|频率|并发|过快", re.I)


def embedded_rate_limit(data: bytes):
    """(code, message) when a 200 body is really a rate-limit error, else None."""
    try:
        body = json.loads(data) if data else None
    except ValueError:
        return None
    if not isinstance(body, dict) or "choices" in body or not isinstance(body.get("error"), dict):
        return None
    err = body["error"]
    code, message = str(err.get("code", "")), str(err.get("message", ""))
    if code in EMBEDDED_RATE_LIMIT_CODES or EMBEDDED_RATE_LIMIT_TEXT.search(message):
        return code, message
    return None


def open_upstream(method: str, url: str, headers, body):
    req = urllib.request.Request(url, data=body if method == "POST" else None, method=method)
    for k, v in headers.items():
        req.add_header(k, v)
    return urllib.request.urlopen(req, timeout=ARGS.timeout)  # HTTPError raises


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.0"   # one response per connection: no chunked bookkeeping

    def log_message(self, *args):   # replace the default stderr access log
        pass

    def do_GET(self):
        self.relay("GET")

    def do_POST(self):
        self.relay("POST")

    def do_DELETE(self):
        self.relay("DELETE")

    # -- helpers ---------------------------------------------------------
    def send_json(self, status: int, payload) -> None:
        data = json.dumps(payload).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Connection", "close")
        self.end_headers()
        self.wfile.write(data)

    def read_body(self):
        te = (self.headers.get("Transfer-Encoding") or "").lower()
        if "chunked" in te:
            out = bytearray()
            while True:
                size = int(self.rfile.readline().split(b";")[0].strip() or b"0", 16)
                if size == 0:
                    self.rfile.readline()
                    return bytes(out)
                out += self.rfile.read(size)
                self.rfile.readline()
        length = int(self.headers.get("Content-Length") or 0)
        return self.rfile.read(length) if length > 0 else None

    # -- the relay -------------------------------------------------------
    def relay(self, method: str) -> None:
        path = self.path
        if path in ("/", "/healthz"):
            return self.send_json(200, {"ok": True, "upstream": ARGS.upstream})
        if path == "/stats":
            return self.send_json(200, dict(STATS))

        body = self.read_body() if method == "POST" else None
        STATS["requests"] += 1
        STATS["by_path"][path] = STATS["by_path"].get(path, 0) + 1
        STATS["in_bytes"] += len(body or b"")
        STATS["last_path"] = path

        # Clients talk to us at …/v1/<endpoint>, and --upstream already ends in
        # the provider's own /v1 — drop our copy of the prefix before joining.
        rel = path[len("/v1"):] if path == "/v1" or path.startswith("/v1/") else path
        url = ARGS.upstream.rstrip("/") + rel
        fwd = {
            "Authorization": f"Bearer {API_KEY}",
            "Accept": self.headers.get("Accept") or "application/json",
            "User-Agent": "allclaws-free-llm-proxy/1.0",
        }
        if body is not None:
            fwd["Content-Type"] = self.headers.get("Content-Type") or "application/json"

        t0 = time.time()
        with LOCK:
            attempts = 0
            while True:
                attempts += 1
                pace()
                STATS["upstream_calls"] += 1
                try:
                    resp = open_upstream(method, url, fwd, body)
                    status = resp.getcode()
                    headers = resp.headers
                except urllib.error.HTTPError as e:
                    resp, status, headers = e, e.code, e.headers
                except (urllib.error.URLError, TimeoutError, OSError) as e:
                    if attempts > ARGS.max_retries:
                        log(f"{method} {path} -> 502 upstream unreachable after {attempts} attempts: {e}")
                        STATS["last_status"] = 502
                        return self.send_json(502, {"error": {"message": f"upstream unreachable: {e}",
                                                              "type": "proxy_upstream_error"}})
                    wait = min(ARGS.max_wait, ARGS.backoff * (2 ** (attempts - 1)))
                    log(f"{method} {path} upstream error ({e}); retry {attempts}/{ARGS.max_retries} in {wait:.1f}s")
                    STATS["retries"] += 1
                    STATS["waited_seconds"] += wait
                    time.sleep(wait)
                    continue

                if status in RETRY_STATUS and attempts <= ARGS.max_retries:
                    resp.read()
                    wait = retry_after_seconds(headers, attempts)
                    if wait <= ARGS.max_wait:
                        STATS["retries"] += 1
                        if status == 429:
                            STATS["rate_limited"] += 1
                        STATS["waited_seconds"] += wait
                        log(f"{method} {path} <- {status}; retry {attempts}/{ARGS.max_retries} in {wait:.1f}s")
                        time.sleep(wait)
                        continue
                    log(f"{method} {path} <- {status} with a {wait:.0f}s reset (> --max-wait); giving the error to the client")

                # Final response: decide streaming before the headers go out.
                ctype = headers.get("Content-Type", "")
                stream = "text/event-stream" in ctype
                data = None if stream else resp.read()
                hidden = None if stream else embedded_rate_limit(data)
                if hidden and attempts <= ARGS.max_retries:
                    wait = retry_after_seconds(headers, attempts)
                    if wait <= ARGS.max_wait:
                        STATS["retries"] += 1
                        STATS["rate_limited"] += 1
                        STATS["waited_seconds"] += wait
                        log(f"{method} {path} <- 200 carrying a rate-limit error "
                            f"(code {hidden[0] or '?'}: {hidden[1][:60]}); "
                            f"retry {attempts}/{ARGS.max_retries} in {wait:.1f}s")
                        time.sleep(wait)
                        continue
                self.send_response(status)
                for k, v in headers.items():
                    if k.lower() not in HOP_BY_HOP:
                        self.send_header(k, v)
                if data is not None:
                    self.send_header("Content-Length", str(len(data)))
                self.send_header("Connection", "close")
                self.end_headers()
                try:
                    if stream:
                        while True:
                            chunk = resp.read(4096)
                            if not chunk:
                                break
                            STATS["out_bytes"] += len(chunk)
                            self.wfile.write(chunk)
                            self.wfile.flush()
                    else:
                        STATS["out_bytes"] += len(data)
                        self.wfile.write(data)
                except (BrokenPipeError, ConnectionResetError):
                    log(f"{method} {path} client went away mid-response")
                STATS["last_status"] = status
                STATS["status_counts"][str(status)] = STATS["status_counts"].get(str(status), 0) + 1
                log(f"{method} {path} -> {status} ({time.time() - t0:.1f}s, "
                    f"{attempts} attempt{'s' if attempts != 1 else ''}, "
                    f"{len(data) if data is not None else 'stream'} bytes)")
                return


def main() -> int:
    global ARGS, API_KEY
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--upstream", required=True, help="provider base URL up to and including /v1")
    p.add_argument("--api-key-env", default="FREE_LLM_API_KEY", help="env var holding the provider key")
    p.add_argument("--host", default="127.0.0.1", help="bind address (use 0.0.0.0 so containers can reach it)")
    p.add_argument("--port", type=int, default=8787)
    p.add_argument("--min-interval", type=float, default=0.5, help="seconds between upstream sends")
    p.add_argument("--max-retries", type=int, default=10, help="retries per request on 429/5xx/network errors")
    p.add_argument("--max-wait", type=float, default=120.0, help="longest single wait we accept; a longer "
                    "Retry-After (daily cap) is returned to the client as-is")
    p.add_argument("--backoff", type=float, default=3.0, help="base backoff when the provider sends no Retry-After")
    p.add_argument("--timeout", type=float, default=600.0, help="per-call upstream timeout in seconds")
    ARGS = p.parse_args()

    API_KEY = os.environ.get(ARGS.api_key_env, "")
    if not API_KEY:
        print(f"error: ${ARGS.api_key_env} is not set", file=sys.stderr)
        return 2
    if ARGS.upstream.rstrip("/").endswith("/chat/completions"):
        print("error: --upstream is the base URL (…/v1), not the chat endpoint", file=sys.stderr)
        return 2

    server = ThreadingHTTPServer((ARGS.host, ARGS.port), Handler)
    server.daemon_threads = True
    model_hint = " (model ids are passed through unchanged)"
    log(f"listening on {ARGS.host}:{ARGS.port}; upstream {ARGS.upstream}; "
        f"min-interval {ARGS.min_interval}s, max-retries {ARGS.max_retries}, max-wait {ARGS.max_wait:.0f}s{model_hint}")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        log(f"stats {json.dumps(STATS)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
