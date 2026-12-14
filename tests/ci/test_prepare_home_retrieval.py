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
