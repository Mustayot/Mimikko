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

    def test_batch_java_hint_reveals_only_allowlisted_fields(self):
        marker = "> Task :app:compileDebugJavaWithJavac FAILED\n"
        path = "/private/checkout/app/src/main/java/com/android/launcher3/DrawerBatchAdd.java:117: error: "
        line = self.summarize(marker + path + "cannot find symbol secret-detail\n"
                              "  private source snippet\n   ^\n  symbol:   method addInScreen(secret_type)\n")
        self.assertIn("DrawerBatchAdd.java:117; unresolved symbol; addInScreen", line)
        for private in ("/private", "secret", "snippet"):
            self.assertNotIn(private, line)
        unknown = self.summarize(marker + path + "secret message\n  symbol: method SECRET()\n")
        self.assertIn("DrawerBatchAdd.java:117; compiler error", unknown)
        self.assertNotIn("SECRET", unknown)
        other = self.summarize(marker + path.replace("DrawerBatchAdd", "Secret") + "error detail\n")
        self.assertNotIn("Secret", other)
        self.assertIn("Android Java compilation.", other)
        self.assertNotIn("DrawerBatchAdd", self.summarize(path + "missing\n> Task :app:lintDebug FAILED\n"))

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

    def test_fixed_extra_gradle_tasks_identify_the_failing_stage(self):
        for name in (
            "checkDebugAarMetadata",
            "processDebugMainManifest",
            "processDebugManifest",
            "processDebugManifestForPackage",
            "compileDebugUnitTestJavaWithJavac",
            "checkDebugDuplicateClasses",
            "desugarDebugFileDependencies",
            "dexBuilderDebug",
            "mergeExtDexDebug",
            "mergeLibDexDebug",
            "mergeProjectDexDebug",
            "lintAnalyzeDebug",
            "lintAnalyzeDebugAndroidTest",
            "lintAnalyzeDebugUnitTest",
            "lintReportDebug",
            "packageDebug",
            "validateSigningDebug",
        ):
            with self.subTest(name=name):
                result = self.summarize(f"> Task :app:{name} FAILED\n"
                                        "private /runner/project/cache token")
                self.assertIn(f"Android app task ({name})", result)
                self.assertNotIn("/runner", result)
                self.assertNotIn("token", result)

    def test_task_tokens_are_exact_allowlisted_names_from_the_app_module(self):
        for line in (
            "> Task :app:lintAnalyzeDebug_private_token FAILED",
            "> Task :app:lintAnalyzeDebug FAILED private_token",
            " /secret > Task :app:lintAnalyzeDebug FAILED",
            "> Task :some_secret:lintAnalyzeDebug FAILED",
            "> Task :app:lintAnalyzeDebug_private_token DID_WORK",
        ):
            with self.subTest(input=line):
                result = self.summarize(line)
                for private in ("lintAnalyzeDebug", "private_token", "/secret", "some_secret"):
                    self.assertNotIn(private, result)

    def test_new_tasks_do_not_override_existing_classifier_precedence(self):
        fixture = "> Task :app:lintReportDebug FAILED\n"
        self.assertIn("strict dependency verification", self.summarize(
            fixture + "Dependency verification failed detail unknown secret"))
        self.assertIn("Android lint", self.summarize(fixture + "> Task :app:lintDebug FAILED"))
        self.assertIn("SDK provisioning failed", self.summarize(fixture, stage="sdk"))

    def test_conflicting_task_markers_do_not_select_an_optional_detail(self):
        known = "> Task :app:lintReportDebug FAILED\n"
        for other in ("> Task :app:packageDebug FAILED\n",
                      "> Task :app:fallible_private_task FAILED\n"):
            for fixture in (known + other, other + known):
                with self.subTest(input=fixture):
                    result = self.summarize(fixture)
                    self.assertTrue(result.endswith("category: Android app task."), result)
                    self.assertNotIn("fallible_private_task", result)
        repeated = self.summarize(known + known)
        self.assertTrue(repeated.endswith("category: Android app task (lintReportDebug)."))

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

    def test_gradle_hints_are_fixed_and_independent_of_elapsed_time(self):
        cases = (
            ("Could not resolve all files for configuration 'private'.\n"
             "  > Could not GET 'https://private.invalid'. Received status code 503 from server: private",
             "Gradle HTTP status failure"),
            ("Could not HEAD 'https://private.invalid'.\n  > Read timed out",
             "Gradle HTTP request failure and timeout markers"),
            ("Could not GET 'https://private.invalid'.", "Gradle HTTP request failure"),
            ("Could not resolve all artifacts for configuration 'private'.", "Gradle dependency resolution"),
            ("Plugin [id: 'private'] was not found in any of the following sources:",
             "Gradle plugin resolution"),
            ("Gradle build daemon disappeared unexpectedly (private)", "Gradle daemon disappeared"),
            ("java.lang.OutOfMemoryError: private", "JVM out of memory"),
            ("private: No space left on device", "storage space error"),
            ("Verified Launcher3 source and generated three nano schemas.\nprivate",
             "input preparation completed; no recognized Gradle failure marker"),
        )
        for data, hint in cases:
            with self.subTest(hint=hint):
                line = self.summarize(data + "\n::error::private\n")
                self.assertEqual(line, f"Standalone Home: Gradle wrapper/build; exit 1; category: {hint}.")
        self.assertIn("no recognized failure marker", self.summarize("BUILD FAILED in 5m 9s"))
        self.assertIn("no recognized failure marker", self.summarize("Read timed out"))

    def test_http_details_only_use_allowlisted_provider_and_status_families(self):
        cases = (
            ("repo.maven.apache.org", "429", "Maven Central; HTTP 429"),
            ("maven-central.storage-download.googleapis.com", "503", "Maven Central; HTTP 5xx"),
            ("dl.google.com", "404", "Google Maven; HTTP 4xx"),
            ("plugins.gradle.org", "502", "Gradle Plugin Portal; HTTP 5xx"),
            ("services.gradle.org", "403", "Gradle distributions; HTTP 4xx"),
        )
        for host, status, hint in cases:
            with self.subTest(hint=hint):
                log = (f"  > Could not HEAD 'https://{host}/private-path?token=private-token'. "
                       f"Received status code {status} from server: private-message")
                line = self.summarize(log)
                self.assertIn(f"Gradle HTTP status failure ({hint}).", line)
                self.assertNotIn("private", line)
                self.assertNotIn(host, line)

    def test_unrecognized_unpaired_or_conflicting_http_status_is_not_attributed(self):
        cases = (
            "Could not GET 'https://repo.maven.apache.org.other.invalid'. Received status code 503 from server:",
            "Could not GET 'https://token@repo.maven.apache.org'. Received status code 503 from server:",
            "Could not GET 'https://repo.maven.apache.org:123'. Received status code 503 from server:",
            "Could not GET 'http://repo.maven.apache.org'. Received status code 503 from server:",
            "Could not GET 'https://repo.maven.apache.org'.\nReceived status code 503 from server:",
            ("Could not GET 'https://repo.maven.apache.org'. Received status code 503 from server:\n"
             "Could not GET 'https://dl.google.com'. Received status code 429 from server:"),
        )
        for log in cases:
            with self.subTest(log=log):
                line = self.summarize(log)
                self.assertTrue(line.endswith("category: Gradle HTTP status failure."))
                self.assertNotIn("token", line)

    def test_gradle_fallback_never_displaces_existing_hints(self):
        marker = "\nCould not GET 'https://private.invalid'."
        for existing, hint in (("Dependency verification failed", "strict dependency verification"),
                               ("> Task :app:lintDebug FAILED", "Android lint"),
                               ("prepare_home.py", "Launcher3 source/tool preparation"),
                               ("org.gradle.wrapper.GradleWrapperMain", "Gradle wrapper bootstrap"),
                               ("SDK location not found", "Android SDK prerequisites")):
            self.assertIn(hint, self.summarize(existing + marker))
        self.assertIn("SDK provisioning failed", self.summarize(marker, stage="sdk"))
