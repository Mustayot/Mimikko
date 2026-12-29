"""Source-backed M188 shell, actual header/Back owner and its property boundaries on the JVM."""
from pathlib import Path
from xml.etree import ElementTree as ET
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
SRC = APP / "java/org/mimikko/launcher/LauncherInfoEditor.java"
A = "{http://schemas.android.com/apk/res/android}"


def member(src, signature):
    begin = src.index(signature)
    opening = src.index("{", begin)
    depth = 0
    for i in range(opening, len(src)):
        depth += (src[i] == "{") - (src[i] == "}")
        if not depth:
            return src[begin:i + 1]
    raise AssertionError(signature)


class ProfileEditorPageTest(unittest.TestCase):
    def test_fixed_actions_are_outside_the_scrolling_fields(self):
        screen = ET.parse(APP / "res/layout/launcher_info.xml").getroot()
        self.assertEqual("LinearLayout", screen.tag, "M188 still opens as a scrolling alert form")
        bar, scroll = list(screen)
        self.assertEqual("ScrollView", scroll.tag)
        self.assertEqual("1", scroll.get(A + "layout_weight"))
        for target in ("launcher_info_back", "launcher_info_save"):
            self.assertIsNotNone(bar.find(f".//*[@{A}id='@+id/{target}']"))
        for name in ("launcher_info_name_row", "launcher_info_career", "launcher_info_birthday",
                     "launcher_info_region", "launcher_info_gender"):
            self.assertIsNotNone(scroll.find(f".//*[@{A}id='@+id/{name}']"))
        identifiers = [child.get(A + "id") for child in scroll.find("LinearLayout")]
        self.assertEqual([name for name in identifiers if name and name in
                          ("@+id/launcher_info_gender", "@+id/launcher_info_region",
                           "@+id/launcher_info_career", "@+id/launcher_info_birthday")],
                         ["@+id/launcher_info_gender", "@+id/launcher_info_region",
                          "@+id/launcher_info_career", "@+id/launcher_info_birthday"])
        source = SRC.read_text()
        self.assertIn("super(context, R.style.ClassicAssistantPage);", source)
        self.assertIn("setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE)", source)
        # The fixed editor header is not a dialog button. Only its owned child
        # confirmation and native field choices install guarded dialog controls.
        buttons = r"(?m)^ *([^ .\n]*)\.?getButton\(BUTTON_"
        dirty = member(source, "private void back()")
        picker = member(source, "private void showFieldChoice(")
        self.assertEqual(["confirmation", "confirmation"], re.findall(buttons, dirty))
        self.assertEqual(["choice", "choice"], re.findall(buttons, picker))
        self.assertNotRegex(source.replace(dirty, "").replace(picker, ""), buttons)
        donor = ET.parse(ROOT / "archived/decoded/res/layout/db.xml").getroot()
        for name, location in (("mi", "Start"), ("wu", "End")):
            item = donor.find(f".//*[@{A}id='@id/{name}']")
            self.assertEqual("true", item.get(A + "layout_alignParent" + location))
        donor_java = (ROOT / "reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java").read_text()
        self.assertIn("eP(true);", donor_java)
        self.assertIn("b(b.q.text_save,", donor_java)

    def test_introduction_keeps_original_multiline_bounds_and_has_one_save_owner(self):
        page = ET.parse(APP / "res/layout/launcher_info.xml").getroot()
        intro = page.find(f".//ScrollView//EditText[@{A}id='@id/launcher_info_introduction']")
        donor = ET.parse(ROOT / "archived/decoded/res/layout/c0.xml").getroot()
        original = donor.find(f".//EditText[@{A}id='@id/iw']")
        for attr in ("minLines", "maxLength", "inputType"):
            self.assertEqual(original.get(A + attr), intro.get(A + attr))
        self.assertEqual("false", intro.get(A + "saveEnabled"))
        self.assertEqual("no", intro.get(A + "importantForAutofill"))
        restore = member(SRC.read_text(), "private void restoreIntroductionSelection(")
        self.assertNotIn("showSoftInput", restore)
        self.assertIsNotNone(page.find(f".//ScrollView//TextView[@{A}id='@+id/launcher_info_remaining']"))
        original_strings = ET.parse(ROOT / "archived/decoded/res/values/strings.xml")
        labels = ET.parse(APP / "res/values-zh-rCN/launcher_info.xml")
        for old, new in (("ox", "title"), ("oy", "hint")):
            self.assertEqual(original_strings.findtext(f"string[@name='{old}']"),
                             labels.findtext(f"string[@name='launcher_info_introduction_{new}']"))

    def test_real_header_and_return_do_not_write_behind_a_child(self):
        src = SRC.read_text()
        probe = (ROOT / "tests/analysis/ProfileEditorPageProbe.java.in").read_text()
        methods = ("private void bindPageActions()", "private boolean acceptsPageAction(View control)",
                   "private void back()", "private void resolveDirtyConfirmation(",
                   "private void setSaving(boolean value)",
                   "private boolean ownsChoice(DialogInterface dialog)")
        probe = probe.replace("/* PRODUCTION_METHODS */", "\n".join(member(src, s) for s in methods))
        with tempfile.TemporaryDirectory() as td:
            path = Path(td) / "ProfileEditorPageProbe.java"
            path.write_text(probe)
            subprocess.run(["java", str(path)], check=True, timeout=30)
