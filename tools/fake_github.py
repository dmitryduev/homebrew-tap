#!/usr/bin/env python3
"""A stand-in for github.com, to rehearse a release without publishing one.

    python3 tools/fake_github.py OWNER/NAME DIR [PORT] [BIND]

It serves the two kinds of address that a tool's installer and its `update` command ask for:

    /OWNER/NAME/releases/latest               a redirect to .../releases/tag/TAG
    /OWNER/NAME/releases/download/TAG/FILE    the file DIR/TAG/FILE

TAG in the first is whatever the file DIR/latest holds, read at every request, so a rehearsal can
move "the latest release" on by rewriting that file. Fill DIR/TAG with the files of a release
(`gh release download TAG -R OWNER/NAME --dir DIR/TAG`), then point both programs here with
<TOOL>_INSTALLER_GITHUB_BASE_URL=http://127.0.0.1:8617 (the README has the whole rehearsal).

It binds to 127.0.0.1 unless told otherwise, and every request is printed.
"""

import http.server
import os
import re
import sys


def main() -> int:
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    repo = "/" + sys.argv[1].strip("/") + "/releases"
    root = os.path.abspath(sys.argv[2])
    port = int(sys.argv[3]) if len(sys.argv) > 3 else 8617
    bind = sys.argv[4] if len(sys.argv) > 4 else "127.0.0.1"
    download = re.compile(re.escape(repo) + r"/download/([A-Za-z0-9._+-]+)/([A-Za-z0-9._+-]+)")

    class Handler(http.server.BaseHTTPRequestHandler):
        def answer(self, body: bool) -> None:
            path = self.path.split("?")[0]
            if path == f"{repo}/latest":
                with open(os.path.join(root, "latest")) as f:
                    tag = f.read().strip()
                self.send_response(302)
                self.send_header("Location", f"http://{self.headers['Host']}{repo}/tag/{tag}")
                self.send_header("Content-Length", "0")
                self.end_headers()
                return
            wanted = download.fullmatch(path)
            file = os.path.join(root, wanted.group(1), wanted.group(2)) if wanted else None
            if not file or not os.path.isfile(file):
                self.send_error(404)
                return
            self.send_response(200)
            self.send_header("Content-Type", "application/octet-stream")
            self.send_header("Content-Length", str(os.path.getsize(file)))
            self.end_headers()
            if body:
                with open(file, "rb") as f:
                    self.wfile.write(f.read())

        def do_GET(self) -> None:
            self.answer(True)

        def do_HEAD(self) -> None:
            self.answer(False)

        def log_message(self, fmt: str, *args) -> None:
            print(f"{self.headers.get('User-Agent', '-')!r} {fmt % args}", flush=True)

    with http.server.ThreadingHTTPServer((bind, port), Handler) as server:
        print(f"serving {root} as http://{bind}:{port}{repo}/...", flush=True)
        server.serve_forever()
    return 0


if __name__ == "__main__":
    sys.exit(main())
