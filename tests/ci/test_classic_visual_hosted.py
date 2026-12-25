"""Controls for manual-only synthetic Android receipt and routing."""
import os
import runpy
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
classify = runpy.run_path(str(ROOT / "tests/parity/classic-visual-result.py"))["classify"]
PASS = b"""INSTRUMENTATION_RESULT: stream=
CLASSIC_ANDROID_VISUAL_SYNTHETIC=PASS
EGL actual 400x560, renderer test
synthetic GLES/TextureView visible pixels 123/123
cleared GLES/TextureView visible pixels 0/0
Generated fixture only; no original media.

INSTRUMENTATION_CODE: -1
"""


class HostedSynthetic(unittest.TestCase):
    def test_complete(self):
        for data in (PASS, PASS.replace(b"\n", b"\r\n")):
            self.assertEqual(classify(0, data)[0], 0)

    def test_incomplete(self):
        for data in (b"", PASS + b"another line", PASS * 2,
                     PASS.replace(b"123/123", b"0/123"), PASS.replace(b"0/0", b"0/1"),
                     PASS.replace(b"SYNTHETIC=", b"="), PASS.replace(b"CODE: -1", b"CODE: 0"),
                     b"INSTRUMENTATION_FAILED: crash\n" + PASS, PASS + b"x" * 65536):
            self.assertEqual(classify(0, data)[0], 2)
        self.assertEqual(classify(124, PASS)[0], 2)

    def test_actual_unsuccessful_trial(self):
        data = b"INSTRUMENTATION_RESULT: stream=\nCLASSIC_ANDROID_VISUAL_SYNTHETIC=FAIL (ProbeFailure): Visible phase\n\nINSTRUMENTATION_CODE: 0\n"
        self.assertEqual(classify(0, data)[0], 1)
        self.assertEqual(classify(0, data.replace(b"Visible phase", b"Unknown setup"))[0], 2)
        self.assertEqual(classify(0, data.replace(b"CODE: 0", b"CODE: -1"))[0], 2)

    def test_install_never_replaces_or_runs_without_success(self):
        script = ROOT / "tests/parity/classic-visual-synthetic.sh"
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            apk = work / "probe.apk"
            apk.write_bytes(b"stand-in")
            (work / "good").write_bytes(PASS)
            for name, body in {"ip": "echo '1: lo:'", "adb": r'''
printf '%s\n' "$*" >> "$TMP_CASE/calls"
case "$*" in
    *"pm list packages"*) printf '%s' "$PKGS"; exit "$QUERY" ;;
    *"cmd package install -R --pkg org.mimikko.classicvisualprobe -S 8") cat >/dev/null; echo "$INSTALL" ;;
    *"instrument -w -r -e classic_visual_mode synthetic "*) cat "$TMP_CASE/good" ;;
    *) exit 97 ;;
esac
'''}.items():
                binary = work / name
                binary.write_text("#!/bin/sh\n" + body)
                binary.chmod(0o700)
            for packages, query, install, code, calls in (
                    ("", "0", "Success", 0, 3),
                    ("package:org.mimikko.classicvisualprobe", "0", "Success", 2, 1),
                    ("", "1", "Success", 2, 1), ("", "0", "Failure", 2, 2)):
                log = work / "calls"
                log.write_text("")
                env = dict(os.environ, PATH=tmp + ":" + os.environ["PATH"], TMP_CASE=tmp,
                           ANDROID_SERIAL="emulator-5554", PKGS=packages, QUERY=query, INSTALL=install)
                run = subprocess.run(["bash", str(script), str(apk)], cwd=ROOT, env=env,
                                     capture_output=True, timeout=5)
                self.assertEqual(run.returncode, code, run.stdout + run.stderr)
                self.assertEqual(len(log.read_text().splitlines()), calls)
                self.assertTrue(all(line.startswith("-s emulator-5554 ") for line in
                                    log.read_text().splitlines()))

    def test_standalone_manual_route(self):
        workflow = (ROOT / ".github/workflows/classic-visual-synthetic.yml").read_text()
        self.assertIn("workflow_dispatch:", workflow)
        for forbidden in ("pull_request:", "push:", "schedule:", "upload-artifact", "secrets."):
            self.assertNotIn(forbidden, workflow)
        offline = (ROOT / "tests/parity/offline.sh").read_text()
        opt = offline.index('== classic-visual-synthetic')
        self.assertLess(offline.index("guest_offline || { report_offline_failure install"), opt)
        self.assertLess(opt, offline.index('adb install "$apk"'))
        cases = (ROOT / "tests/parity/candidate_fixture_cases.sh").read_text()
        self.assertNotIn("classic-visual-synthetic", cases)
