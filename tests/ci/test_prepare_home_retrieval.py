from email.message import Message
import errno
import hashlib
from http.client import IncompleteRead
import importlib.util
import io
from pathlib import Path
import socket
import ssl
import tarfile
import tempfile
import traceback
import unittest
from unittest.mock import patch
from urllib.error import HTTPError, URLError


ROOT = Path(__file__).resolve().parents[2]
SPEC = importlib.util.spec_from_file_location("prepare_home", ROOT / "tools/build/prepare_home.py")
prepare = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(prepare)
URI = "https://example.invalid/synthetic-token"
PAYLOAD = b"known fixture bytes"
CHECKSUM = hashlib.sha256(PAYLOAD).hexdigest()


class PrepareHomeRetrievalTests(unittest.TestCase):
    def setUp(self):
        scratch = tempfile.TemporaryDirectory()
        self.addCleanup(scratch.cleanup)
        self.target = Path(scratch.name) / "input.bin"

    def verify(self):
        return prepare.pinned(self.target, URI, CHECKSUM, prepare.InputStage.WRAPPER)

    def test_transient_errors_make_at_most_one_identical_retry(self):
        failures = [
            URLError(TimeoutError("synthetic")),
            URLError(socket.gaierror(socket.EAI_AGAIN, "synthetic")),
            ConnectionResetError(errno.ECONNRESET, "synthetic"),
        ] + [HTTPError(URI, status, "synthetic", None, None)
             for status in (408, 429, 500, 502, 503, 504)]
        for failure in failures:
            with self.subTest(failure=type(failure).__name__):
                with patch.object(prepare, "urlopen", side_effect=[failure, io.BytesIO(PAYLOAD)]) as open_url, \
                        patch.object(prepare, "sleep") as pause:
                    self.assertEqual(self.verify(), self.target)
                self.assertEqual(open_url.call_count, 2)
                self.assertEqual(open_url.call_args_list[0], open_url.call_args_list[1])
                pause.assert_called_once_with(1)
                self.assertEqual(self.target.read_bytes(), PAYLOAD)
                self.target.unlink()

    def test_incomplete_read_does_not_cache_partial_payload(self):
        broken = io.BytesIO()
        with patch.object(broken, "read", side_effect=IncompleteRead(b"partial")), \
                patch.object(prepare, "urlopen", side_effect=[broken, io.BytesIO(PAYLOAD)]) as open_url, \
                patch.object(prepare, "sleep"):
            self.verify()
        self.assertEqual(open_url.call_count, 2)
        self.assertEqual(self.target.read_bytes(), PAYLOAD)

    def test_permanent_failures_do_not_retry_or_publish_raw_exception_messages(self):
        failures = [
            (URLError(socket.gaierror(socket.EAI_NONAME, "synthetic-private-token")), "dns"),
            (URLError(ssl.SSLCertVerificationError(1, "synthetic-private-token")), "tls"),
        ] + [(HTTPError(URI, status, "synthetic-private-token", None, None), "http-other")
             for status in (400, 401, 403, 404, 501)]
        for failure, reason in failures:
            with self.subTest(failure=type(failure).__name__):
                with patch.object(prepare, "urlopen", side_effect=failure) as open_url, \
                        patch.object(prepare, "sleep") as pause:
                    with self.assertRaises(prepare.PinnedInputFetchError) as result:
                        self.verify()
                open_url.assert_called_once_with(URI, timeout=120)
                pause.assert_not_called()
                self.assertEqual(str(result.exception), f"Gradle wrapper JAR; reason={reason}")
                self.assertTrue(result.exception.__suppress_context__)
                self.assertFalse(self.target.exists())

    def test_second_transient_failure_is_terminal_and_has_fixed_stage(self):
        with patch.object(prepare, "urlopen", side_effect=URLError(TimeoutError("synthetic"))) as open_url, \
                patch.object(prepare, "sleep") as pause:
            with self.assertRaisesRegex(prepare.PinnedInputFetchError, "^Launcher3 source archive; reason=timeout$"):
                prepare.fetch(URI, prepare.InputStage.SOURCE)
        self.assertEqual(open_url.call_count, 2)
        pause.assert_called_once()
        self.assertFalse(self.target.exists())

    def test_terminal_reason_is_allowlisted_without_changing_attempts(self):
        private = "synthetic-private-cause"
        cases = (
            (URLError(TimeoutError(private)), "timeout", 2),
            (URLError(socket.gaierror(socket.EAI_AGAIN, private)), "dns", 2),
            (socket.gaierror(socket.EAI_NONAME, private), "dns", 1),
            (HTTPError(URI, 503, private, None, None), "http-retryable", 2),
            (HTTPError(URI, 403, private, None, None), "http-other", 1),
            (URLError(ssl.SSLCertVerificationError(1, private)), "tls", 1),
            (IncompleteRead(private.encode()), "incomplete-response", 2),
            (ConnectionResetError(errno.ECONNRESET, private), "connection", 2),
            (ConnectionRefusedError(errno.ECONNREFUSED, private), "connection", 1),
            (URLError("TimeoutError HTTP Error 504 " + private), "unclassified", 1),
        )
        for failure, reason, attempts in cases:
            with self.subTest(reason=reason, attempts=attempts):
                with patch.object(prepare, "urlopen", side_effect=[failure] * attempts) as open_url, \
                        patch.object(prepare, "sleep") as pause:
                    with self.assertRaises(prepare.PinnedInputFetchError) as result:
                        prepare.fetch(URI, prepare.InputStage.SOURCE)
                self.assertEqual(str(result.exception), f"Launcher3 source archive; reason={reason}")
                self.assertTrue(result.exception.__suppress_context__)
                printable = "".join(traceback.format_exception(
                    type(result.exception), result.exception, result.exception.__traceback__))
                self.assertNotIn(private, printable)
                self.assertNotIn(URI, printable)
                self.assertEqual(open_url.call_count, attempts)
                self.assertTrue(all(call.args == (URI,) and call.kwargs == {"timeout": 120}
                                    for call in open_url.call_args_list))
                self.assertEqual(pause.call_count, attempts - 1)
                self.assertFalse(self.target.exists())

    def test_reason_describes_the_terminal_attempt_not_a_previous_failure(self):
        failures = [URLError(TimeoutError("previous private message")),
                    HTTPError(URI, 403, "terminal private message", None, None)]
        with patch.object(prepare, "urlopen", side_effect=failures) as open_url, \
                patch.object(prepare, "sleep") as pause:
            with self.assertRaisesRegex(prepare.PinnedInputFetchError,
                                         r"^nano compiler; reason=http-other$"):
                prepare.fetch(URI, prepare.InputStage.COMPILER)
        self.assertEqual(open_url.call_count, 2)
        pause.assert_called_once_with(1)

    def test_fresh_checksum_mismatch_never_retries_or_writes_cache(self):
        with patch.object(prepare, "urlopen", return_value=io.BytesIO(b"mismatch")) as open_url, \
                patch.object(prepare, "sleep") as pause:
            with self.assertRaisesRegex(ValueError, "^Unexpected download:"):
                self.verify()
        open_url.assert_called_once()
        pause.assert_not_called()
        self.assertFalse(self.target.exists())

    def test_full_prepare_rejects_canonical_tree_mismatch_without_retry(self):
        root = self.target.parent
        source = io.BytesIO()
        with tarfile.open(fileobj=source, mode="w:gz") as tar:
            item = tarfile.TarInfo("NOTICE")
            item.size = len(PAYLOAD)
            tar.addfile(item, io.BytesIO(PAYLOAD))
        source.seek(0)
        wrapper = root / "gradle/wrapper"
        wrapper.mkdir(parents=True)
        app = root / "app"
        dest = app / ".launcher3"
        dest.mkdir(parents=True)
        marker = dest / "existing"
        marker.write_text("preserve", encoding="utf-8")
        with patch.multiple(prepare, ROOT=root, APP=app, CACHE=root / "cache",
                            WRAPPER=CHECKSUM, COMPILERS={"Linux": ("linux", CHECKSUM)}), \
                patch.object(prepare.platform, "machine", return_value="x86_64"), \
                patch.object(prepare.platform, "system", return_value="Linux"), \
                patch.object(prepare, "urlopen", side_effect=[
                    io.BytesIO(PAYLOAD), io.BytesIO(PAYLOAD), source]) as open_url, \
                patch.object(prepare, "sleep") as pause, \
                patch.object(prepare.subprocess, "run") as command:
            with self.assertRaisesRegex(ValueError, "^Launcher3 input mismatch"):
                prepare.prepare()
        self.assertEqual(open_url.call_count, 3)
        pause.assert_not_called()
        command.assert_not_called()
        self.assertEqual(marker.read_text(encoding="utf-8"), "preserve")
        self.assertFalse((root / "cache/launcher3.tar.gz").exists())

    def test_existing_cache_is_always_validated_without_network(self):
        for payload in (PAYLOAD, b"tampered cache"):
            self.target.write_bytes(payload)
            with patch.object(prepare, "urlopen") as open_url, patch.object(prepare, "sleep") as pause:
                if payload == PAYLOAD:
                    self.assertEqual(self.verify(), self.target)
                else:
                    with self.assertRaisesRegex(ValueError, "^Unexpected input:"):
                        self.verify()
                open_url.assert_not_called()
                pause.assert_not_called()

    def test_valid_archive_is_published_only_after_canonical_validation(self):
        root = self.target.parent
        cache = root / "cache"
        cache.mkdir()
        stage = root / "stage"
        payload = io.BytesIO()
        with tarfile.open(fileobj=payload, mode="w:gz") as tar:
            item = tarfile.TarInfo("NOTICE")
            item.size = len(PAYLOAD)
            tar.addfile(item, io.BytesIO(PAYLOAD))
        archive = payload.getvalue()
        digest = hashlib.sha256(b"NOTICE\0" + hashlib.sha256(PAYLOAD).digest()).hexdigest()
        with patch.multiple(prepare, CACHE=cache, TREE=digest), \
                patch.object(prepare, "urlopen", return_value=io.BytesIO(archive)) as open_url:
            prepare.materialize_source(stage)
            open_url.assert_called_once()
            self.assertEqual((cache / "launcher3.tar.gz").read_bytes(), archive)
            self.assertEqual((stage / "NOTICE").read_bytes(), PAYLOAD)
            open_url.reset_mock()
            prepare.materialize_source(root / "second-stage")
            open_url.assert_not_called()
            self.assertEqual((root / "second-stage/NOTICE").read_bytes(), PAYLOAD)

    def test_launcher_source_retry_uses_official_git_and_revalidates_cached_bytes(self):
        root = self.target.parent
        cache = root / "cache"
        cache.mkdir()
        data = io.BytesIO()
        with tarfile.open(fileobj=data, mode="w:gz") as tar:
            entry = tarfile.TarInfo("NOTICE")
            entry.size = len(PAYLOAD)
            tar.addfile(entry, io.BytesIO(PAYLOAD))
        archive = data.getvalue()
        digest = hashlib.sha256(b"NOTICE\0" + hashlib.sha256(PAYLOAD).digest()).hexdigest()
        first = HTTPError(URI, 503, "synthetic-private-detail", {}, io.BytesIO())
        with patch.multiple(prepare, CACHE=cache, TREE=digest), \
                patch.object(prepare, "urlopen", side_effect=first) as open_url, \
                patch.object(prepare, "archive_source_via_git", return_value=archive) as git, \
                patch.object(prepare, "uniform", return_value=3), \
                patch.object(prepare, "sleep") as pause:
            prepare.materialize_source(root / "stage")
            self.assertEqual((cache / "launcher3.tar.gz").read_bytes(), archive)
            self.assertEqual((root / "stage/NOTICE").read_bytes(), PAYLOAD)
            prepare.materialize_source(root / "second-stage")
            self.assertEqual((root / "second-stage/NOTICE").read_bytes(), PAYLOAD)
            open_url.assert_called_once_with(prepare.SOURCE + prepare.REV + ".tar.gz", timeout=120)
            pause.assert_called_once_with(3)
            git.assert_called_once_with()
        self.assertTrue(first.closed)

    def test_launcher_git_retry_is_not_a_digest_or_retry_advice_bypass(self):
        cache = self.target.parent / "cache"
        cache.mkdir()
        path = cache / "launcher3.tar.gz"
        wrong = io.BytesIO()
        with tarfile.open(fileobj=wrong, mode="w:gz") as tar:
            entry = tarfile.TarInfo("NOTICE")
            entry.size = len(PAYLOAD)
            tar.addfile(entry, io.BytesIO(PAYLOAD))
        archive = wrong.getvalue()
        stage = self.target.parent / "stage"
        cases = (
            (HTTPError(URI, 403, "private", {}, None), 0, prepare.PinnedInputFetchError),
            (HTTPError(URI, 429, "private", {"Retry-After": "31"}, None),
             0, prepare.PinnedInputFetchError),
            (io.BytesIO(archive), 0, ValueError),
            (HTTPError(URI, 503, "private", {}, None), 1, ValueError),
        )
        for first, git_count, error in cases:
            with self.subTest(first=type(first), git_count=git_count):
                response = [first]
                with patch.object(prepare, "CACHE", cache), \
                        patch.object(prepare, "urlopen", side_effect=response) as open_url, \
                        patch.object(prepare, "archive_source_via_git", return_value=archive) as git, \
                        patch.object(prepare, "sleep") as pause:
                    with self.assertRaises(error):
                        prepare.materialize_source(stage)
                    open_url.assert_called_once()
                    self.assertEqual(git.call_count, git_count)
                    self.assertEqual(pause.call_count, git_count)
                    self.assertFalse(path.exists())
                    self.assertFalse(stage.exists())

    def test_invalid_cached_launcher_tree_does_not_trigger_network(self):
        cache = self.target.parent
        path = cache / "launcher3.tar.gz"
        with tarfile.open(path, "w:gz") as tar:
            entry = tarfile.TarInfo("NOTICE")
            entry.size = len(PAYLOAD)
            tar.addfile(entry, io.BytesIO(PAYLOAD))
        original = path.read_bytes()
        stage = cache / "stage"
        with patch.object(prepare, "CACHE", cache), \
                patch.object(prepare, "urlopen") as open_url, \
                patch.object(prepare, "archive_source_via_git") as git:
            with self.assertRaisesRegex(ValueError, "^Launcher3 input mismatch"):
                prepare.materialize_source(stage)
            open_url.assert_not_called()
            git.assert_not_called()
        self.assertEqual(path.read_bytes(), original)
        self.assertFalse(stage.exists())

    def test_rejected_git_revision_does_not_chain_the_primary_http_failure(self):
        primary = HTTPError(URI, 503, "synthetic-private-http-reason", {}, io.BytesIO())
        completed = prepare.subprocess.CompletedProcess
        with patch.object(prepare, "CACHE", self.target.parent), \
                patch.object(prepare, "urlopen", side_effect=primary), \
                patch.object(prepare, "sleep"), \
                patch.object(prepare.subprocess, "run", side_effect=[
                    completed([], 0, stdout=b""),
                    completed([], 0, stdout=b""),
                    completed([], 0, stdout=b"0" * 40 + b"\n"),
                ]):
            try:
                prepare.materialize_source(self.target.parent / "stage")
            except ValueError as error:
                self.assertIn("Launcher3 input mismatch", str(error))
                report = traceback.format_exc()
                self.assertNotIn("synthetic-private-http-reason", report)
                self.assertNotIn(URI, report)
                self.assertIsNone(error.__context__)
            else:
                self.fail("Git revision mismatch must fail")
        self.assertTrue(primary.closed)
        self.assertFalse((self.target.parent / "launcher3.tar.gz").exists())

    def test_public_git_uses_empty_profile_and_only_required_host_settings(self):
        completed = prepare.subprocess.CompletedProcess
        seen = []
        inherited = {
            "PATH": "/synthetic/tools", "SYSTEMROOT": "/synthetic/windows",
            "HTTPS_PROXY": "http://proxy.invalid:8080", "NO_PROXY": "example.invalid",
            "all_proxy": "http://synthetic-proxy-user:synthetic-proxy-password@proxy.invalid",
            "GIT_SSL_CAINFO": "/synthetic/trust.pem", "SSL_CERT_DIR": "/synthetic/certificates",
            "HOME": "/operator/home", "USERPROFILE": "/operator/profile",
            "XDG_CONFIG_HOME": "/operator/config", "APPDATA": "/operator/appdata",
            "CURL_HOME": "/operator/curl", "NETRC": "/operator/netrc",
            "SSLKEYLOGFILE": "/operator/keylog", "SSH_AUTH_SOCK": "/operator/ssh",
            "GIT_CONFIG_GLOBAL": "/operator/gitconfig", "GIT_ASKPASS": "/operator/askpass",
            "GIT_SSL_NO_VERIFY": "true", "GH_TOKEN": "synthetic-private-token",
        }

        def run(argv, **options):
            env = options["env"]
            home = Path(env["HOME"])
            seen.append(home)
            self.assertTrue(home.is_dir())
            self.assertEqual(list(home.iterdir()), [])
            self.assertNotEqual(home, Path(options["cwd"]))
            for key in ("USERPROFILE", "XDG_CONFIG_HOME", "APPDATA", "LOCALAPPDATA", "CURL_HOME"):
                self.assertEqual(env[key], str(home))
            for key in ("NETRC", "SSLKEYLOGFILE", "SSH_AUTH_SOCK", "GIT_ASKPASS",
                        "GIT_SSL_NO_VERIFY", "GH_TOKEN", "all_proxy"):
                self.assertNotIn(key, env)
            for key in ("PATH", "SYSTEMROOT", "HTTPS_PROXY", "NO_PROXY", "GIT_SSL_CAINFO", "SSL_CERT_DIR"):
                self.assertEqual(env[key], inherited[key])
            self.assertEqual(env["GIT_CONFIG_GLOBAL"], prepare.os.devnull)
            self.assertEqual(env["GIT_CONFIG_NOSYSTEM"], "1")
            self.assertEqual(env["GIT_TERMINAL_PROMPT"], "0")
            self.assertIn("credential.helper=", argv)
            self.assertIn("http.sslVerify=true", argv)
            response = [b"", b"", prepare.REV.encode() + b"\n", b"archive"]
            return completed(argv, 0, stdout=response[len(seen) - 1])

        with patch.dict(prepare.os.environ, inherited, clear=True), \
                patch.object(prepare.subprocess, "run", side_effect=run):
            self.assertEqual(prepare.archive_source_via_git(), b"archive")
        self.assertEqual(len(seen), 4)
        self.assertTrue(all(path == seen[0] and not path.exists() for path in seen))

    def test_git_fetch_verifies_revision_before_archiving(self):
        completed = prepare.subprocess.CompletedProcess
        with patch.object(prepare.subprocess, "run", side_effect=[
            completed([], 0, stdout=b""),
            completed([], 0, stdout=b""),
            completed([], 0, stdout=b"0" * 40 + b"\n"),
        ]) as cmd:
            with self.assertRaisesRegex(ValueError, "^Launcher3 input mismatch"):
                prepare.archive_source_via_git()
            self.assertEqual(cmd.call_count, 3)
            self.assertEqual(cmd.call_args_list[1].args[0][-2:],
                             [prepare.SOURCE_REPOSITORY, prepare.REV])
            for call in cmd.call_args_list:
                self.assertLessEqual(call.kwargs["timeout"], 120)
                self.assertEqual(call.kwargs["env"]["GIT_TERMINAL_PROMPT"], "0")
                self.assertEqual(call.kwargs["env"]["GIT_CONFIG_GLOBAL"], prepare.os.devnull)

    def test_launcher_git_archive_never_relays_process_diagnostics(self):
        private = "synthetic-private-process-output"
        cases = ((prepare.subprocess.TimeoutExpired([private], 120), "timeout"),
                 (prepare.subprocess.CalledProcessError(128, [private], stderr=private),
                  "unclassified"),
                 (OSError(private), "unclassified"))
        for failure, reason in cases:
            with self.subTest(reason=reason), \
                    patch.object(prepare.subprocess, "run", side_effect=failure) as cmd:
                with self.assertRaisesRegex(prepare.PinnedInputFetchError, "reason=" + reason) as error:
                    prepare.archive_source_via_git()
                self.assertTrue(error.exception.__suppress_context__)
                self.assertNotIn(private, "".join(traceback.format_exception(
                    type(error.exception), error.exception, error.exception.__traceback__)))
                self.assertEqual(cmd.call_count, 1)
                self.assertEqual(cmd.call_args.kwargs["stderr"], prepare.subprocess.DEVNULL)

    def test_local_write_error_is_not_a_retrieval_retry(self):
        with patch.object(prepare, "urlopen", return_value=io.BytesIO(PAYLOAD)) as open_url, \
                patch.object(prepare, "sleep") as pause, \
                patch.object(Path, "write_bytes", side_effect=PermissionError("synthetic")):
            with self.assertRaises(PermissionError):
                self.verify()
        open_url.assert_called_once()
        pause.assert_not_called()

    def test_failed_atomic_publication_does_not_leave_a_cache_entry(self):
        with patch.object(prepare, "urlopen", return_value=io.BytesIO(PAYLOAD)) as open_url, \
                patch.object(prepare, "sleep") as pause, \
                patch.object(Path, "replace", side_effect=PermissionError("synthetic")):
            with self.assertRaises(PermissionError):
                self.verify()
        open_url.assert_called_once()
        pause.assert_not_called()
        self.assertEqual(list(self.target.parent.iterdir()), [])

    def test_archive_retry_waits_once_for_http_advice_or_jitter(self):
        # 1994-11-06 08:49:27 UTC, ten seconds before the example HTTP dates.
        for value, expected in ((None, 3), ("bad-private-value", 3), ("-2", 3), ("0", 3),
                                (" 00009 ", 9), ("30", 30), ("31", None), ("9" * 5000, None),
                                ("Sun, 06 Nov 1994 08:49:37 GMT", 10),
                                ("Sunday, 06-Nov-94 08:49:37 GMT", 10),
                                ("Sun Nov  6 08:49:37 1994", 10),
                                ("Sun, 06 Nov 1994 08:48:37 GMT", 3),
                                ("Sun, 06 Nov 1994 08:50:00 GMT", None),
                                ("Sun, 99 Nov 1994 08:49:37 GMT", 3)):
            with self.subTest(expected=expected):
                headers = Message()
                if value is not None:
                    headers["Retry-After"] = value
                first = HTTPError(URI, 503, "private", headers, io.BytesIO())
                attempts = [first, io.BytesIO(PAYLOAD)]
                with patch.object(prepare, "urlopen", side_effect=attempts) as fetch, \
                        patch.object(prepare, "time", return_value=784111767), \
                        patch.object(prepare, "uniform", return_value=3) as jitter, \
                        patch.object(prepare, "sleep") as pause:
                    if expected is None:
                        with self.assertRaises(prepare.PinnedInputFetchError) as failure:
                            prepare.fetch(URI, prepare.InputStage.SOURCE)
                        self.assertEqual(str(failure.exception),
                                         "Launcher3 source archive; reason=http-retryable")
                        fetch.assert_called_once_with(URI, timeout=120)
                        pause.assert_not_called()
                    else:
                        self.assertEqual(prepare.fetch(URI, prepare.InputStage.SOURCE), PAYLOAD)
                        pause.assert_called_once_with(expected)
                        self.assertEqual(fetch.call_count, 2)
                        self.assertEqual(fetch.call_args_list[0], fetch.call_args_list[1])
                self.assertTrue(first.closed)
                jitter.assert_called_once_with(2, 5)

    def test_only_eligible_archive_statuses_consult_retry_advice(self):
        for status in (408, 429, 500, 502, 503, 504, 403):
            headers = Message()
            headers["Retry-After"] = "4"
            headers["Retry-After"] = "120"
            error = HTTPError(URI, status, "private", headers, None)
            with patch.object(prepare, "urlopen", side_effect=error) as fetch, \
                    patch.object(prepare, "uniform", return_value=2) as jitter, \
                    patch.object(prepare, "sleep") as pause:
                with self.assertRaises(prepare.PinnedInputFetchError):
                    prepare.fetch(URI, prepare.InputStage.SOURCE)
                fetch.assert_called_once_with(URI, timeout=120)
                self.assertEqual(jitter.call_count, int(status != 403))
                pause.assert_not_called()


if __name__ == "__main__":
    unittest.main()
