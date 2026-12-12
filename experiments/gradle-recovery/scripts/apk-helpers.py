#!/usr/bin/env python3
"""APK container helpers for the route-B hybrid experiment.

Three narrow operations, so the PowerShell driver stays readable and the zip handling is
done in one place. Standard library only.

Usage:
    python apk-helpers.py dex-names <apk>
    python apk-helpers.py extract-dex <apk> <out-dir>
    python apk-helpers.py replace-dex <src-apk> <dst-apk> <new-classes.dex>

Exit codes: 0 success, 2 bad input.
"""

import os
import sys
import zipfile


def fail(message):
    sys.stderr.write("error: %s\n" % message)
    sys.exit(2)


def dex_names(apk):
    if not os.path.isfile(apk):
        fail("not a file: %s" % apk)
    with zipfile.ZipFile(apk) as z:
        return [n for n in z.namelist() if n.endswith(".dex")]


def extract_dex(apk, out_dir):
    names = dex_names(apk)
    os.makedirs(out_dir, exist_ok=True)
    with zipfile.ZipFile(apk) as z:
        for name in names:
            z.extract(name, out_dir)
    return names


def replace_dex(src, dst, new_dex):
    if not os.path.isfile(src):
        fail("not a file: %s" % src)
    if not os.path.isfile(new_dex):
        fail("not a file: %s" % new_dex)
    if os.path.exists(dst):
        os.remove(dst)
    with zipfile.ZipFile(src) as zin, zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zout:
        for item in zin.infolist():
            if item.filename == "classes.dex":
                continue
            zout.writestr(item, zin.read(item.filename))
        zout.write(new_dex, "classes.dex")
        return len(zout.namelist())


def main(argv):
    if len(argv) < 2:
        fail("expected a subcommand: dex-names, extract-dex, replace-dex")
    cmd = argv[0]
    if cmd == "dex-names":
        for name in dex_names(argv[1]):
            print(name)
        return 0
    if cmd == "extract-dex":
        for name in extract_dex(argv[1], argv[2]):
            print(name)
        return 0
    if cmd == "replace-dex":
        print("entries=%d" % replace_dex(argv[1], argv[2], argv[3]))
        return 0
    fail("unknown subcommand: %s" % cmd)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
