"""Exercise the standalone Home inventory with the source manifest, without claiming an APK build."""
import copy
import io
import os
from types import SimpleNamespace
from pathlib import Path
import runpy
import unittest
from unittest.mock import patch
import xml.etree.ElementTree as ET
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[2]
with patch.dict(os.environ, {"ANDROID_HOME": "unused"}):
    audit = runpy.run_path(str(ROOT / "tools/verification/home.py"))
A = audit["ANDROID"]
PACKAGE = audit["PACKAGE"]


class HomeManifestTest(unittest.TestCase):
    def test_all_dex_members_are_inspected(self):
        with ZipFile(io.BytesIO(), "w") as apk:
            apk.writestr("classes.dex", b"first")
            apk.writestr("ignored.txt", b"other")
            apk.writestr("classes2.dex", b"second")
            seen = []

            def dump(args, capture_output, check):
                self.assertTrue(capture_output and check)
                seen.append(args[1].read_bytes())
                return SimpleNamespace(stdout=b"Class descriptor : 'L" + seen[-1] + b";'")

            with patch("subprocess.run", side_effect=dump):
                self.assertEqual(audit["dex_classes"](apk, "dexdump"), [b"Lfirst;", b"Lsecond;"])
                self.assertEqual(seen, [b"first", b"second"])
                apk.writestr("classes3.dex", b"getInstalledApplications\0")
                with self.assertRaisesRegex(SystemExit, "Blanket package inventory"):
                    audit["dex_classes"](apk, "dexdump")
            with patch("subprocess.run") as run:
                run.return_value.stdout = b""
                with self.assertRaisesRegex(SystemExit, "No class descriptors"):
                    audit["dex_classes"](apk, "dexdump")

    def setUp(self):
        # Stand in only for the application ID substitutions; CI inspects the actual merged XML.
        text = (ROOT / "app/src/main/AndroidManifest.xml").read_text(encoding="utf-8")
        self.root = ET.fromstring(text.replace("${applicationId}", PACKAGE))
        self.root.set("package", PACKAGE)
        self.app = self.root.find("application")

    def check_manifest(self):
        audit["manifest_audit"](io.BytesIO(ET.tostring(self.root)))

    def reject_extra(self, parent, child):
        parent.append(child)
        try:
            with self.assertRaises(SystemExit):
                self.check_manifest()
        finally:
            parent.remove(child)

    def test_classic_keeps_the_portrait_request_at_startup(self):
        home = self.app.find("activity[@" + A + "name='" + audit["HOME"] + "']")
        self.assertNotIn(A + "screenOrientation", home.attrib)
        overlay = ET.parse(ROOT / "app/src/localClassic/AndroidManifest.xml")
        self.assertEqual([node.attrib for node in overlay.findall("application/activity")],
                         [{A + "name": audit["HOME"], A + "screenOrientation": "portrait"}])
        config = (ROOT / "app/local-classic.gradle").read_text(encoding="utf-8")
        self.assertIn("debug.manifest.srcFile('src/localClassic/AndroidManifest.xml')", config)
        launcher = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        self.assertIn("+        if (getResources().getBoolean(R.bool.shell_original_scene)) return;", launcher)

    def test_only_home_and_waiting_screen_run_before_unlock(self):
        self.check_manifest()
        for node in [self.app, *self.app]:
            with self.subTest(name=node.get(A + "name", node.tag)):
                attr = A + "directBootAware"
                flipped = "false" if node.get(attr) == "true" else "true"
                with patch.dict(node.attrib, {attr: flipped}), self.assertRaises(SystemExit):
                    self.check_manifest()
        with patch.dict(self.app.attrib, {A + "defaultToDeviceProtectedStorage": "true"}):
            with self.assertRaises(SystemExit):
                self.check_manifest()

    def test_exact_private_pin_routes(self):
        self.check_manifest()
        for name in ("ClassicShortcutPinActivity", "ClassicWidgetPinActivity"):
            route = self.app.find("activity[@" + A + "name='com.android.launcher3.dragndrop." + name + "']")
            self.assertIsNotNone(route)
            self.reject_extra(route.find("intent-filter"), ET.Element("category", {A + "name": "other"}))
            self.app.remove(route)
            with self.assertRaises(SystemExit):
                self.check_manifest()
            self.app.append(route)
            with patch.dict(route.attrib, {A + "taskAffinity": PACKAGE}):
                with self.assertRaises(SystemExit):
                    self.check_manifest()
        self.check_manifest()

    def test_exact_permissions(self):
        self.check_manifest()
        for name in ("ACCESS_NETWORK_STATE", "REQUEST_DELETE_PACKAGES", "SET_WALLPAPER", "VIBRATE"):
            permission = self.root.find("uses-permission[@" + A + "name='android.permission." + name + "']")
            self.assertIsNotNone(permission)
            with self.subTest(permission=name):
                self.reject_extra(self.root, copy.deepcopy(permission))
                self.root.remove(permission)
                with self.assertRaisesRegex(SystemExit, "Unexpected permissions"):
                    self.check_manifest()
                self.root.insert(0, permission)
                with patch.dict(permission.attrib, {A + "maxSdkVersion": "27"}):
                    with self.assertRaisesRegex(SystemExit, "Unexpected permissions"):
                        self.check_manifest()
        for tag in ("uses-permission", "uses-permission-sdk-23"):
            self.reject_extra(self.root, ET.Element(tag, {A + "name": "android.permission.INTERNET"}))
            self.reject_extra(self.root, ET.Element(tag, {A + "name": "android.permission.DELETE_PACKAGES"}))

        self.check_manifest()

    def test_platform_uninstall_query_is_narrow(self):
        intents = self.root.find("queries")
        target = next(query for query in intents.findall("intent")
                      if query.find("action").get(A + "name") == "android.intent.action.DELETE")
        self.assertEqual(target.find("data").attrib, {A + "scheme": "package"})
        for scheme in ("content", "https"):
            with self.subTest(scheme=scheme), patch.dict(target.find("data").attrib, {A + "scheme": scheme}):
                with self.assertRaisesRegex(SystemExit, "exact package uninstall query"):
                    self.check_manifest()
        self.reject_extra(intents, copy.deepcopy(target))
        intents.remove(target)
        with self.assertRaisesRegex(SystemExit, "exact package uninstall query"):
            self.check_manifest()
        intents.append(target)
        self.check_manifest()

    def test_private_receivers_and_unchanged_exports(self):
        self.check_manifest()
        planner = self.app.find("receiver[@" + A + "name='" + PACKAGE + ".planner.ReminderReceiver']")
        names = ("WeatherClock", "TallWeatherClock", "BottleInWeather", "BottleOutWeather")
        widgets = [self.app.find("receiver[@" + A + "name='" + PACKAGE + ".assistant." + name + "']")
                   for name in names]
        for node in [planner, *widgets]:
            self.assertIsNotNone(node)
            self.reject_extra(self.app, copy.deepcopy(node))
            self.app.remove(node)
            with self.assertRaises(SystemExit):
                self.check_manifest()
            self.app.append(node)
            action = node.find("intent-filter/action")
            self.reject_extra(node.find("intent-filter"), copy.deepcopy(action))
            with patch.dict(action.attrib, {A + "name": "android.intent.action.SCREEN_ON"}):
                with self.assertRaises(SystemExit):
                    self.check_manifest()
        for node in [planner, *widgets] + self.app.findall("activity"):
            if node.get(A + "exported") == "false":
                with patch.dict(node.attrib, {A + "exported": "true"}):
                    with self.assertRaises(SystemExit):
                        self.check_manifest()
        for tag in ("service", "activity-alias"):
            self.reject_extra(self.app, ET.Element(tag))
        resources = ("@xml/weather_clock_tall", "@xml/weather_clock",
                     "@xml/weather_bottle_out", "@xml/weather_bottle_in")
        for widget, other_resource in zip(widgets, resources):
            self.reject_extra(widget, ET.Element("intent-filter"))
            metadata = widget.find("meta-data")
            self.reject_extra(widget, copy.deepcopy(metadata))
            for key, value in (("resource", other_resource), ("name", "other"), ("value", "1")):
                with patch.dict(metadata.attrib, {A + key: value}):
                    with self.assertRaises(SystemExit):
                        self.check_manifest()
            widget.remove(metadata)
            with self.assertRaises(SystemExit):
                self.check_manifest()
            widget.append(metadata)
        self.check_manifest()
