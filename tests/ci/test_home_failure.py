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
