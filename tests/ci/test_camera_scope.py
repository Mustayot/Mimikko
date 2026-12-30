"""Exact private providers and both compiled cache-scope audit policies."""
import os
from pathlib import Path
import runpy
import unittest
import tempfile
import subprocess
from unittest.mock import patch
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
with patch.dict(os.environ, {"ANDROID_HOME": "unused"}):
    audit = runpy.run_path(str(ROOT / "tools/verification/home.py"))
ANDROID = audit["ANDROID"]
PACKAGE = audit["PACKAGE"]


class CameraScopeTest(unittest.TestCase):
    def test_exact_three_private_providers(self):
        manifest = (ROOT / "app/src/main/AndroidManifest.xml").read_text(encoding="utf-8")
        app = ET.fromstring(manifest.replace("${applicationId}", PACKAGE)).find("application")
        check = audit["provider_audit"]
        check(app)
        providers = {p.get(ANDROID + "authorities"): p for p in app.findall("provider")}
        camera = providers[PACKAGE + ".capture"]
        settings = providers[PACKAGE + ".settings"]
        share = providers[PACKAGE + ".backup_share"]
        for node, attr, value in [
                (camera, "authorities", PACKAGE + ".settings"),
                (camera, "name", "OtherProvider"),
                (camera, "exported", "true"),
                (camera, "grantUriPermissions", "false"),
                (camera[0], "resource", "@xml/other"),
                (share, "authorities", PACKAGE + ".capture"),
                (share, "name", "OtherProvider"),
                (share, "exported", "true"),
                (share, "grantUriPermissions", "false"),
                (share[0], "resource", "@xml/photo_capture_paths"),
                (settings, "exported", "true"),
                (settings, "grantUriPermissions", "true")]:
            with self.subTest(attr=attr, value=value), patch.dict(node.attrib, {ANDROID + attr: value}):
                with self.assertRaises(SystemExit):
                    check(app)
        for parent, tag in [(settings, "grant-uri-permission"), (camera, "meta-data"),
                            (share, "grant-uri-permission"), (share[0], "meta-data"), (app, "provider")]:
            added = ET.SubElement(parent, tag)
            with self.assertRaises(SystemExit):
                check(app)
            parent.remove(added)

    def test_single_cache_subdirectory(self):
        paths = ET.parse(ROOT / "app/src/main/res/xml/photo_capture_paths.xml").getroot()
        self.assertEqual([n.tag for n in paths.iter()], ["paths", "cache-path"])
        self.assertEqual(paths[0].attrib, {"name": "shot", "path": "camera-capture/"})
        check = audit["capture_paths_audit"]
        dump = ('E: paths (line=2)\n  E: cache-path (line=3)\n'
                '    A: name="shot" (Raw: "shot")\n    A: path="camera-capture/" (Raw: "camera-capture/")\n')
        check(dump)
        for changed in [dump.replace("camera-capture/", "."), dump.replace("cache-path", "root-path"),
                        dump.replace("shot", "other"), dump + "  E: external-path (line=4)\n",
                        dump + '    A: path="."\n']:
            with self.assertRaises(SystemExit):
                check(changed)

    def test_backup_share_single_cache_subdirectory(self):
        paths = ET.parse(ROOT / "app/src/main/res/xml/backup_share_paths.xml").getroot()
        self.assertEqual([n.tag for n in paths.iter()], ["paths", "cache-path"])
        self.assertEqual(paths[0].attrib, {"name": "backup", "path": "backup-share/"})
        check = audit["backup_share_paths_audit"]
        dump = ('E: paths (line=2)\n  E: cache-path (line=3)\n'
                '    A: name="backup" (Raw: "backup")\n'
                '    A: path="backup-share/" (Raw: "backup-share/")\n')
        check(dump)
        for changed in [dump.replace("backup-share/", "camera-capture/"),
                        dump.replace("cache-path", "files-path"),
                        dump.replace("backup", "capture", 1),
                        dump + "  E: cache-path (line=5)\n"]:
            with self.assertRaises(SystemExit):
                check(changed)

    def test_all_photo_owners_protect_actual_active_capture_during_reap(self):
        sources = ROOT / "app/src/main/java/com/android/launcher3"
        fixture = (ROOT / "tests/analysis/CameraReapProbe.java.in").read_text()
        for marker, name, declaration in (("PROVIDER", "CameraProvider", "public final class "),
                                          ("FILES", "CaptureFile", "final class ")):
            source = (sources / (name + ".java")).read_text()
            fixture = fixture.replace("$" + marker, "static " + source[source.index(declaration + name):])
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "CameraReapProbe.java"
            path.write_text(fixture)
            subprocess.run(["java", str(path), tmp], check=True, timeout=30)
