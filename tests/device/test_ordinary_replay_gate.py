"""Synthetic artifact and provenance checks; no ADB or real APKs."""
from contextlib import redirect_stderr
from io import StringIO
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from zipfile import ZipFile

from ordinary_replay_gate import (
    BoundaryError, FIXTURE, PRODUCT, apk_ok, digest, parser, source_ok,
)


class ReplayGateTest(unittest.TestCase):
    def setUp(self):
        self.temp = TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.commit = "a" * 40
        self.tree = "b" * 40

    def archive(self, *entries):
        path = self.root / "test.apk"
        with ZipFile(path, "w") as apk:
            apk.writestr("AndroidManifest.xml", b"fixture")
            for entry in entries:
                apk.writestr(entry, b"fixture")
        return path

    def test_bound_package_identity_is_checked_after_hash(self):
        path = self.archive("classes.dex")
        seen = []
        def package(args):
            seen.append(args[1:3])
            return PRODUCT

        apk_ok(path, digest(path), PRODUCT, run=package)
        self.assertEqual(seen, [["dump", "packagename"]])
        with self.assertRaisesRegex(BoundaryError, "app identities"):
            apk_ok(path, digest(path), FIXTURE, run=package)
        with self.assertRaisesRegex(BoundaryError, "recorded build"):
            apk_ok(path, "c" * 64, PRODUCT, run=lambda args: self.fail("inspected unpinned APK"))

    def test_private_variant_markers_fail_even_with_correct_hash(self):
        for marker in ("lib/x86/test.so", "assets/local-m266/idle.webp",
                       "res/drawable-xxhdpi-v4/mine_header_art.png",
                       "res/drawable/tint_card_u2.png", "res/raw/launcher_dock_icons.bin",
                       "res/drawable-xxhdpi/shell_star_cloud.png"):
            with self.subTest(marker=marker):
                path = self.archive(marker)
                with self.assertRaisesRegex(BoundaryError, "private comparison"):
                    apk_ok(path, digest(path), PRODUCT, run=lambda args: self.fail("audited rejected APK"))

    def test_apk_without_manifest_rejected(self):
        path = self.root / "test.apk"
        with ZipFile(path, "w") as apk:
            apk.writestr("classes.dex", b"fixture")
        with self.assertRaisesRegex(BoundaryError, "member table"):
            apk_ok(path, digest(path), PRODUCT, run=lambda args: self.fail("audited another archive"))

    def test_p7_presence_does_not_relax_source_equality(self):
        for p7 in ("", "WallpaperBehaviorSettings.java"):
            replies = [self.commit, self.tree, "", p7]
            self.assertEqual(source_ok(self.root, self.commit, self.tree,
                                       run=lambda args: replies.pop(0)), bool(p7))
        for replies in (["c" * 40], [self.commit, "a" * 40],
                        [self.commit, self.tree, " M tracked-file"]):
            with self.assertRaises(BoundaryError):
                source_ok(self.root, self.commit, self.tree, run=lambda args: replies.pop(0))

    def test_parser_requires_full_source_and_artifact_pins(self):
        argv = ["--checkout", str(self.root), "--commit", self.commit, "--tree", self.tree,
                "--apk", "product.apk", "--apk-sha256", "c" * 64,
                "--fixture-apk", "fixture.apk", "--fixture-sha256", "d" * 64]
        self.assertEqual(parser().parse_args(argv).commit, self.commit)
        for flag in ("--commit", "--tree", "--apk-sha256", "--fixture-sha256"):
            bad = list(argv)
            bad[bad.index(flag) + 1] = "1234567"
            with redirect_stderr(StringIO()), self.assertRaises(SystemExit) as caught:
                parser().parse_args(bad)
            self.assertEqual(caught.exception.code, 2)
