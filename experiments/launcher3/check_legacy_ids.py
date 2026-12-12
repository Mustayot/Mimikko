"""Exercise the existing reconciliation gate, separately from the Home build."""
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

SDK = Path(os.environ["ANDROID_HOME"])
AAPT = SDK / "build-tools/35.0.0" / ("aapt2.exe" if os.name == "nt" else "aapt2")
RECONCILE = Path("experiments/gradle-recovery/scripts/resource-table-reconcile.py").resolve()
PACKAGE = "org.example.resourceprobe"


def check(directory):
    # Two shipped identities only. The resources themselves are independent synthetic inputs.
    anim = directory / "res/anim"
    anim.mkdir(parents=True)
    for name in ("a", "b"):
        (anim / (name + ".xml")).write_text("<alpha/>", encoding="utf-8")
    (directory / "AndroidManifest.xml").write_text(f'<manifest package="{PACKAGE}"/>',
                                                   encoding="utf-8")
    subprocess.run([AAPT, "compile", "--dir", "res", "-o", "res.zip"], cwd=directory, check=True)
    for output, first in [("factory", 0), ("same", 0), ("drift", 2)]:
        mapping = f"{PACKAGE}:anim/a = 0x7f01000{first}\n{PACKAGE}:anim/b = 0x7f010001\n"
        (directory / "stable.txt").write_text(mapping, encoding="utf-8")
        subprocess.run([AAPT, "link", "--manifest", "AndroidManifest.xml", "--stable-ids",
                        "stable.txt", "-o", output + ".apk", "res.zip"], cwd=directory, check=True)
    for name, expected in [("same", 0), ("drift", 1)]:
        result = subprocess.run([sys.executable, RECONCILE, "--aapt2", AAPT,
                                 "--factory", "factory.apk", "--table", name + ".apk",
                                 "--package", PACKAGE, "--json"], cwd=directory, capture_output=True)
        counts = json.loads(result.stdout)["counts"]
        if (result.returncode != expected or counts["matched"] != 2 - expected
                or counts["id_mismatch"] != expected or counts["missing"] or counts["extra"]):
            raise SystemExit("Unexpected reconciliation result")
        print(f"{name}: matched={counts['matched']} drift={expected} exit={result.returncode}")


if __name__ == "__main__":
    with TemporaryDirectory() as temp:
        check(Path(temp))
