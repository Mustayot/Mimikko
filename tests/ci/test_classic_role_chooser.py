"""M124 donor presentation and installed-only chooser against native-signature host peers."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

from test_classic_foreground_input import method


ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher/companion"


class ClassicRoleChooserTest(unittest.TestCase):
    def test_donor_toolbar_and_installed_row_shape(self):
        native = ROOT / "app/src/main/res/layout"
        donor = ROOT / "archived/decoded/res/layout"
        ns = "{http://schemas.android.com/apk/res/android}"
        panel = ET.parse(native / "classic_role_chooser.xml").getroot()
        toolbar, scroller = panel
        self.assertEqual([v.tag for v in panel], ["FrameLayout", "ScrollView"])
        original_toolbar = ET.parse(donor / "db.xml").getroot()
        original_list = ET.parse(donor / "bi.xml").getroot()
        self.assertEqual(toolbar.get(ns + "minHeight"),
                         original_toolbar.get(ns + "minHeight").replace("?f", "?android:attr/actionBarSize"))
        self.assertEqual(toolbar[0].get(ns + "layout_gravity"), "start|center_vertical")
        self.assertEqual(toolbar[1].get(ns + "text"), "@string/classic_role_chooser_title")
        self.assertEqual(toolbar[1].get(ns + "textSize"), "16sp")
        self.assertEqual(scroller.get(ns + "overScrollMode"), original_list.get(ns + "overScrollMode"))
        row = ET.parse(native / "classic_role_candidate.xml").getroot()
        original_row = ET.parse(donor / "gv.xml").getroot()
        self.assertEqual(row.get(ns + "minHeight"), original_row.get(ns + "layout_height").replace(".0dip", "dp"))
        self.assertEqual([v.tag for v in row], ["TextView", "Button"])
        self.assertEqual(row[0].get(ns + "textSize"), original_row[1][0][0].get(ns + "textSize").replace(".0sp", "sp"))
        self.assertEqual(row[1].get(ns + "minWidth"), original_row[2].get(ns + "layout_width").replace(".0dip", "dp"))
        self.assertEqual(row[1].get(ns + "minHeight"), "48dp")
        labels = ET.parse(ROOT / "app/src/main/res/values-zh-rCN/classic_wardrobe.xml")
        self.assertEqual(labels.findtext("string[@name='classic_role_chooser_title']"), "助手切换")

    def test_forced_white_role_panel_does_not_inherit_dark_launcher_ink(self):
        res = ROOT / "app/src/main/res"
        ns = "{http://schemas.android.com/apk/res/android}"
        toolbar = ET.parse(res / "layout/classic_role_chooser.xml").getroot()[0]
        row = ET.parse(res / "layout/classic_role_candidate.xml").getroot()
        name, status = row
        back, title = toolbar
        for container in (toolbar, row):
            self.assertEqual(container.get(ns + "background"), "@android:color/white")
        for control in (back, status):
            self.assertEqual(control.get(ns + "background"), "@drawable/classic_role_action_feedback")
            self.assertEqual(control.get(ns + "backgroundTint"), "@null")
        self.assertEqual(status.get(ns + "textColor"), "@color/classic_role_action_ink")
        ink = ET.parse(res / "color/classic_role_action_ink.xml").getroot()
        self.assertEqual(ink[0].get(ns + "state_enabled"), "false")
        self.assertIsNone(ink[1].get(ns + "state_enabled"))
        feedback = ET.parse(res / "drawable/classic_role_action_feedback.xml").getroot()
        self.assertEqual(feedback[0].get(ns + "state_enabled"), "false")
        self.assertEqual(feedback[1].get(ns + "state_pressed"), "true")
        self.assertEqual(feedback[2].get(ns + "state_focused"), "true")
        self.assertEqual(feedback[-1].get(ns + "drawable"), "@android:color/transparent")

        def luminance(hex_color):
            self.assertRegex(hex_color, r"^#[0-9a-fA-F]{6}$")
            fractions = [int(hex_color[i:i + 2], 16) / 255 for i in (1, 3, 5)]
            linear = [v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4 for v in fractions]
            return sum(x * w for x, w in zip(linear, (0.2126, 0.7152, 0.0722)))

        backgrounds = ["#ffffff", *[node.get(ns + "color") for node in feedback.iter("solid")]]
        sources = [name.get(ns + "textColor"), title.get(ns + "textColor"), back.get(ns + "tint"),
                   ink[0].get(ns + "color"), ink[1].get(ns + "color")]
        # All colors resolve without either raw Launcher theme; both enter the same light surface.
        for launcher_text in ("#333333", "#ffffff"):
            for foreground in sources:
                for background in backgrounds:
                    with self.subTest(launcher_text=launcher_text, ink=foreground, surface=background):
                        light, dark = sorted((luminance(foreground), luminance(background)), reverse=True)
                        self.assertGreaterEqual((light + 0.05) / (dark + 0.05), 4.5)

    def test_original_outfit_save_finishes_its_child_with_a_conditional_cue(self):
        donors = ROOT / "reference/source/com/mimikko/servant/function"
        parent = (donors / "myservant/b.java").read_text(encoding="utf-8")
        open_outfit = method(parent, "public void axX(")
        self.assertIn("AppearanceListActivity.class", open_outfit)
        self.assertIn("context.startActivity(intent);", open_outfit)
        self.assertNotIn("finish(", open_outfit)
        child = (donors / "appearance/AppearanceListActivity.java").read_text(encoding="utf-8")
        self.assertIn("finish();", method(child, "public void onFinish("))
        presenter = (donors / "appearance/b.java").read_text(encoding="utf-8")
        save = method(presenter, "public void axu(")
        self.assertIn("&& f.ayX().azi()", save)
        self.assertIn("beo.cMY", save)
        self.assertTrue(save.rstrip().endswith("((a.b) this.cWJ).onFinish();\n    }"))

    def test_original_color_and_role_failure_keep_their_parent_surfaces(self):
        donor = ROOT / "reference/source/com/mimikko/servant/function"
        activity = (donor / "myservant/MyServantActivity.java").read_text(encoding="utf-8")
        color_choice = method(activity, "void b(List list, DialogInterface dialogInterface, int i)")
        self.assertLess(color_choice.index(".a((ServantColor) list.get(i));"),
                        color_choice.index("dialogInterface.dismiss();"))
        self.assertNotIn("finish(", color_choice)
        presenter = (donor / "myservant/b.java").read_text(encoding="utf-8")
        color = method(presenter, "public void a(ServantColor servantColor)")
        self.assertLess(color.index("if (g.a("), color.index(".m(servantColor.getDisplayName()"))
        self.assertNotIn("finish(", color)
        chooser = (donor / "choose/b.java").read_text(encoding="utf-8")
        role = method(chooser, "public void f(ServantItemModel servantItemModel)")
        failure = method(role, "if (!g.a(")
        self.assertLess(failure.index("setStatus(3)"), failure.index("akl();"))
        self.assertIn("return;", failure)
        self.assertNotIn("finish(", failure)
        self.assertGreater(role.index("g(servantItemModel);"), role.index(failure) + len(failure))

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_installed_owner_and_private_selection(self):
        probe = (ROOT / "tests/analysis/ClassicRoleChooserProbe.java.in").read_text(encoding="utf-8")

        def nested(name):
            text = (SOURCE / (name + ".java")).read_text(encoding="utf-8")
            if name == "ClassicWardrobeEntry":
                return text[text.index("public interface ClassicWardrobeEntry"):]
            text = text[text.index("final class "):]
            if name == "ClassicWardrobe":
                text = re.sub(r"(?<!\.)\bRow\b", "ClassicWardrobeEntry.Row", text)
            return "static " + text

        actors = ["ClassicRoleChooser", "ClassicVoiceChooser", "ClassicWardrobe", "ClassicWardrobeEntry",
                  "ClassicAppearance", "ClassicVoiceProfile", "ClassicSelectionStore"]
        with tempfile.TemporaryDirectory() as tmp:
            source = Path(tmp) / "ClassicRoleChooserProbe.java"
            home = (SOURCE / "HomeCompanion.java").read_text(encoding="utf-8")
            switch = "\n".join(method(home, f) for f in (
                "private void openAssistants(", "private boolean openVoices(", "private void showWardrobeDialog(",
                "private void openOutfits(", "private boolean openColors(", "private boolean selectClassic(", "private void presented(",
                "private static final class PassiveWardrobe", "private boolean ownsPassiveWardrobe(",
                "private PassiveWardrobe takePassiveWardrobe(", "private PassiveWardrobe capturePassiveWardrobe(",
                "private ClassicReadiness.Snapshot admittedOriginalAttachment(",
                "public boolean openAppearance(", "private boolean showClassicWardrobeChoices(",
                "public boolean hasVoiceChoices(", "public boolean offersAppearanceActions(",
                "private boolean startSelection(", "private void cancelWardrobe(", "public void closeAppearance(",
                "private boolean owns(ClassicAttachment", "private void failAttachment(",
                "private void failAttachment(ClassicAttachment owner, boolean genuineSelectionFailure)",
                "private void stop()", "public void setResumed(", "public boolean onPreDraw(",
                "\n    public void onWindowFocusChanged("))
            marker = "private boolean startSelection(ClassicReadiness.Snapshot base, ClassicWardrobe.Choice option,"
            first = home.index(marker)
            later = home.find(marker, first + len(marker))
            if later >= 0:
                switch += "\n" + method(home[later:], marker)
            if "private boolean ownsCommittedHome(" in home:
                switch += "\n" + method(home, "private boolean ownsCommittedHome(")
            if "private final class VoiceHandoff " in home:
                switch += "\n" + method(home, "private final class VoiceHandoff ")
                switch += "\n" + method(home, "private void clearVoiceHandoff(")
            if "private void rolePreparationFailed(" in home:
                switch += "\n" + method(home, "private void rolePreparationFailed(")
            if "private void returnToHomeProfile(" in home:
                switch += "\n" + method(home, "private void returnToHomeProfile(")
            switch = re.sub(r"(?<!\.)\bRow\b", "ClassicWardrobeEntry.Row", switch)
            playback = (SOURCE / "ClassicHomePlayback.java").read_text(encoding="utf-8")
            decision = "\n".join(method(playback, fn) for fn in (
                "void outfitApplied(", "private void applyOutfitCue(", "void stopActivities(",
                "void awaitHomeOutfitFrame(", "void cancelHomeOutfitReturn("))
            first_outfit = playback.index("void outfitApplied(")
            second_outfit = playback.find("void outfitApplied(", first_outfit + 1)
            if second_outfit >= 0:
                decision += "\n" + method(playback[second_outfit:], "void outfitApplied(")
            if "void homeOutfitFrame(" in playback:
                decision += "\n" + method(playback, "void homeOutfitFrame(")
                probe = probe.replace("$HOME_SHOWN", "homeOutfitFrame(window);")
            else:
                probe = probe.replace("$HOME_SHOWN", "")
            readiness = (SOURCE / "ClassicReadiness.java").read_text(encoding="utf-8")
            disposition = "\n".join(method(readiness, name) for name in
                                    ("boolean abortedForDeadline(", "boolean failedToCommit(",
                                     "boolean isLatestSelection(", "boolean canRecoverFailure("))
            disposition = (disposition.replace("state.selectionEpoch", "last.epoch")
                           .replace("state.current", "current()")
                           .replace("state.trial == this", "(!last.cancelled && last.trial == this)"))
            program = (probe.replace("$OWNERS", "\n".join(map(nested, actors))).replace("$HOME_SWITCH", switch)
                       .replace("// EXACT_TRIAL_DISPOSITION", disposition))
            panel = (SOURCE / "CompanionPanel.java").read_text(encoding="utf-8")
            program = program.replace("$CHECK_IN_RESUMED", method(panel, "void setCheckInResumed("))
            program = program.replace("$HOME_OUTFIT_DECISION", decision)
            source.write_text(program, encoding="utf-8")
            passive = subprocess.run(["java", str(source), "passive-home"],
                                     capture_output=True, text=True, timeout=30)
            self.assertEqual(passive.returncode, 0, passive.stdout + passive.stderr)
            self.assertEqual(passive.stdout.count("ORDINARY_PASSIVE "), 75)
            for axis in ("LANGUAGE", "LEVEL", "SALUTATION", "OUTFIT"):
                self.assertIn(f"ORDINARY_PASSIVE {axis} same checked=1 restored=1 writes=0 requests=false", passive.stdout)
            self.assertIn("ORDINARY_PASSIVE ASSISTANT same checked=187 restored=187 writes=0 requests=false",
                          passive.stdout)
            print(passive.stdout.strip())
            failed_routes = subprocess.run(["java", str(source), "failed-colors-roles"],
                                           capture_output=True, text=True, timeout=30)
            self.assertEqual(failed_routes.returncode, 0, failed_routes.stdout + failed_routes.stderr)
            self.assertEqual(failed_routes.stdout.count("HOME_COLOR_ROLE_FAILURE "), 41)
            for axis in ("COLOR", "ASSISTANT"):
                for mode in ("native", "refused", "deadline", "deadline-on-frame"):
                    self.assertIn(f"HOME_COLOR_ROLE_FAILURE {axis} {mode} writes=0 returns=1 errors=1",
                                  failed_routes.stdout)
                for mode in ("retired-proof", "retired-trial", "covered-at-failure",
                             "superseded-native", "superseded-proof", "superseded-notice"):
                    self.assertIn(f"HOME_COLOR_ROLE_FAILURE {axis} {mode} writes=0 returns=0 errors=0",
                                  failed_routes.stdout)
            print(failed_routes.stdout.strip())
            roster = subprocess.run(["java", str(source), "home-role-roster"], capture_output=True, text=True,
                                    timeout=30)
            self.assertEqual(roster.returncode, 0, roster.stdout + roster.stderr)
            self.assertEqual(roster.stdout.count("M124_HOME_ROSTER "), 9)
            self.assertIn("M124_HOME_ROSTER success writes=1 returns=1", roster.stdout)
            print(roster.stdout.strip())
            quiet = subprocess.run(["java", str(source), "quiet-outfits"], capture_output=True, text=True, timeout=30)
            self.assertEqual(quiet.returncode, 0, quiet.stdout + quiet.stderr)
            self.assertIn("M127_HOME_QUIET quiet writes=1 returns=1 cues=0", quiet.stdout)
            self.assertIn("M127_HOME_QUIET enabled writes=1 returns=0 cues=1", quiet.stdout)
            self.assertIn("M127_HOME_QUIET enabled-no-cue writes=1 returns=1 cues=0", quiet.stdout)
            self.assertIn("M127_HOME_QUIET enabled-no-cue-lost-frame writes=1 returns=0 cues=0", quiet.stdout)
            self.assertEqual(quiet.stdout.count("M127_HOME_QUIET "), 18)
            print(quiet.stdout.strip())
            failed_voices = subprocess.run(["java", str(source), "failed-voices"],
                                           capture_output=True, text=True, timeout=30)
            self.assertEqual(failed_voices.returncode, 0, failed_voices.stdout + failed_voices.stderr)
            self.assertEqual(failed_voices.stdout.count("M122_HOME_VOICE_FAILURE "), 69)
            for axis in ("LANGUAGE", "LEVEL", "SALUTATION"):
                for mode in ("refused","native","deadline","deadline-on-frame","covered-at-failure",
                             "cover-before-resume","cover","newer-profile","left-services","no-frame",
                             "ineligible-frame","lost-frame","retired-proof","retired-trial","superseded-native",
                             "superseded-proof","superseded-notice","superseded-after-proof","changed-binding",
                             "superseded-role-native","superseded-outfit-native",
                             "superseded-role-after-proof","superseded-outfit-after-proof"):
                    returns = int(mode in ("refused", "native", "deadline", "deadline-on-frame"))
                    self.assertIn(f"M122_HOME_VOICE_FAILURE {axis} {mode} writes=0 returns={returns}",
                                  failed_voices.stdout)
                    if mode in ("retired-proof", "retired-trial", "covered-at-failure") or (
                            mode.startswith("superseded-") and not mode.endswith("-after-proof")):
                        self.assertIn(f"M122_HOME_VOICE_FAILURE {axis} {mode} writes=0 returns=0 errors=0",
                                      failed_voices.stdout)
            failed = subprocess.run(["java", str(source), "failed-outfits"], capture_output=True, text=True,
                                    timeout=30)
            self.assertEqual(failed.returncode, 0, failed.stdout + failed.stderr)
            self.assertEqual(failed.stdout.count("M127_HOME_FAILED "), 16)
            for mode in ("native", "refused", "deadline", "deadline-on-frame"):
                self.assertIn("M127_HOME_FAILED " + mode + " writes=0 returns=1 cues=0", failed.stdout)
            print(failed.stdout.strip())
            subprocess.run(["java", str(source)], check=True, timeout=30)
