#!/usr/bin/env python3
"""Repository hygiene check: the rules this repository is supposed to keep.

Scans a working tree (default: the repository root, two levels above this file)
and reports findings for:

  drive-letter-path     hardcoded Windows drive paths, for example "<drive>:/work/..."
  absolute-user-path    absolute home directories, i.e. a user profile root plus a name
  reserved-name         file names Windows reserves (CON, PRN, AUX, NUL, COM1-9,
                        LPT1-9): they cannot be read through the Win32 path API
                        even though they exist on disk
  forbidden-type        binary/asset/credential types that must not be committed
                        (APK, JAR, DEX, SO, keystore, Live2D model and voice data)
  large-file            a file bigger than --max-size-mb
  secret-pattern        private key blocks, cloud key formats, the app asset key
                        literals, and password/secret assignments with a value

It is quiet on a clean tree: one line, exit code 0. Any error-level finding makes
it exit 1, so it can gate acceptance or run in CI. Findings inside the frozen
decompiled tree under archived/decoded/ and inside the generated Java reference
tree under reference/ are reported as "vendored" and do not gate unless
--gate-vendored is passed.

Two narrower categories are also non-gating and are counted separately, so that
the report stays honest without turning a documented decision into a violation:

  vendored           findings inside third-party material kept verbatim
  tracked-by-design  a forbidden file type or an oversized file at a path that
                     TRACKED_BY_DESIGN names, i.e. a build input the repository
                     now carries on purpose (see
                     docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md)

Requires: Python 3.9+ (standard library only).

Usage:
    python repo-hygiene.py
    python repo-hygiene.py ..\\.. --max-size-mb 4
    python repo-hygiene.py --strict                 # warnings also fail
    python repo-hygiene.py --json                   # machine-readable report
    python repo-hygiene.py --check secret-pattern,reserved-name
    python repo-hygiene.py --exclude "docs/evidence/*"

Exit codes: 0 clean (or warnings only), 1 error-level findings, 2 bad input.
"""

from __future__ import annotations

import argparse
import fnmatch
import json
import os
import re
import subprocess
import sys

DEFAULT_EXCLUDES = (".git", "node_modules", ".venv", "venv", "__pycache__", ".idea")

# Extensions that must never be committed. ERROR = policy violation in this
# project, WARN = suspicious here but not always wrong elsewhere.
FORBIDDEN_ERROR = {
    ".apk": "installable package", ".aab": "installable bundle",
    ".jar": "Java archive", ".dex": "Dalvik executable", ".arsc": "resource table",
    ".so": "native library", ".keystore": "signing keystore", ".jks": "signing keystore",
    ".p12": "certificate bundle", ".pfx": "certificate bundle", ".rsa": "signing block",
    ".moc": "Live2D Cubism 2 model", ".moc3": "Live2D Cubism 4 model",
    ".cmo3": "Live2D authoring project", ".can3": "Live2D animation project",
    ".psd": "authoring artwork", ".mko": "voice manifest", ".mkai": "voice module",
    ".mka": "voice archive", ".ogg": "voice audio",
}
FORBIDDEN_WARN = {
    ".zip": "archive", ".png": "raster image", ".jpg": "raster image",
    ".jpeg": "raster image", ".ttf": "font", ".db": "database", ".wav": "audio",
}

RESERVED_NAMES = {"con", "prn", "aux", "nul", "clock$"} | {
    f"{prefix}{index}" for prefix in ("com", "lpt") for index in range(1, 10)}

TEXT_SCAN_LIMIT = 512 * 1024

# A drive letter must not be part of a longer token, so "http://" does not match.
DRIVE_RE = re.compile(r"(?<![\w+.\-])([A-Za-z]):[\\/]")
USER_DIR_RE = re.compile(
    r"(?:[A-Za-z]:[\\/]Users[\\/]|/home/|/Users/)[A-Za-z0-9._\-]+[\\/]")

SECRET_PATTERNS = (
    ("private-key", re.compile(r"-----BEGIN [A-Z ]*PRIVATE KEY-----")),
    # Split so this source file does not match its own secret scan.
    ("app-asset-key", re.compile(r"mimik" + "kouiaeskey[0-9A-Za-z]*")),
    ("aws-access-key", re.compile(r"\b(?:AKIA|ASIA)[0-9A-Z]{16}\b")),
    ("github-token", re.compile(r"\bgh[pousr]_[0-9A-Za-z]{20,}\b")),
    ("slack-token", re.compile(r"\bxox[baprs]-[0-9A-Za-z\-]{10,}\b")),
    ("openai-style-key", re.compile(r"\bsk-[A-Za-z0-9]{20,}\b")),
    ("google-api-key", re.compile(r"\bAIza[0-9A-Za-z_\-]{35}\b")),
    ("assignment", re.compile(
        r"(?i)\b(?:password|passwd|secret|api[_-]?key|access[_-]?token|client[_-]?secret)"
        r"\s*[:=]\s*[\"']([^\"'\n]{8,})[\"']")),
)
PLACEHOLDER_RE = re.compile(
    r"(?i)^(?:<.*>|x{3,}|\*{3,}|\.{3,}|-+|redacted|removed|withheld|changeme|"
    r"example|placeholder|dummy|none|null|todo|your[-_ ].*)$")

# The frozen decompiled tree and the Java tree derived from it are third-party
# artefacts kept verbatim. Their literals (the vendor's own asset key, hardcoded
# Windows paths inside bundled SDKs, raster resources) cannot be cleaned without
# falsifying the record they exist to preserve, so findings inside them are
# reported as "vendored" and do not gate acceptance unless --gate-vendored is
# passed.
VENDORED_PREFIXES = ("archived/decoded/", "reference/")

# Build inputs the repository carries on purpose since it became the primary
# working copy for remote contributors. A forbidden type or an oversized file at
# one of these paths is a documented decision, not a violation: it is reported as
# "tracked-by-design" with the reason, and it does not gate. The decision record
# is docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md.
TRACKED_BY_DESIGN = (
    ("archived/decoded/assets/servants/",
     "first-party character bundle; a rebuild without it is not comparable to the baseline"),
    ("archived/decoded/lib/",
     "ten native libraries, two ABIs; a rebuild without them differs from the baseline"),
    ("baseline/",
     "the reference baseline APK; verify-build.ps1 compares against it"),
    ("upstream/",
     "official vendor samples kept for cross-version comparison"),
    ("dependencies/framework/",
     "apktool framework cache; regenerable, kept so an offline host can build"),
)

CHECKS = ("drive-letter-path", "absolute-user-path", "reserved-name",
          "forbidden-type", "large-file", "secret-pattern")
CONTENT_CHECKS = {"drive-letter-path", "absolute-user-path", "secret-pattern"}


class Finding:
    __slots__ = ("check", "severity", "path", "line", "detail")

    def __init__(self, check: str, severity: str, path: str,
                 line: int | None, detail: str) -> None:
        self.check = check
        self.severity = severity
        self.path = path
        self.line = line
        self.detail = detail

    def as_dict(self) -> dict:
        return {"check": self.check, "severity": self.severity, "path": self.path,
                "line": self.line, "detail": self.detail}

    def __str__(self) -> str:
        where = f"{self.path}:{self.line}" if self.line else self.path
        return f"{self.severity.upper():<7} {self.check:<20} {where}: {self.detail}"


def git_ignored(root: str) -> tuple[set[str], set[str]]:
    """Return (ignored directories, ignored files) relative to `root`.

    A hygiene scan is a scan of what the repository would carry. Generated build
    state — `.gradle/`, `local.properties`, lock files, keystores — is excluded
    from tracking by policy, so reporting it as a finding buries the real ones and
    makes a clean repository look broken for as long as a build is running. When
    Git is unavailable or `root` is not a work tree, nothing is ignored and the
    behaviour is unchanged.
    """
    empty: tuple[set[str], set[str]] = (set(), set())
    try:
        completed = subprocess.run(
            ["git", "-C", root, "status", "--ignored", "--porcelain",
             "--untracked-files=normal"],
            capture_output=True, text=True, timeout=180)
    except (OSError, subprocess.SubprocessError):
        return empty
    if completed.returncode != 0:
        return empty
    dirs: set[str] = set()
    files: set[str] = set()
    for line in completed.stdout.splitlines():
        if not line.startswith("!! "):
            continue
        entry = line[3:].strip().strip('"').replace("\\", "/")
        if entry.endswith("/"):
            dirs.add(entry.rstrip("/"))
        else:
            files.add(entry)
    return dirs, files


def iter_files(root: str, excludes: list[str],
               ignored: tuple[set[str], set[str]] | None = None):
    """Yield (absolute path, repository-relative posix path) for every file."""
    ignored_dirs, ignored_files = ignored or (set(), set())
    for dirpath, dirnames, filenames in os.walk(root):
        relative_dir = os.path.relpath(dirpath, root).replace(os.sep, "/")
        prefix = "" if relative_dir == "." else relative_dir + "/"
        dirnames[:] = sorted(
            name for name in dirnames
            if name not in DEFAULT_EXCLUDES
            and (prefix + name) not in ignored_dirs
            and not any(fnmatch.fnmatch(name, pattern) for pattern in excludes))
        for name in sorted(filenames):
            path = os.path.join(dirpath, name)
            rel = os.path.relpath(path, root).replace(os.sep, "/")
            if rel in ignored_files:
                continue
            if any(fnmatch.fnmatch(rel, pattern) for pattern in excludes):
                continue
            yield path, rel


def reserved_name_problem(rel: str) -> str | None:
    base = rel.rsplit("/", 1)[-1]
    stem = base.split(".", 1)[0].lower()
    if stem in RESERVED_NAMES or base.lower() in RESERVED_NAMES:
        return (f"Windows reserved device name {base!r} cannot be opened through "
                "the Win32 path API")
    return None


def scan_text(text: str) -> list[tuple[str, int, str]]:
    """Return (check, line, detail) triples for one text payload."""
    found: list[tuple[str, int, str]] = []
    for lineno, line in enumerate(text.split("\n"), start=1):
        if len(line) > 4000:
            line = line[:4000]
        if USER_DIR_RE.search(line):
            found.append(("absolute-user-path", lineno,
                          "absolute personal directory path literal"))
        else:
            match = DRIVE_RE.search(line)
            if match:
                found.append(("drive-letter-path", lineno,
                              f"hardcoded drive path {match.group(0)!r}"))
        for label, pattern in SECRET_PATTERNS:
            match = pattern.search(line)
            if not match:
                continue
            value = match.group(1) if match.lastindex else match.group(0)
            if PLACEHOLDER_RE.match(value.strip()):
                continue
            if label == "app-asset-key":
                found.append(("secret-pattern", lineno,
                              f"{label} literal {value[:6]}... (full key withheld)"))
            elif label == "assignment":
                found.append(("secret-pattern", lineno,
                              f"{label} assigns a literal value ({value[:2]}...)"))
            else:
                found.append(("secret-pattern", lineno,
                              f"{label} pattern match ({value[:6]}...)"))
    return found


def tracked_by_design_reason(rel: str) -> str | None:
    """Return the documented reason a payload path is tracked, or None."""
    for prefix, reason in TRACKED_BY_DESIGN:
        if rel.startswith(prefix):
            return reason
    return None


def run(root: str, excludes: list[str], max_size_mb: float, strict: bool,
        enabled: set[str], respect_gitignore: bool = True) -> tuple[list[Finding], int]:
    findings: list[Finding] = []
    scanned = 0
    ignored = git_ignored(root) if respect_gitignore else (set(), set())
    for path, rel in iter_files(root, excludes, ignored):
        scanned += 1
        base = rel.rsplit("/", 1)[-1]
        ext = ("." + base.rsplit(".", 1)[1].lower()) if "." in base else ""

        if "reserved-name" in enabled:
            problem = reserved_name_problem(rel)
            if problem:
                findings.append(Finding("reserved-name", "error", rel, None, problem))

        if "forbidden-type" in enabled:
            if ext in FORBIDDEN_ERROR:
                findings.append(Finding(
                    "forbidden-type", "error", rel, None,
                    f"{ext} ({FORBIDDEN_ERROR[ext]}) must not be committed"))
            elif ext in FORBIDDEN_WARN:
                findings.append(Finding(
                    "forbidden-type", "warning", rel, None,
                    f"{ext} ({FORBIDDEN_WARN[ext]}) normally stays in the local archive"))

        try:
            size = os.path.getsize(path)
        except OSError as exc:
            findings.append(Finding("unreadable", "error", rel, None, str(exc)))
            continue

        if "large-file" in enabled and size > max_size_mb * 1024 * 1024:
            findings.append(Finding(
                "large-file", "error", rel, None,
                f"{size} bytes exceeds the {max_size_mb} MiB limit"))

        if not (enabled & CONTENT_CHECKS):
            continue
        try:
            with open(path, "rb") as handle:
                head = handle.read(TEXT_SCAN_LIMIT)
        except OSError as exc:
            findings.append(Finding("unreadable", "error", rel, None, str(exc)))
            continue
        if b"\x00" in head[:8192]:
            continue  # binary payload: name/size checks above are enough
        for check, lineno, detail in scan_text(head.decode("utf-8", "replace")):
            if check not in enabled:
                continue
            severity = "error"
            if check == "secret-pattern" and detail.startswith("assignment") and not strict:
                severity = "warning"
            findings.append(Finding(check, severity, rel, lineno, detail))
    for item in findings:
        if item.severity not in ("error", "warning"):
            continue
        if item.path.startswith(VENDORED_PREFIXES):
            item.severity = "vendored"
            continue
        if item.check in ("forbidden-type", "large-file"):
            reason = tracked_by_design_reason(item.path)
            if reason:
                item.severity = "tracked-by-design"
                item.detail = f"{item.detail} ({reason})"
    return findings, scanned


def main(argv: list[str] | None = None) -> int:
    default_root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
    parser = argparse.ArgumentParser(
        prog="repo-hygiene.py",
        description="Check a working tree for hardcoded paths, reserved file names, "
                    "forbidden binary types, oversized files and plaintext secrets.",
        epilog="Requires: Python 3.9+ standard library. Read-only: it never writes.")
    parser.add_argument("root", nargs="?", default=default_root,
                        help=f"tree to scan (default: {default_root})")
    parser.add_argument("--exclude", action="append", default=[],
                        help="fnmatch pattern of paths to skip (repeatable)")
    parser.add_argument("--max-size-mb", type=float, default=8.0)
    parser.add_argument("--strict", action="store_true", help="treat warnings as errors")
    parser.add_argument("--json", action="store_true", help="emit a JSON report")
    parser.add_argument("--no-fail", action="store_true",
                        help="always exit 0 (reporting only)")
    parser.add_argument("--gate-vendored", action="store_true",
                        help="also fail on findings inside the frozen vendored tree")
    parser.add_argument("--check", help="comma separated subset of: " + ", ".join(CHECKS))
    parser.add_argument("--no-gitignore", action="store_true",
                        help="also scan paths Git ignores (build state, local.properties)")
    args = parser.parse_args(argv)

    if not os.path.isdir(args.root):
        print(f"error: not a directory: {args.root}", file=sys.stderr)
        return 2
    enabled = set(CHECKS)
    if args.check:
        requested = {item.strip() for item in args.check.split(",") if item.strip()}
        unknown = requested - set(CHECKS)
        if unknown:
            print(f"error: unknown check(s): {', '.join(sorted(unknown))}\n"
                  f"       available: {', '.join(CHECKS)}", file=sys.stderr)
            return 2
        enabled = requested

    findings, scanned = run(args.root, args.exclude, args.max_size_mb, args.strict,
                            enabled, respect_gitignore=not args.no_gitignore)
    errors = [item for item in findings if item.severity == "error"]
    warnings = [item for item in findings if item.severity == "warning"]
    vendored = [item for item in findings if item.severity == "vendored"]
    by_design = [item for item in findings if item.severity == "tracked-by-design"]
    failing = (bool(errors) or (args.strict and bool(warnings))
               or (args.gate_vendored and bool(vendored)))

    if args.json:
        print(json.dumps({
            "root": args.root,
            "files_scanned": scanned,
            "errors": len(errors),
            "warnings": len(warnings),
            "vendored": len(vendored),
            "tracked_by_design": len(by_design),
            "findings": [item.as_dict() for item in findings],
        }, indent=2))
    elif not findings:
        print(f"repo-hygiene: clean ({scanned} files scanned, 0 findings)")
    else:
        for item in findings:
            print(item)
        print(f"repo-hygiene: {len(errors)} error(s), {len(warnings)} warning(s), "
              f"{len(vendored)} vendored, {len(by_design)} tracked-by-design, "
              f"{scanned} files scanned")

    return 0 if (args.no_fail or not failing) else 1


if __name__ == "__main__":
    sys.exit(main())
