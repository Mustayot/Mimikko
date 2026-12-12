#!/usr/bin/env python3
"""Serve the Live2D viewer from the repository and its model data from a local archive.

The viewer itself (index.html + voice.js) lives in the repository; the models,
textures, motions and voice audio are copyrighted game assets and must stay in
the local archive, outside Git. This server joins the two: it serves the viewer
files from this directory and mounts an arbitrary model directory at /model.

It also generates the model manifest the viewer consumes, so no asset path is
hardcoded anywhere and adding a model is just a matter of dropping it into the
model directory.

Requires: Python 3.9+ (standard library only). A browser to view the result.

Usage:
    python live2d-serve.py --check --model-dir /path/to/live2d-model
    python live2d-serve.py --model-dir /path/to/live2d-model
    python live2d-serve.py --model-dir ../local-assets/live2d --port 9000

Then open http://127.0.0.1:8777/ .

Expected model directory layout (created by extracting the archived game assets):

    <model-dir>/
      clothes/miruku2-default-blue/miruku2_default.model3.json
      accompany/miruku2/pomodoro-miruku2.model3.json
      voice/audios/1.ogg, voice/lipSyncs/1.txt, voice/motions/*.motion3.json

Only *.model3.json files are discovered; the viewer builds everything else from
the manifest, so any directory layout works as long as a model3.json exists.

Exit codes: 0 success, 1 bad layout / no models found / runtime error, 2 bad input.
"""

from __future__ import annotations

import argparse
import http.server
import json
import os
import posixpath
import socketserver
import sys
import urllib.parse

VIEWER_FILES = ("index.html", "voice.js")
MANIFEST_PATH = "/model-manifest.json"
ASSET_EXTENSIONS = {
    ".json", ".png", ".jpg", ".ogg", ".moc", ".moc3", ".wav", ".m4a", ".txt",
    ".motion3.json", ".mtn", ".bmp", ".webp",
}
VENDORED_LIBS = (
    ("live2d.min.js", "Live2D Cubism 2 core (proprietary, not redistributable)"),
    ("live2dcubismcore.min.js", "Live2D Cubism 4 core (proprietary, not redistributable)"),
    ("pixi6.min.js", "PixiJS 6.5.10 (MIT)"),
    ("pixi-live2d-display.min.js", "pixi-live2d-display (MIT)"),
)


class LayoutError(RuntimeError):
    """Raised when the viewer or model directory does not have the expected shape."""


# ---------------------------------------------------------------------------
# manifest generation
# ---------------------------------------------------------------------------
def find_models(model_dir: str) -> list[str]:
    found: list[str] = []
    for dirpath, dirnames, filenames in os.walk(model_dir):
        dirnames[:] = sorted(d for d in dirnames if not d.startswith("."))
        for name in sorted(filenames):
            if name.endswith(".model3.json"):
                rel = os.path.relpath(os.path.join(dirpath, name), model_dir)
                found.append(rel.replace(os.sep, "/"))
    return found


def read_motion_groups(model_dir: str, rel: str) -> dict[str, list[dict]]:
    """Return the model3.json motion groups, or {} when the file is unreadable."""
    try:
        with open(os.path.join(model_dir, *rel.split("/")), "r", encoding="utf-8-sig") as fh:
            data = json.load(fh)
    except (OSError, ValueError):
        return {}
    groups: dict[str, list[dict]] = {}
    raw = data.get("Motions") or {}
    if isinstance(raw, dict):
        for group, entries in raw.items():
            items = []
            for entry in entries or []:
                if isinstance(entry, dict) and entry.get("File"):
                    items.append({"name": entry.get("name") or entry["File"],
                                  "file": entry["File"]})
            if items:
                groups[str(group)] = items
    return groups


def read_hit_areas(model_dir: str, rel: str) -> list[str]:
    try:
        with open(os.path.join(model_dir, *rel.split("/")), "r", encoding="utf-8-sig") as fh:
            data = json.load(fh)
    except (OSError, ValueError):
        return []
    return [str(item.get("Name") or item.get("Id") or "")
            for item in data.get("HitAreas") or [] if isinstance(item, dict)]


def scan_voice(model_dir: str) -> dict | None:
    voice_dir = os.path.join(model_dir, "voice")
    if not os.path.isdir(voice_dir):
        return None
    audio: list[str] = []
    for dirpath, _dirs, filenames in os.walk(os.path.join(voice_dir, "audios")):
        for name in filenames:
            if name.endswith(".ogg"):
                audio.append(name[:-4])
    audio = sorted(set(audio), key=lambda value: (len(value), value))
    if not audio:
        return None
    motions = sorted(
        os.path.splitext(os.path.splitext(name)[0])[0]
        for _dp, _d, files in os.walk(os.path.join(voice_dir, "motions"))
        for name in files if name.endswith(".motion3.json"))
    lipsyncs = sorted(
        name[:-4] for _dp, _d, files in os.walk(os.path.join(voice_dir, "lipSyncs"))
        for name in files if name.endswith(".txt"))
    return {"dir": "voice", "audio": audio, "motions": motions, "lipSyncs": lipsyncs}


def build_manifest(model_dir: str) -> dict:
    models = []
    for rel in find_models(model_dir):
        models.append({
            "id": rel[: -len(".model3.json")].replace("/", ":"),
            "label": rel.rsplit("/", 1)[0] if "/" in rel else rel,
            "file": rel,
            "motions": read_motion_groups(model_dir, rel),
            "hitAreas": read_hit_areas(model_dir, rel),
        })
    return {
        "models": models,
        "voice": scan_voice(model_dir),
    }


def check_layout(viewer_dir: str, model_dir: str) -> tuple[dict, list[str]]:
    warnings: list[str] = []
    if not os.path.isdir(viewer_dir):
        raise LayoutError(f"viewer directory not found: {viewer_dir}")
    for name in VIEWER_FILES:
        if not os.path.isfile(os.path.join(viewer_dir, name)):
            raise LayoutError(f"viewer file missing: {os.path.join(viewer_dir, name)}")
    missing_libs = [name for name, _desc in VENDORED_LIBS
                    if not os.path.isfile(os.path.join(viewer_dir, "lib", name))]
    if missing_libs:
        warnings.append(
            "third-party libraries are not vendored in this repository, and these are "
            "missing: " + ", ".join(missing_libs)
            + " -- fetch them into " + os.path.join(viewer_dir, "lib")
            + " (see tools/assets/README.md)")
    if not os.path.isdir(model_dir):
        raise LayoutError(f"model directory not found: {model_dir}")
    manifest = build_manifest(model_dir)
    if not manifest["models"]:
        raise LayoutError(
            f"no *.model3.json found under {model_dir}; point --model-dir at the "
            "extracted Live2D model tree")
    return manifest, warnings


# ---------------------------------------------------------------------------
# HTTP layer
# ---------------------------------------------------------------------------
class Handler(http.server.BaseHTTPRequestHandler):
    viewer_dir = ""
    model_dir = ""
    model_mount = "/model"
    quiet = False

    server_version = "MimikkoLive2DServe/1.0"

    def log_message(self, fmt: str, *args) -> None:  # noqa: A003 - stdlib signature
        if not self.quiet:
            sys.stderr.write("%s - %s\n" % (self.address_string(), fmt % args))

    # -- helpers ----------------------------------------------------------
    def _send(self, status: int, body: bytes, content_type: str) -> None:
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    def _error(self, status: int, message: str) -> None:
        self._send(status, (message + "\n").encode("utf-8"), "text/plain; charset=utf-8")

    def _safe_join(self, base: str, url_path: str) -> str | None:
        rel = posixpath.normpath(urllib.parse.unquote(url_path)).lstrip("/")
        if rel.startswith("..") or os.path.isabs(rel):
            return None
        return os.path.join(base, *rel.split("/"))

    def _serve_file(self, path: str, default_type: str = "application/octet-stream") -> None:
        if not os.path.isfile(path):
            self._error(404, "not found")
            return
        content_type = default_type
        lowered = path.lower()
        for suffix, kind in ((".html", "text/html; charset=utf-8"),
                             (".js", "text/javascript; charset=utf-8"),
                             (".json", "application/json; charset=utf-8"),
                             (".css", "text/css; charset=utf-8"),
                             (".png", "image/png"), (".jpg", "image/jpeg"),
                             (".ogg", "audio/ogg"), (".webp", "image/webp")):
            if lowered.endswith(suffix):
                content_type = kind
                break
        with open(path, "rb") as handle:
            payload = handle.read()
        self._send(200, payload, content_type)

    # -- routing ----------------------------------------------------------
    def do_GET(self) -> None:  # noqa: N802 - stdlib naming
        parsed = urllib.parse.urlsplit(self.path)
        route = parsed.path

        if route in ("/", "/index.html"):
            self._serve_file(os.path.join(self.viewer_dir, "index.html"),
                             "text/html; charset=utf-8")
            return

        if route == MANIFEST_PATH:
            payload = json.dumps(build_manifest(self.model_dir), indent=2).encode("utf-8")
            self._send(200, payload, "application/json; charset=utf-8")
            return

        mount = self.model_mount.rstrip("/")
        if route == mount or route.startswith(mount + "/"):
            rel = route[len(mount):] or "/"
            target = self._safe_join(self.model_dir, rel)
            if target is None:
                self._error(400, "invalid path")
                return
            if not any(target.lower().endswith(ext) for ext in ASSET_EXTENSIONS):
                self._error(403, "file type not served from the model directory")
                return
            self._serve_file(target)
            return

        target = self._safe_join(self.viewer_dir, route)
        if target is None:
            self._error(400, "invalid path")
            return
        self._serve_file(target)

    def do_HEAD(self) -> None:  # noqa: N802 - stdlib naming
        self.do_GET()


class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True


def main(argv: list[str] | None = None) -> int:
    here = os.path.dirname(os.path.abspath(__file__))
    parser = argparse.ArgumentParser(
        prog="live2d-serve.py",
        description="Serve the Live2D viewer with model data mounted from a local "
                    "archive directory (assets never enter the repository).",
        epilog="Requires: Python 3.9+ standard library, plus a browser to view the result.")
    parser.add_argument("--model-dir", required=True,
                        help="directory holding the extracted Live2D models")
    parser.add_argument("--viewer-dir", default=os.path.join(here, "live2d-viewer"),
                        help="directory holding index.html and voice.js "
                             "(default: ./live2d-viewer)")
    parser.add_argument("--model-mount", default="/model",
                        help="URL prefix the model directory is mounted at (default /model)")
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8777)
    parser.add_argument("--allow-lan", action="store_true",
                        help="bind 0.0.0.0 instead of loopback (exposes the model data)")
    parser.add_argument("--check", action="store_true",
                        help="validate the layout, print the manifest summary and exit")
    parser.add_argument("--quiet", action="store_true", help="do not log requests")
    args = parser.parse_args(argv)

    host = "0.0.0.0" if args.allow_lan else args.host
    try:
        manifest, warnings = check_layout(args.viewer_dir, args.model_dir)
    except LayoutError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1

    for warning in warnings:
        print(f"warning: {warning}", file=sys.stderr)

    if args.check:
        print(f"viewer     {args.viewer_dir}")
        print(f"model-dir  {args.model_dir}")
        print(f"models     {len(manifest['models'])}")
        for model in manifest["models"]:
            groups = ", ".join(f"{name}({len(items)})"
                               for name, items in model["motions"].items()) or "-"
            print(f"  {model['id']}  motions={groups}  hitAreas={len(model['hitAreas'])}")
        voice = manifest["voice"]
        if voice:
            print(f"voice      audio={len(voice['audio'])} motions={len(voice['motions'])} "
                  f"lipSyncs={len(voice['lipSyncs'])}")
        else:
            print("voice      (no voice/ directory next to the models)")
        return 0

    Handler.viewer_dir = os.path.abspath(args.viewer_dir)
    Handler.model_dir = os.path.abspath(args.model_dir)
    Handler.model_mount = args.model_mount
    Handler.quiet = args.quiet
    try:
        with Server((host, args.port), Handler) as httpd:
            print(f"serving {Handler.viewer_dir}", flush=True)
            print(f"mounting {Handler.model_dir} at {args.model_mount}", flush=True)
            print(f"open http://{'127.0.0.1' if host == '0.0.0.0' else host}:{args.port}/",
                  flush=True)
            httpd.serve_forever()
    except OSError as exc:
        print(f"error: cannot serve on {host}:{args.port}: {exc}", file=sys.stderr)
        return 1
    except KeyboardInterrupt:
        print("\nstopped", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
