"""Exercise the standalone Home inventory with the source manifest, without claiming an APK build."""
import copy
import io
import os
from pathlib import Path
import runpy
import unittest
from unittest.mock import patch
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
with patch.dict(os.environ, {"ANDROID_HOME": "unused"}):
    audit = runpy.run_path(str(ROOT / "tools/verification/home.py"))
A = audit["ANDROID"]
PACKAGE = audit["PACKAGE"]


class HomeManifestTest(unittest.TestCase):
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

    def test_exact_permissions(self):
        self.check_manifest()
        for name in ("ACCESS_NETWORK_STATE", "SET_WALLPAPER", "VIBRATE"):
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
