#!/usr/bin/env python3
"""Check an ordinary replay's source and artifact pins; no install, input or reset."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
from zipfile import BadZipFile, ZipFile


PRODUCT = "org.mimikko.launcher"
FIXTURE = "org.mimikko.fixture"
P7 = "app/src/main/java/com/android/launcher3/WallpaperBehaviorSettings.java"
PRIVATE_MEMBER = re.compile(
    r"(^lib/|^assets/local-m266/|^res/[^/]+/(?:mine_header_art|tint_card_u[2-5]|"
    r"launcher_dock_icons|shell_star_[^/.]+)\.)"
)


class BoundaryError(ValueError):
    pass


def hex_pin(value, length):
    if not re.fullmatch(r"[a-f0-9]{" + str(length) + "}", value):
        raise argparse.ArgumentTypeError(f"expected a full {length}-digit lowercase hex pin")
    return value


def digest(path):
    sha = hashlib.sha256()
    with path.open("rb") as source:
        for block in iter(lambda: source.read(65536), b""):
            sha.update(block)
    return sha.hexdigest()


def command(args):
    result = subprocess.run(args, capture_output=True, stdin=subprocess.DEVNULL,
                            timeout=15, check=False)
    if result.returncode or result.stderr:
        raise BoundaryError("local provenance or APK inspection could not complete")
    return result.stdout.decode("utf-8", errors="strict").rstrip("\n")


def source_ok(root, commit, tree, run=command):
    git = ["git", "-C", str(root)]
    if run([*git, "rev-parse", "--verify", "HEAD"]) != commit:
        raise BoundaryError("checkout is not the pinned build revision")
    if run([*git, "rev-parse", "--verify", "HEAD^{tree}"]) != tree:
        raise BoundaryError("checkout does not have the pinned build tree")
    if run([*git, "status", "--porcelain=v1", "--untracked-files=normal"]):
        raise BoundaryError("build checkout must be clean apart from ignored build output")
    return bool(run([*git, "ls-tree", "--name-only", "HEAD", "--", P7]))


def apk_ok(path, expected_sha, expected_package, aapt2="aapt2", run=command):
    if not path.is_file() or digest(path) != expected_sha:
        raise BoundaryError(f"{expected_package} artifact does not match the recorded build SHA-256")
    with ZipFile(path) as apk:
        members = apk.namelist()
        if len(members) != len(set(members)) or "AndroidManifest.xml" not in members:
            raise BoundaryError("ambiguous APK member table")
        if expected_package == PRODUCT and any(PRIVATE_MEMBER.search(n) for n in members):
            raise BoundaryError("private comparison or native payload present in ordinary artifact")
    if run([aapt2, "dump", "packagename", str(path.resolve())]) != expected_package:
        raise BoundaryError("fixture and product must have their expected distinct app identities")


def parser():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--checkout", required=True, type=Path)
    p.add_argument("--commit", required=True, type=lambda x: hex_pin(x, 40))
    p.add_argument("--tree", required=True, type=lambda x: hex_pin(x, 40))
    p.add_argument("--apk", required=True, type=Path)
    p.add_argument("--apk-sha256", required=True, type=lambda x: hex_pin(x, 64))
    p.add_argument("--fixture-apk", required=True, type=Path)
    p.add_argument("--fixture-sha256", required=True, type=lambda x: hex_pin(x, 64))
    p.add_argument("--aapt2", default="aapt2")
    return p


def main(argv=None):
    args = parser().parse_args(argv)
    try:
        p7 = source_ok(args.checkout.resolve(), args.commit, args.tree)
        if args.apk.resolve() == args.fixture_apk.resolve():
            raise BoundaryError("product and fixture must be separate APKs")
        apk_ok(args.apk, args.apk_sha256, PRODUCT, args.aapt2)
        apk_ok(args.fixture_apk, args.fixture_sha256, FIXTURE, args.aapt2)
    except (BoundaryError, OSError, ValueError, BadZipFile, subprocess.TimeoutExpired) as exc:
        reason = str(exc) if isinstance(exc, BoundaryError) else "artifact or tool unreadable"
        print("BLOCKED " + reason, file=sys.stderr)
        return 2
    print(json.dumps({
        "build_commit": args.commit, "build_tree": args.tree,
        "apk_sha256": args.apk_sha256, "fixture_sha256": args.fixture_sha256,
        "source_has_p7": p7, "installed": "NOT_RUN", "paired_l1": "NOT_RUN",
    }, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
