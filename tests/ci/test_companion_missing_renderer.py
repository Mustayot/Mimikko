"""Host contract for the optional missing-renderer journey, not Android evidence."""

from contextlib import redirect_stderr, redirect_stdout
from io import BytesIO, StringIO
import importlib.util
import unittest
from unittest.mock import patch

from PIL import Image

from test_companion_fixture import AVD, FIGURE, control, fixture, frame, xml

import companion_missing_renderer as missing


class MissingAVD(AVD):
    def __init__(self, failure=None):
        super().__init__()
        self.omitted = False
        self.failure = failure
        self.absent = frame()
        self.workspace_bounds = "[0,0][1080,1920]"
        self.transitions = []

    def ui(self):
        if self.screen == "home" and self.omitted:
            workspace = {"resource-id": fixture.PACKAGE + ":id/workspace", "enabled": "true",
                         "bounds": self.workspace_bounds}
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


class OmissionDiagnosticAVD(MissingAVD):
    """Only the new omitted phase fails; the real prior appearance replay still runs."""

    def __init__(self, fault):
        super().__init__()
        self.fault = fault
        self.omit_taps = 0
        self.omitted_reads = 0

    def ui(self):
        final_open = self.screen == "options" and self.events.count("toggle") == 2
        if final_open and not self.omit_taps and self.fault == "locate-null-root":
            raise fixture.FixtureEvidenceError(fixture.Evidence.NULL_ROOT, "untrusted locator detail")
        if final_open and self.omitted:
            self.omitted_reads += 1
            if ((self.fault == "confirm-null-root" and self.omitted_reads == 1)
                    or (self.fault == "return-null-root" and self.omitted_reads == 2)):
                raise fixture.FixtureEvidenceError(fixture.Evidence.NULL_ROOT, "untrusted observer detail")
        return super().ui()

    def shell(self, *command):
        if self.screen == "options" and command[:2] == ("input", "tap") and command[3] == "550":
            self.omit_taps += 1
            if self.fault == "omit-input-error":
                raise OSError("untrusted input detail")
            if self.fault == "valid-unchecked":
                return
        if (self.screen == "options" and self.omitted and command[:2] == ("input", "tap")
                and command[3] == "750" and self.fault == "return-input-error"):
            raise OSError("untrusted return detail")
        return super().shell(*command)


class MissingRendererControls(unittest.TestCase):
    def test_omission_failure_distinguishes_exact_operation_and_safe_reason(self):
        cases = (
            ("locate-null-root", "omit-locate", "ui-dump-null-root", 0, []),
            ("omit-input-error", "omit-tap", "device-command", 1, []),
            ("confirm-null-root", "omit-confirm", "ui-dump-null-root", 1, ["omit"]),
            ("valid-unchecked", "omit-confirm", "expected-state-not-settled", 1, []),
            ("return-null-root", "omit-return-locate", "ui-dump-null-root", 1, ["omit"]),
            ("return-input-error", "omit-return-tap", "device-command", 1, ["omit"]),
        )
        for fault, stage, reason, taps, transitions in cases:
            with self.subTest(fault=fault):
                avd = OmissionDiagnosticAVD(fault)
                output, errors = StringIO(), StringIO()
                with redirect_stdout(output), redirect_stderr(errors):
                    self.assertEqual(fixture.run_missing_renderer(avd), 2)
                self.assertEqual(errors.getvalue(),
                    f"BLOCKED candidate-only missing-renderer at missing-renderer-{stage} (evidence={reason})\n")
                self.assertEqual(avd.omit_taps, taps, "observer repeated an omission input")
                self.assertEqual(avd.transitions, transitions, "observer allowed an unproved return or restore")
                self.assertIn("teal rendered after process restart and icon re-entry", output.getvalue())
                self.assertNotIn("untrusted", errors.getvalue() + output.getvalue())

    def test_invoking_script_evidence_type_survives_adapter_module_import(self):
        # The CLI runner is __main__, while the adapter imports companion_fixture.
        # Reproduce separate module class identities without touching an emulator.
        spec = importlib.util.spec_from_file_location("fixture_cli_peer", fixture.__file__)
        cli = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(cli)
        self.assertIsNot(cli.FixtureEvidenceError, fixture.FixtureEvidenceError)

        class CliEvidenceAVD(OmissionDiagnosticAVD):
            def ui(self):
                if self.screen == "options" and self.omitted:
                    raise cli.FixtureEvidenceError(cli.Evidence.NULL_ROOT, "untrusted CLI detail")
                return super().ui()

        avd = CliEvidenceAVD("confirm-null-root")
        output, errors = StringIO(), StringIO()
        with redirect_stdout(output), redirect_stderr(errors):
            self.assertEqual(cli.run_missing_renderer(avd), 2)
        self.assertEqual(errors.getvalue(),
            "BLOCKED candidate-only missing-renderer at missing-renderer-omit-confirm (evidence=ui-dump-null-root)\n")
        self.assertEqual(avd.omit_taps, 1)
        self.assertEqual(avd.transitions, ["omit"])
        self.assertNotIn("untrusted", errors.getvalue() + output.getvalue())

    def test_unclassified_adapter_error_still_blocks_without_raw_detail(self):
        errors = StringIO()
        with patch.object(missing, "run", side_effect=ValueError("untrusted arbitrary detail")):
            with redirect_stderr(errors):
                self.assertEqual(fixture.run_missing_renderer(MissingAVD()), 2)
        self.assertEqual(errors.getvalue(),
                         "BLOCKED candidate-only missing-renderer at execution-or-evidence\n")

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

    @staticmethod
    def png(image, **options):
        output = BytesIO()
        image.save(output, "PNG", **options)
        return output.getvalue()

    def test_transparent_or_translucent_sample_cannot_count_as_missing(self):
        transparent = Image.new("RGBA", fixture.SIZE, (255, 255, 255, 0))
        partial = Image.new("RGBA", fixture.SIZE, (255, 255, 255, 255))
        partial.putpixel((540, 960), (255, 255, 255, 254))
        palette = Image.new("P", fixture.SIZE, 0)
        palette.putpalette([255] * 768)
        for name, png in (("RGBA transparent", self.png(transparent)),
                          ("RGBA translucent pixel", self.png(partial)),
                          ("indexed transparent", self.png(palette, transparency=0)),
                          ("indexed translucent", self.png(palette, transparency=bytes([128])))):
            with self.subTest(mode=name), redirect_stdout(StringIO()):
                avd = MissingAVD()
                avd.absent = png
                with self.assertRaisesRegex(ValueError, r"blocked at missing-renderer-workspace$"):
                    missing.run(avd)
                self.assertNotIn("navigate-while-absent", avd.transitions)

    def test_workspace_must_contain_the_entire_prior_sample(self):
        for area in ("[0,0][1,1]", "[270,480][809,1440]"):
            with self.subTest(workspace=area), redirect_stdout(StringIO()):
                avd = MissingAVD()
                avd.workspace_bounds = area
                with self.assertRaisesRegex(ValueError, r"blocked at missing-renderer-workspace$"):
                    missing.run(avd)
                self.assertNotIn("navigate-while-absent", avd.transitions)

    def test_opaque_sample_exactly_contained_in_workspace_is_valid(self):
        avd = MissingAVD()
        avd.workspace_bounds = "[270,480][810,1440]"
        image = Image.new("RGBA", fixture.SIZE, (255, 255, 255, 0))
        image.paste((255, 255, 255, 255), (270, 480, 810, 1440))
        avd.absent = self.png(image)
        with redirect_stdout(StringIO()):
            self.assertIsNone(missing.run(avd))
        self.assertIn("restore", avd.transitions)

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
