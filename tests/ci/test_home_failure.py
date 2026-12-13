"""The Home failure summary must be useful without relaying untrusted log text."""

from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
TOOL = ROOT / "tools/verification/home_failure.py"


class HomeFailureTests(unittest.TestCase):
    def summarize(self, data, stage="gradle", status="1"):
        with tempfile.TemporaryDirectory() as root:
            log = Path(root) / "private-home-output.log"
            log.write_bytes(data.encode("utf-8"))
            result = subprocess.run([sys.executable, "-B", str(TOOL), stage, status, str(log)],
                                    capture_output=True, text=True, check=True)
        self.assertEqual(result.stderr, "")
        self.assertEqual(len(result.stdout.splitlines()), 1)
        return result.stdout.strip()

    def test_fetch_stage_marker_requires_preparation_and_known_exact_label(self):
        for label in ("Gradle wrapper JAR", "nano compiler", "Launcher3 source archive"):
            data = f"prepare_home.py\nprepare_home.PinnedInputFetchError: {label}\n"
            self.assertIn(f"pinned {label} retrieval", self.summarize(data))
        unknown = self.summarize("prepare_home.py\nPinnedInputFetchError: synthetic-private-token\n")
        self.assertIn("Launcher3 source/tool preparation", unknown)
        self.assertNotIn("synthetic-private-token", unknown)
        self.assertIn("no recognized", self.summarize("PinnedInputFetchError: nano compiler\n"))

    def test_fixed_fetch_reason_is_optional_and_allowlisted(self):
        choices = {
            "timeout": "timeout",
            "dns": "name resolution",
            "http-retryable": "retry-eligible HTTP status",
            "http-other": "other HTTP status",
            "tls": "TLS failure",
            "incomplete-response": "incomplete response",
            "connection": "connection failure",
            "unclassified": "unclassified retrieval failure",
        }
        for reason, label in choices.items():
            with self.subTest(reason=reason):
                line = self.summarize("prepare_home.py\nPinnedInputFetchError: Launcher3 source archive; "
                                      f"reason={reason}\n")
                self.assertTrue(line.endswith(f"category: pinned Launcher3 source archive retrieval"
                                              f" (terminal reason: {label})."))
        prefix = "prepare_home.py\nPinnedInputFetchError: Launcher3 source archive; reason="
        for malformed in ("other-private-token", "timeout extra-private-text", "http-503", "HTTP_ERROR"):
            line = self.summarize(prefix + malformed + "\n")
            self.assertIn("category: Launcher3 source/tool preparation.", line)
            self.assertNotIn(malformed, line)
        self.assertNotIn("terminal reason", self.summarize(
            "prepare_home.py\nPinnedInputFetchError: Launcher3 source archive\n"))

    def test_typed_fetch_hint_does_not_change_existing_failure_precedence(self):
        event = "prepare_home.py\nPinnedInputFetchError: Launcher3 source archive; reason=timeout\n"
        for earlier, expected in (("Dependency verification failed\n", "strict dependency verification"),
                                  ("> Task :app:lintDebug FAILED\n", "Android lint")):
            line = self.summarize(event + earlier)
            self.assertIn(expected, line)
            self.assertNotIn("terminal reason", line)
        line = self.summarize(event, stage="sdk")
        self.assertIn("category: SDK provisioning failed.", line)
        self.assertNotIn("terminal reason", line)

    def test_early_preparation_has_distinct_fetch_validation_and_patch_hints(self):
        common = 'File "/mock/secret-repo/tools/build/prepare_home.py"\n'
        cases = (
            ("urllib.error.HTTPError: HTTP Error 503: private detail", "retrieval or connectivity"),
            ("ValueError: Launcher3 input mismatch; secret material", "input validation"),
            ("error: patch does not apply: /private/source/tree", "patch application"),
        )
        for fixture, expected in cases:
            with self.subTest(expected=expected):
                line = self.summarize(common + fixture)
                self.assertIn(expected, line)
                self.assertNotIn("/private", line)
                self.assertNotIn("secret", line)

    def test_precedes_generic_failed_tasks_and_never_prints_artifact_names(self):
        line = self.summarize("> Task :app:compileDebugJavaWithJavac FAILED\n"
                              "> Dependency verification failed\n    - secret-project.aar file")
        self.assertIn("strict dependency verification", line)
        self.assertNotIn("secret-project", line)
        self.assertIn("Android Java compilation",
                      self.summarize("> Task :app:compileDebugJavaWithJavac FAILED"))
        unknown_task = self.summarize("> Task :app:PRIVATE_TOKEN FAILED")
        self.assertIn("Android app task", unknown_task)
        self.assertNotIn("PRIVATE_TOKEN", unknown_task)

    def test_raw_messages_paths_tokens_and_workflow_commands_never_echo(self):
        injection = "URL=https://example.invalid/?token=secret\n::error::capture this\n"
        line = self.summarize(injection + "injected private cause", status="77")
        self.assertIn("exit 77", line)
        self.assertIn("no recognized failure marker", line)
        for prefix in ("https", "secret", "::error", "capture", "private cause"):
            self.assertNotIn(prefix, line)

    def test_sdk_context_and_unavailable_log_do_not_leak_paths(self):
        line = self.summarize("java.net.UnknownHostException: internal.example", stage="sdk", status="2")
        self.assertIn("SDK setup; exit 2", line)
        self.assertIn("retrieval or connectivity", line)
        self.assertNotIn("internal.example", line)

        with tempfile.TemporaryDirectory() as root:
            path = Path(root) / "private-path"
            result = subprocess.run([sys.executable, "-B", str(TOOL), "gradle", "not-secret",
                                     str(path)], capture_output=True, text=True, check=True)
        self.assertIn("exit unknown; category: local runner log unavailable", result.stdout)
        self.assertNotIn("private-path", result.stdout)
        self.assertNotIn("not-secret", result.stdout + result.stderr)

    def test_wrapper_and_sdk_markers_remain_separate_from_apps(self):
        line = self.summarize("org.gradle.wrapper.GradleWrapperMain: UnknownHostException")
        self.assertIn("Gradle wrapper distribution retrieval", line)
        self.assertIn("Android SDK prerequisites", self.summarize("SDK location not found"))
