"""Serve build/web without HTTP caching (for local preview of fresh builds)."""
import http.server, functools, sys

class NoCache(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()

port = int(sys.argv[1]) if len(sys.argv) > 1 else 8766
handler = functools.partial(NoCache, directory="build/web")
http.server.ThreadingHTTPServer(("127.0.0.1", port), handler).serve_forever()
