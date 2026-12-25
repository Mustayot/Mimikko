"""Local controls only. No account or device traffic."""
import contextlib
import hashlib
import importlib.util
import io
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from zipfile import ZipFile

spec = importlib.util.spec_from_file_location("smoke", Path(__file__).resolve().parents[2] /
                                             "tools/verification/browserstack_candidate.py")
smoke = importlib.util.module_from_spec(spec)
spec.loader.exec_module(smoke)


SCHEMA_FIXTURE = b"s" * smoke.SCHEMA_SIZE


CITY_FIXTURE = b"synthetic city test"
NOTICE_FIXTURE = b"synthetic notice test"


def package(*extra, schema=SCHEMA_FIXTURE, city=CITY_FIXTURE, notice=NOTICE_FIXTURE):
    out = io.BytesIO()
    with ZipFile(out, "w") as archive:
        for item in sorted(smoke.NOTICES | {"classes.dex", "AndroidManifest.xml", "resources.arsc", *extra}):
            archive.writestr(item, b"unit-test only")
        if city is not None:
            archive.writestr("assets/weather-cities.tsv", city)
        if notice is not None:
            archive.writestr("assets/CityPicker-NOTICE", notice)
        if schema is not None:
            archive.writestr(smoke.SCHEMA, schema)
    return out.getvalue()


class Fake:
    app = "bs://" + "a" * 40

    def __init__(self, blocked=None, app_delete=True, session_delete=True):
        self.blocked, self.calls, self.clicked, self.home = blocked, [], False, False
        self.app_delete, self.session_delete = app_delete, session_delete

    def call(self, host, method, path, body=None, mime=None):
        self.calls.append((method, path))
        if path.endswith("devices.json"):
            return [{"device": smoke.MODEL, "os": "android", "os_version": "13", "realMobile": self.blocked != "device"}]
        if path.endswith("/upload"):
            assert b'filename="candidate.apk"' in body and b"Content-Type: application/vnd.android.package-archive" in body
            return {"app_url": self.app}
        if path.endswith("/session") and method == "POST":
            if self.blocked == "start":
                raise ValueError("provider-http-403")
            assert body["capabilities"]["alwaysMatch"]["appium:app"] == self.app
            return {"value": {"sessionId": "test-123"}}
        if path.endswith(".json"):
            return {"automation_session": {"app_details": {"app_url": self.app if not self.blocked == "receipt" else ""},
                                          "device": smoke.MODEL, "os": "android", "os_version": 13}}
        if method == "DELETE":
            if "/app/delete/" in path:
                if isinstance(self.app_delete, Exception):
                    raise self.app_delete
                return {} if self.app_delete is None else {"success": self.app_delete}
            if not self.session_delete:
                raise OSError("https://private.example/session-token")
            return {"value": None}
        if path.endswith("current_package"):
            return {"value": "other" if self.blocked == "foreign" or self.home else smoke.PKG}
        if path.endswith("/elements"):
            name = body["value"].split("/")[-1]
            shown = name in (["workspace"] if self.clicked else ["first_run_offline_exit", "first_run_welcome_title"])
            items = [{smoke.EID: name.replace("_", "-")}] if shown else []
            return {"value": items * (2 if self.blocked == "duplicate" else 1)}
        if path.endswith("displayed"):
            return {"value": self.blocked != "invisible"}
        if path.endswith("/click"):
            assert path.endswith("/first-run-offline-exit/click")
            self.clicked = self.blocked != "overlay"
            return {"value": None}
        if path.endswith("/execute/sync"):
            assert body["args"] == [{"keycode": 3}]
            self.home = True
            return {"value": None}
        raise AssertionError("Unexpected call")


class Controls(unittest.TestCase):
    def setUp(self):
        # Keep the digest gate enabled with synthetic bytes; only a built APK verifies production packaging.
        digest = patch.object(smoke, "SCHEMA_SHA256", hashlib.sha256(SCHEMA_FIXTURE).hexdigest())
        city_members = patch.object(smoke, "CITY_MEMBERS", {
            "assets/weather-cities.tsv": (len(CITY_FIXTURE), hashlib.sha256(CITY_FIXTURE).hexdigest()),
            "assets/CityPicker-NOTICE": (len(NOTICE_FIXTURE), hashlib.sha256(NOTICE_FIXTURE).hexdigest()),
        })
        city_members.start()
        self.addCleanup(city_members.stop)
        digest.start()
        self.addCleanup(digest.stop)

    def test_package(self):
        sample = package("res/drawable-xhdpi/icon.png")
        self.assertEqual(smoke.audit(sample, hashlib.sha256(sample).hexdigest()), (
            1, hashlib.sha256(b"res/drawable-xhdpi/icon.png\0" + hashlib.sha256(b"unit-test only").digest()).hexdigest()))
        for name in ["assets/role/model.moc", "res/raw/track.ogg", "assets/data.zip", "lib/x/lib.so", "META-INF/private.ogg"]:
            data = package(name)
            with self.subTest(name=name), self.assertRaises(ValueError):
                smoke.audit(data, hashlib.sha256(data).hexdigest())
        with self.assertRaisesRegex(ValueError, "digest"):
            smoke.audit(sample, "0" * 64)

    def test_indexed_multidex_package_roots(self):
        # Standalone Home at 366b615 reported 12 DEX entries in the signed ordinary build.
        # These ZIP fixtures test root names only, not compiler bytes, signing or CI parity.
        for total in (1, 2, 9, 10, 11, 12, 19, 20, 100):
            secondaries = ["classes%d.dex" % n for n in range(2, total + 1)]
            sample = package(*reversed(secondaries))
            with self.subTest(total=total):
                self.assertEqual(smoke.audit(sample, hashlib.sha256(sample).hexdigest())[0], 0)
        full = ["classes%d.dex" % n for n in range(2, 13)]
        for extra in (["classes0.dex"], ["classes1.dex"], ["classes02.dex"],
                      ["classes010.dex"], ["classes+2.dex"], ["Classes2.dex"],
                      ["classes2.DEX"], ["classes3.dex"], ["classes99999999999999999999.dex"],
                      [*full, "other.dex"], [*full, "unknown-root.bin"],
                      [*full, "lib/not-a-root.dex"]):
            sample = package(*extra)
            with self.subTest(extra=extra[-1]), self.assertRaisesRegex(smoke.Blocked, "^package-root-profile$"):
                smoke.audit(sample, hashlib.sha256(sample).hexdigest())

    def test_schema_exact_name_and_bytes(self):
        for archive, label in [
            (package(city=None), "assets"),
            (package(notice=None), "assets"),
            (package(city=CITY_FIXTURE + b"x"), "city-member-digest"),
            (package(notice=b"x" * len(NOTICE_FIXTURE)), "city-member-digest"),
            (package("assets/china_cities.db"), "assets"),
            (package(smoke.SCHEMA.replace("raw/", "raw-v4/"), schema=None), "launcher-schema-missing"),
            (package(schema=b"x" * smoke.SCHEMA_SIZE), "launcher-schema-digest"),
            (package(schema=SCHEMA_FIXTURE + b"x"), "launcher-schema-digest"),
            (package("res/raw-v4/downgrade_schema.json"), "raw-or-font-profile"),
            (package("res/raw/unknown.json"), "raw-or-font-profile"),
            (package("res/font/personal.ttf"), "raw-or-font-profile"),
            (package("res/drawable/nested/personal.png"), "resource-path-profile"),
            (package("personal.bin"), "package-root-profile"),
            (package("META-INF/personal.bin"), "metadata-profile"),
            (package("res/../personal.png"), "package-path-profile"),
        ]:
            with self.subTest(label=label), self.assertRaisesRegex(smoke.Blocked, "^" + label + "$"):
                smoke.audit(archive, hashlib.sha256(archive).hexdigest())

    def test_protocol_and_cleanup(self):
        # Inject a zero wait into the UI wait loops; a transport double is not runtime evidence.
        original = smoke.journey
        for mode in [None, "device", "start", "receipt", "duplicate", "invisible", "foreign", "overlay"]:
            fake = Fake(mode)
            with self.subTest(mode=mode), contextlib.redirect_stdout(io.StringIO()), patch.object(
                    smoke, "journey", side_effect=lambda command: original(command, lambda _: None)):
                if mode:
                    with self.assertRaises(ValueError):
                        smoke.run(fake, package())
                else:
                    smoke.run(fake, package())
                    self.assertTrue(fake.home)
                self.assertEqual(any("app/delete/" in path for _, path in fake.calls), mode != "device")
                self.assertEqual(("DELETE", "/wd/hub/session/test-123") in fake.calls, mode not in ("device", "start"))

    def test_cleanup_receipt_and_primary_error(self):
        original = smoke.journey
        for outcome in [False, None, 1, "true", OSError("https://private.example/upload-token")]:
            for primary in [None, "overlay"]:
                with self.subTest(outcome=outcome, primary=primary), contextlib.redirect_stdout(io.StringIO()) as out, \
                        contextlib.redirect_stderr(io.StringIO()) as err, patch.object(
                            smoke, "journey", side_effect=lambda command: original(command, lambda _: None)):
                    fake = Fake(primary, app_delete=outcome, session_delete=False)
                    with self.assertRaisesRegex(smoke.Blocked, "offline-workspace" if primary else "provider-cleanup"):
                        smoke.run(fake, package())
                    self.assertEqual([path for method, path in fake.calls if method == "DELETE"],
                                     ["/wd/hub/session/test-123", "/app-automate/app/delete/" + fake.app[5:]])
                    self.assertIn("session-close-unconfirmed", err.getvalue())
                    self.assertIn("app-removal-unconfirmed", err.getvalue())
                    self.assertNotIn("private.example", err.getvalue())
                    self.assertNotIn("confirmed disposable APK removed", out.getvalue())
        with contextlib.redirect_stdout(io.StringIO()) as out, contextlib.redirect_stderr(io.StringIO()) as err, \
                patch.object(smoke, "journey", side_effect=lambda command: original(command, lambda _: None)):
            with self.assertRaisesRegex(smoke.Blocked, "provider-cleanup"):
                smoke.run(Fake(session_delete=False), package())
            self.assertIn("confirmed disposable APK removed", out.getvalue())
            self.assertIn("session-close-unconfirmed", err.getvalue())
            self.assertNotIn("app-removal-unconfirmed", err.getvalue())

    def test_audit_only_has_no_transport(self):
        with tempfile.TemporaryDirectory() as directory, contextlib.redirect_stdout(io.StringIO()) as out, \
                patch.dict(smoke.os.environ, {"GITHUB_EVENT_NAME": "workflow_dispatch",
                                             "GITHUB_REPOSITORY": "Mustayot/Mimikko",
                                             "GITHUB_REF": "refs/heads/main", "RUNNER_TEMP": directory}, clear=True), \
                patch.object(smoke, "Service", side_effect=AssertionError("No provider calls")):
            sample = package()
            (Path(directory) / "browserstack-candidate.apk").write_bytes(sample)
            (Path(directory) / "candidate.sha256").write_text(hashlib.sha256(sample).hexdigest())
            smoke.main("--audit-only")
            self.assertIn("no BrowserStack request", out.getvalue())
            with self.assertRaisesRegex(smoke.Blocked, "invalid-mode"):
                smoke.main("--not-a-mode")

    def test_not_dispatched(self):
        with patch.dict(smoke.os.environ, {}, clear=True), self.assertRaisesRegex(ValueError, "trusted-manual-main"):
            smoke.main()


if __name__ == "__main__":
    unittest.main()
