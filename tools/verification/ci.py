"""Run a CI gate from the repository root. Python 3.9+; no Python dependencies.

Never relay raw tool output to Actions. To investigate locally, run the
underlying command from docs/development/build-and-test.md.
"""

from __future__ import annotations

import argparse
from collections import Counter
import hashlib
import json
import os
from pathlib import Path
import posixpath
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from urllib.parse import unquote
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[2]
CACHE = ROOT / "tools/build/.cache"
BASELINE = "baseline/archived.apk"
FRAMEWORK = "dependencies/framework/1.apk"
# Independent of mutable README text. Reconcile with the three input inventories
# and the preservation decision before accepting any change to this lock.
APK_HASHES = {
    BASELINE: "a71335e7ada33b2117100389b3b8c8f33cc3e6b605e4b92252382e9c46756207",
    FRAMEWORK: "6dffc77137c7d3f8946a1e2931ed3ecdd2ab0b7d9fce263feacece50e313a779",
    "upstream/official-2.7.6.apk": "3f556a60d6298db063e6fab71b661fd58ae9f96e6a94be515ed6771a0ab64f1e",
    "upstream/official-launcher-1.0.1-962.apk": "497a78f300a518dcf4d76dbb108489012219a70784a8bb100245fc2e666f7b34",
}
DECODED_TREE = "559b753601ce91890c468c1cbb66bc0611b6634a"


def require(ok: bool, message: str) -> None:
    if not ok:
        raise SystemExit(message)


def capture(*args: str, expected: int = 0) -> str:
    process = subprocess.run(args, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    output = process.stdout.decode("utf-8", "replace")
    if process.returncode != expected:
        if process.returncode == 2 and "-Json" in args:
            summarize_mismatch(json.loads(output))
        # Only fixed statuses and numeric counters are safe to relay on failure.
        stderr = process.stderr.decode("utf-8", "replace")
        location = re.search(r"\.ps1:(\d+) char:(\d+)", stderr)
        if location:
            print(f"PowerShell line {location[1]}, column {location[2]}")
        for cause in ("CommandNotFoundException", "UnauthorizedAccessException", "IOException",
                      "ParameterBindingException", "PathTooLongException", "OutOfMemoryError"):
            if cause in stderr or cause in output:
                print(cause)
        for line in output.splitlines():
            if re.fullmatch(r"apktool\.status=(?:MISSING|PRESENT-BAD-HASH|DOWNLOAD-FAILED|DOWNLOAD-BAD-HASH)"
                            r"|intermediate_dir=(?:REMOVED-AFTER-BUILD|NONE-CREATED)|apktool_exit_code=-?\d+|passed=\d+ skipped=\d+ failed=\d+", line):
                print(line)
        raise SystemExit(f"{Path(args[0]).name} exited {process.returncode}, expected {expected}. "
                         "Run the current step locally for details.")
    return output


def line_endings(data: bytes) -> bytes:
    return data.replace(b"\r\n", b"\n")


def raw_inputs(source: Path):
    for directory in [source / "assets", *source.glob("res/raw*")]:
        for path in sorted(directory.rglob("*"), key=lambda p: p.as_posix()):
            if not path.is_file() or path.stat().st_size > 8 * 1024 * 1024:
                continue
            data = path.read_bytes()
            if b"\0" in data or b"\n" not in data:
                continue
            yield path.relative_to(source).as_posix(), data


def record_layout() -> None:
    """Describe only newline metadata, never filenames or payload bytes."""
    with ZipFile(BASELINE) as archive:
        for index, (name, data) in enumerate(raw_inputs(Path("archived/decoded"))):
            if name not in archive.namelist():
                continue
            packed = archive.read(name)
            if data == packed or line_endings(data) != line_endings(packed):
                continue
            flags = [row.endswith(b"\r") for row in packed.split(b"\n")[:-1]]
            print(f"Line mapping #{index}: lines={len(flags)}, CRLF={sum(flags)}")
            if not all(flags) and any(flags):
                minority = int(sum(flags) <= len(flags) // 2)
                positions = [i for i, flag in enumerate(flags) if flag == minority]
                print(f"Mixed ending: {minority} on {positions[:50]}")


def prepare_decode(work: Path, source: Path = Path("archived/decoded"),
                   vendor: Path = Path("upstream/official-2.7.6.apk")) -> Path:
    """Recover raw text line endings from the independent, pinned vendor sample.

    Never take application bytes from the acceptance baseline. Only restore CRLF
    positions in unchanged UTF-8 text. Compiled resources and DEX are not inputs.
    """
    target = work / "decoded"
    shutil.copytree(source, target)
    counts = Counter()
    with ZipFile(vendor) as sample:
        # Resource repackaging can change a raw resource's path. Match by
        # normalized bytes rather than guessing based on the obfuscated name.
        layouts = {}
        for entry in sample.infolist():
            if not entry.filename.startswith(("assets/", "res/")) or entry.file_size > 8 * 1024 * 1024:
                continue
            data = sample.read(entry)
            if b"\0" in data or b"\n" not in data:
                continue
            key = hashlib.sha256(line_endings(data)).digest()
            if layouts.setdefault(key, data) != data:
                layouts[key] = None
        for name, data in raw_inputs(source):
            path = target / name
            original = layouts.get(hashlib.sha256(line_endings(data)).digest())
            if original is None:
                continue
            if data == original or line_endings(data) != line_endings(original):
                continue
            data.decode("utf-8")
            # Keep every source byte except CR immediately before LF. The
            # independent sample supplies only a per-line CR flag.
            lines = line_endings(data).split(b"\n")
            flags = [row.endswith(b"\r") for row in original.split(b"\n")[:-1]]
            restored = b"".join(row + (b"\r\n" if cr else b"\n")
                                for row, cr in zip(lines, flags)) + lines[-1]
            require(restored == original, "Ambiguous text line ending layout.")
            path.write_bytes(restored)
            counts["assets" if name.startswith("assets/") else "raw resources"] += 1
    print(f"Vendor text line endings restored in staging: {counts['assets']} assets, "
          f"{counts['raw resources']} raw resources.", flush=True)
    return target


def summarize_mismatch(report: dict) -> None:
    """Distinguish assembly, resource and packaging drift without logging names."""
    for key in ("reference_entries", "candidate_entries", "only_in_reference",
                "only_in_candidate", "content_mismatch", "signature_differences"):
        print(f"{key}={int(report[key])}")
    counts = Counter()
    for detail in report["details"]:
        kind, _, name = detail.partition(" ")
        if kind.startswith("signature_"):
            continue
        if name.endswith(".dex"):
            group = "dex"
        elif name == "resources.arsc":
            group = "resource-table"
        elif name == "AndroidManifest.xml":
            group = "manifest"
        else:
            group = next((p for p in ("res", "assets", "lib", "META-INF", "kotlin")
                          if name.startswith(p + "/")), "other")
        counts[group] += 1
    for group, count in sorted(counts.items()):
        print(f"Payload differences ({group}): {count}")


def check_inputs() -> None:
    print("Checking preserved inputs", flush=True)
    for path, digest in APK_HASHES.items():
        require(Path(path).is_file() and hashlib.sha256(Path(path).read_bytes()).hexdigest() == digest,
                f"Missing or changed {path}; verify the checkout against its inventory.")
    tree = capture("git", "rev-parse", "HEAD:archived/decoded").strip()
    require(tree == DECODED_TREE, "Decoded tree differs from the preserved revision.")
    capture("git", "diff", "--quiet", "HEAD", "--", "archived/decoded")
    require(not Path("archived/decoded/build").exists(), "Unexpected legacy intermediates.")


def check_document(path: str, data: bytes, tracked: set[str]) -> None:
    require(b"\r" not in data and data.endswith(b"\n") and not data.startswith(b"\xef\xbb\xbf"),
            f"{path}: require UTF-8 without BOM, LF and a final newline.")
    body = re.sub(r"^~~~.*?^~~~|^```.*?^```", lambda m: "\n" * m[0].count("\n"),
                  data.decode(), flags=re.M | re.S)
    require(len(re.findall(r"^# ", body, re.M)) == 1, f"{path}: expected one H1.")
    require(re.findall(r"^## (.+)$", body, re.M)[-1:] == ["Sources"],
            f"{path}: end with a Sources section.")
    for number, line in enumerate(body.splitlines(), 1):
        for target in re.findall(r"\]\(([^)\s]+)\)", line):
            name = unquote(target.partition("#")[0])
            if not name or re.match(r"^[a-zA-Z][\w+.-]*:", name):
                continue
            resolved = posixpath.normpath(posixpath.join(posixpath.dirname(path), name))
            require(resolved in tracked or any(p.startswith(resolved + "/") for p in tracked),
                    f"{path}: broken local link at line {number}; check spelling and case.")


def repository() -> None:
    check_inputs()
    record_layout()
    tracked = set(capture("git", "ls-files", "-z").rstrip("\0").split("\0"))
    require({p for p in tracked if p.lower().endswith(".apk")} == set(APK_HASHES),
            "APK inventory changed; review the tracking policy.")
    documents = {"README.md", "AGENTS.md", "CONTRIBUTING.md", "CHANGELOG.md"}
    documents.update(p for p in tracked if p.startswith("docs/development/") and p.endswith(".md"))
    for path in sorted(documents):
        check_document(path, Path(path).read_bytes(), tracked)
    print(f"Checked {len(documents)} engineering documents; running repo-hygiene.py", flush=True)
    report = json.loads(capture(sys.executable, "-X", "utf8", "tools/verification/repo-hygiene.py",
                                "--json", "--no-fail"))
    require(int(report["files_scanned"]) >= len(tracked), "Incomplete hygiene scan.")
    print(f"Hygiene: {int(report['files_scanned'])} files, {int(report['errors'])} errors, "
          f"{int(report['warnings'])} warnings.")
    require(report["errors"] == 0, "Run repo-hygiene.py locally; keep findings private.")


def powershell(script: str, *args: str, expected: int = 0) -> str:
    print(f"Running {script}", flush=True)
    return capture("powershell.exe", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File",
                   script, *args, expected=expected)


def smoke() -> None:
    # Do not silently use a sibling archive or the operator's historical signed pair.
    os.environ["MIMIKKO_LOCAL_ARCHIVE"] = str(CACHE / "no-local-archive")
    output = powershell("tests/build/run-all.ps1")
    for suite in ("Test-ArchivedDecoded.ps1", "Test-VerifyBuild.ps1"):
        require(f"test={suite} exit=0 result=PASS" in output, f"Missing suite: {suite}")
    require("check=negative_control_reports_differences result=PASS" in output,
            "Expected rejection of the official control was not demonstrated.")
    for summary in output.splitlines():
        if re.fullmatch(r"passed=\d+ skipped=\d+ failed=\d+", summary):
            print(summary)
    skips = re.findall(r"^check=(\S+) result=SKIP", output, re.M)
    require(skips == ["baseline_single_signature_difference"], "Unexpected smoke test skips.")
    print("Historical signed pair NOT_RUN; self-comparison and official negative control exercised.")
    print("Running isolated payload and corrupt tool controls", flush=True)
    capture(sys.executable, "-B", "tests/ci/windows_controls.py")


def stage() -> None:
    """Keep a local diagnostic copy; CI only uses disposable staging."""
    check_inputs()
    directory = CACHE / "diagnostic"
    require(not directory.exists(), "Move your existing diagnostic directory before staging again.")
    prepare_decode(directory)


def rebuild() -> None:
    check_inputs()
    java = Path(os.environ.get("JAVA_HOME", "")) / "bin/java.exe"
    require(java.is_file() and capture(str(java), "--version").split()[1].split(".")[0] == "17",
            "Set JAVA_HOME to a JDK 17 installation.")
    provision = "tools/build/provision-toolchain.ps1"
    powershell(provision, "-BuildOnly")
    status = powershell(provision, "-BuildOnly", "-Check")
    require("apktool.status=PRESENT-OK" in status, "Missing verified apktool.")
    # Make Java text I/O independent of the Windows system code page.
    os.environ["JAVA_TOOL_OPTIONS"] = "-Dfile.encoding=UTF-8"
    # Never compare a previous build or allow a stale framework to enter the run.
    with TemporaryDirectory(dir=CACHE) as tmp:
        candidate = str(Path(tmp) / "candidate.apk")
        decoded = prepare_decode(Path(tmp))
        powershell("tools/build/rebuild.ps1", "-DecodedDir", str(decoded),
                   "-FrameworkDir", tmp, "-OutFile", candidate,
                   "-ApktoolJar", str(CACHE / "toolchain/apktool-2.9.3.jar"))
        report = json.loads(powershell("tools/build/verify-build.ps1", "-Json",
                                       "-ReferenceApk", BASELINE, "-CandidateApk", candidate))
        require(report["result"] == "PASS" and report["reference_entries"] == 2393
                and report["unexpected_differences"] == 0 and report["candidate_signer_count"] == 0,
                "Unexpected baseline, signer or payload result; repeat the comparison locally.")
        print(f"Reference: 2393; candidate: {int(report['candidate_entries'])}; "
              f"signature differences: {int(report['signature_differences'])}; payload differences: 0.")
    check_inputs()


if __name__ == "__main__":
    gates = {"repository": repository, "smoke": smoke, "stage": stage, "rebuild": rebuild}
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("gate", choices=gates)
    os.chdir(ROOT)
    try:
        gates[parser.parse_args().gate]()
    except (OSError, ValueError, KeyError, IndexError) as error:
        sys.exit(f"{type(error).__name__}: check local prerequisites, inputs and tool reports.")
