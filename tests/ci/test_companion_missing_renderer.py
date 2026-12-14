"""Host contract for the optional missing-renderer journey, not Android evidence."""

from contextlib import redirect_stdout
from io import StringIO
import unittest

from test_companion_fixture import AVD, FIGURE, control, fixture, frame, xml

import companion_missing_renderer as missing


class MissingAVD(AVD):
    def __init__(self, failure=None):
        super().__init__()
        self.omitted = False
        self.failure = failure
        self.absent = frame()
        self.transitions = []

    def ui(self):
        if self.screen == "home" and self.omitted:
            workspace = {"resource-id": fixture.PACKAGE + ":id/workspace", "enabled": "true",
                         "bounds": "[0,0][1080,1920]"}
            if self.failure == "wrong-owner":
                workspace["package"] = "org.example.fixture"
            return xml(workspace, FIGURE) if self.failure == "figure-node" else xml(workspace)
        if self.screen == "options":
            root = super().ui()
            root.append(xml(control("bird_omit", 500, checkable="true",
                                    **{"class": "android.widget.CheckBox"},
                                    checked="true" if self.omitted else "false"))[0])
            return root
        return super().ui()

    def shell(self, *command):
        if len(command) == 4 and command[:2] == ("input", "tap") and command[3] == "550":
            assert self.screen == "options"
            if self.omitted and self.failure == "restore-toggle":
                return
            self.omitted = not self.omitted
            self.transitions.append("omit" if self.omitted else "restore")
            if not self.omitted and self.failure == "forgot-selection":
                self.checked = False
            return
        if command[:2] == ("input", "swipe") and self.screen == "home" and self.omitted:
            self.transitions.append("navigate-while-absent")
            if self.failure != "navigation":
                self.screen = "options"  # Existing service view remains expanded.
            return
        super().shell(*command)
        if command[:2] == ("input", "tap") and command[3] == "750" and self.omitted:
            self.transitions.append("return-while-absent")

    def run(self, *args):
        if self.omitted:
            assert args == ("exec-out", "screencap", "-p") and self.screen == "home"
            if self.failure == "raw-error":
                raise OSError("unexpected raw device state")
            return self.absent
        return super().run(*args)


class MissingRendererControls(unittest.TestCase):
    def test_real_adapter_requires_return_without_figure_navigation_and_restored_teal(self):
        avd = MissingAVD()
        out = StringIO()
        with redirect_stdout(out):
            self.assertIsNone(missing.run(avd))
        self.assertEqual(avd.transitions, ["omit", "return-while-absent",
                                           "navigate-while-absent", "restore"])
        self.assertIn("Fixture checkpoint: workspace usable without renderer", out.getvalue())
        self.assertIn("Fixture checkpoint: saved teal rendered after renderer restoration",
                      out.getvalue())
        self.assertTrue(avd.checked)
        self.assertFalse(avd.omitted)

    def test_visible_art_or_node_or_foreign_workspace_cannot_count_as_missing(self):
        for failure, colors in [
            ("figure-node", ()), ("wrong-owner", ()), ("pixels", (fixture.PLUM,)),
            ("pixels", (fixture.TEAL,)), ("pixels", (fixture.PLUM, fixture.TEAL)),
        ]:
            with self.subTest(failure=failure, colors=colors), redirect_stdout(StringIO()):
                avd = MissingAVD(failure)
                avd.absent = frame(*colors)
                with self.assertRaisesRegex(ValueError, r"blocked at missing-renderer-workspace$"):
                    missing.run(avd)
                self.assertNotIn("restore", avd.transitions)

    def test_absent_figure_alone_does_not_prove_workspace_navigation(self):
        avd = MissingAVD("navigation")
        with redirect_stdout(StringIO()):
            with self.assertRaisesRegex(ValueError, r"blocked at missing-renderer-navigate$"):
                missing.run(avd)
        self.assertNotIn("restore", avd.transitions)

    def test_navigation_success_does_not_hide_failed_restore_control(self):
        out = StringIO()
        with redirect_stdout(out):
            with self.assertRaisesRegex(ValueError, r"blocked at missing-renderer-restore$"):
                missing.run(MissingAVD("restore-toggle"))
        self.assertIn("Fixture checkpoint: workspace usable without renderer", out.getvalue())

    def test_restoring_wrong_appearance_is_not_a_pass(self):
        with redirect_stdout(StringIO()):
            with self.assertRaisesRegex(ValueError, r"blocked at missing-renderer-restored-teal$"):
                missing.run(MissingAVD("forgot-selection"))

    def test_device_error_uses_fixed_stage_not_raw_state(self):
        with redirect_stdout(StringIO()):
            with self.assertRaisesRegex(ValueError, r"blocked at missing-renderer-workspace$") as e:
                missing.run(MissingAVD("raw-error"))
        self.assertNotIn("unexpected raw device state", str(e.exception))
        self.assertTrue(e.exception.__suppress_context__)
