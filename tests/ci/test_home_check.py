"""Offline controls for the read-only emulator checkpoint; never invoke adb."""
import contextlib
import hashlib
import importlib.util
import io
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

SCRIPT = Path(__file__).resolve().parents[2] / "tools/device/adb-probe.py"
SPEC = importlib.util.spec_from_file_location("probe", SCRIPT)
probe = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(probe)

FALLBACK = "test.home/.Main"
TARGET = "test.pin/.Main"
APK = "/data/app/~~abc-==/org.mimikko.launcher-q_=/base.apk"
DIGEST = hashlib.sha256(b"fixture").hexdigest()


class HomeCheck(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.apk = Path(folder.name) / "fixture.apk"
        self.apk.write_bytes(b"fixture")
        self.devices = "List of devices attached\nemulator-5554\tdevice\n"
        self.home = probe.LAUNCHER
        self.screen = self.home
        self.responses = {
            "getprop ro.kernel.qemu": "1",
            "am get-current-user": "0",
            "pm list packages -u test.home": "package:test.home",
            "pm list packages -u " + probe.CANDIDATE: "",
            "pm path --user 0 " + probe.CANDIDATE: "package:" + APK,
            "sha256sum " + APK: DIGEST + "  " + APK,
            "pidof system_server": "124",
            "pidof " + probe.CANDIDATE: "321",
            "pidof " + probe.CANDIDATE + " 2>&1; echo result=$?": "result=1",
            "getprop ro.build.version.sdk": "35",
            "getprop ro.product.cpu.abilist": "x86_64",
            "getconf PAGE_SIZE": "16384",
            "wm size": "Physical size: 1080x2400\nOverride size: 800x1280",
            "wm density": "Physical density: 480\nOverride density: 320",
            "settings get system font_scale": "1.3",
        }

    def reply(self, command, **kwargs):
        if command == ["adb", "devices"]:
            output = self.devices
        else:
            self.assertEqual(command[:4], ["adb", "-s", "emulator-5554", "shell"])
            query = " ".join(command[4:])
            if query == ("cmd package resolve-activity --brief --user 0 "
                         "-a android.intent.action.MAIN -c android.intent.category.HOME"):
                output = "priority=0\n" + self.home
            elif query == "dumpsys activity activities | grep -E 'topResumedActivity|mResumedActivity'":
                output = "topResumedActivity=ActivityRecord{abc u0 " + self.screen + " t2}"
            else:
                output = self.responses[query]
        code, text = output if isinstance(output, tuple) else (0, output)
        return subprocess.CompletedProcess(command, code, text.encode(), b"private detail")

    def check(self, stage, status=0, extra=()):
        args = ["home-check", stage, "--apk", str(self.apk), "--fallback", FALLBACK, *extra]
        if stage in ("away", "stopped"):
            args.extend(["--target", TARGET])
        out, err = io.StringIO(), io.StringIO()
        with patch.object(probe, "resolve_adb", return_value="adb"), \
                patch.object(subprocess, "run", side_effect=self.reply), \
                contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
            self.assertEqual(probe.main(args), status)
        for private in ("emulator-5554", "test.home", "test.pin", "private detail", APK):
            self.assertNotIn(private, out.getvalue() + err.getvalue())
        if status:
            self.assertEqual(out.getvalue(), "")
            self.assertTrue(err.getvalue().startswith("error: "))
        else:
            self.assertEqual(json.loads(out.getvalue()), dict(
                checkpoint=stage, apk_sha256=DIGEST, installed_match=stage != "before",
                size_px="800x1280", density_dpi=320, font_scale="1.3",
                api=35, abis=["x86_64"], page_bytes=16384))

    def test_complete_trace(self):
        self.screen = self.home = FALLBACK
        self.check("before")
        self.screen = probe.SETUP
        self.check("declined")
        self.screen = self.home = probe.LAUNCHER
        self.check("home")
        self.screen = TARGET
        self.check("away")
        self.check("stopped")
        self.screen = probe.LAUNCHER
        self.check("home")
        self.screen = self.home = FALLBACK
        self.check("restored")

    def test_refuses_multiple_physical_or_non_emulator_targets(self):
        original = self.devices
        for self.devices in (original + "usb\tdevice", original.replace("emulator-5554", "usb")):
            self.check("home", 1)
        self.devices = original
        self.responses.update({"getprop ro.kernel.qemu": "", "getprop ro.boot.qemu": "0"})
        self.check("home", 1)

    def test_wrong_route_and_other_profile(self):
        self.home = FALLBACK
        self.check("home", 1)
        self.home = probe.LAUNCHER
        self.screen = probe.SETUP
        self.check("home", 1)
        self.screen = TARGET
        self.responses["am get-current-user"] = "10"
        self.check("away", 1)

    def test_no_false_cold_restart(self):
        self.screen = TARGET
        for value in ("321\nresult=0", "private detail\nresult=1", "result=127", (1, "")):
            self.responses["pidof " + probe.CANDIDATE + " 2>&1; echo result=$?"] = value
            self.check("stopped", 1)
        self.responses["pidof " + probe.CANDIDATE + " 2>&1; echo result=$?"] = "result=1"
        self.responses["pidof system_server"] = (1, "")
        self.check("stopped", 1)

    def test_reject_stale_or_split_install_and_untrusted_paths(self):
        self.responses["pm list packages -u " + probe.CANDIDATE] = "package:" + probe.CANDIDATE
        self.check("before", 1)
        self.responses["sha256sum " + APK] = "different  " + APK
        self.check("home", 1)
        for suffix in ("\npackage:split.apk", ";other/base.apk"):
            self.responses["pm path --user 0 " + probe.CANDIDATE] = "package:" + APK + suffix
            self.check("home", 1)

    def test_bad_input_and_transport_failure(self):
        self.check("home", 2, ("--target", TARGET))
        self.check("home", 2, ("--fallback", probe.LAUNCHER))
        self.check("home", 2, ("--timeout", "0"))
        self.responses["wm density"] = "private detail"
        self.check("home", 1)
        self.responses["am get-current-user"] = (1, "private detail")
        self.check("home", 1)
