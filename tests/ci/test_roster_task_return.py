"""M220's exact 2233 result contract on a synthetic in-process editor receipt."""
import json
import re
import xml.etree.ElementTree as ET
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class RosterTaskReturnTest(unittest.TestCase):
    def test_result_is_exact_owned_and_one_shot(self):
        source = PLANNER / "RosterTaskReturn.java"
        self.assertTrue(source.is_file(), "Roster new-task picker has no retained result owner")
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            probe = root / "RosterTaskReturnProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/RosterTaskReturnProbe.java.in").read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                   "-d", root, source, probe], capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(["java", "-cp", root, "org.mimikko.launcher.planner.RosterTaskReturnProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("12 host controls passed", run.stdout)

    def test_production_picker_and_calendar_date_routes(self):
        calendar = (PLANNER / "ScheduleCalendar.java").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            picker = root / "RosterTaskPicker.java"
            source = (PLANNER / picker.name).read_text(encoding="utf-8")
            picker.write_text(re.sub(r"(?m)^import (?:android\.[^;]+|com\.android\.launcher3\.(?:R|RosterSkin));\n",
                                     "", source), encoding="utf-8")

            templates = root / "RosterTemplates.java"
            source = (PLANNER / templates.name).read_text(encoding="utf-8")
            templates.write_text(re.sub(r"(?m)^import (?:android\.[^;]+|com\.android\.launcher3\.(?:R|RosterSkin));\n",
                                        "", source), encoding="utf-8")
            owner_source = (PLANNER / "RosterView.java").read_text(encoding="utf-8")

            def owner_method(signature):
                start = owner_source.index(signature)
                return owner_source[start:owner_source.index("\n    }", start) + 6]

            dispatch = "\n".join(owner_method(signature) for signature in (
                "    void bind(", "    private boolean canOpen(", "    private void newTask(",
                "    void pause(", "    private void suspendRows(", "    void dismiss("))

            def method(signature):
                start = calendar.index(signature)
                return calendar[start:calendar.index("\n    }", start) + len("\n    }")]

            methods = "\n".join(method(signature) for signature in
                ("    private void showDate(", "    private void today(", "    private void select(",
                 "    void refresh(", "    private void bindDays(", "    private void restoreDay(",
                 "    private boolean ownsWindow(", "    private final class DayAdapter "))
            # The only Calendar new return control is the checked, local header action.
            visible = method("    void show(")
            self.assertIn("taskList.setText(R.string.roster_calendar_back_to_list);", visible)
            self.assertRegex(visible, r"taskList\.setOnClickListener\(v -> \{\s+if \(ownsWindow\(v\)\) close\(\);")
            self.assertNotIn("roster_new", visible)

            probe = root / "RosterReturnViewsProbe.java"
            template = (ROOT / "tests/analysis/RosterReturnViewsProbe.java.in").read_text(encoding="utf-8")
            for key, locale in (("DEFAULT", "values"), ("ZH", "values-zh-rCN")):
                resources = ET.parse(ROOT / "app/src/main/res" / locale / "roster.xml")
                for name, list_id in (("LABELS", "roster_templates"), ("DOCS", "roster_template_documents")):
                    items = resources.findall(f"./string-array[@name='{list_id}']/item")
                    self.assertEqual(len(items), 12)
                    array = "{" + ",".join(json.dumps(item.text or "", ensure_ascii=True) for item in items) + "}"
                    template = template.replace(f"${key}_{name}", array)
            probe.write_text(template.replace("$CALENDAR", methods).replace("$DISPATCH", dispatch), encoding="utf-8")
            owner = (PLANNER / "PlannerActivity.java").read_text(encoding="utf-8")

            def binding(signature):
                start = owner.index(signature)
                return owner[start:owner.index("\n    }", start) + len("\n    }")]

            bound = root / "RosterEntryBindingProbe.java"
            binding_code = "\n".join(binding(signature) for signature in
                                     ("    private void newTask(", "    private void edit(Reminder.Kind"))
            binding_code = binding_code.replace("ZonedDateTime.now()",
                    "(newTaskClock == null ? ZonedDateTime.now() : newTaskClock)")
            template = (ROOT / "tests/analysis/RosterEntryBindingProbe.java.in").read_text(encoding="utf-8")
            bound.write_text(template.replace("$OWNER", binding_code), encoding="utf-8")
            sources = [PLANNER / (kind + ".java") for kind in
                       ("RosterTaskReturn", "Roster", "SchedulePages", "Reminder", "Recurrence",
                        "ScheduleDraft", "AlarmTone")]
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                   "-d", root, *sources, picker, templates, probe, bound],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(["java", "-cp", root, "org.mimikko.launcher.planner.RosterReturnViewsProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("33 host checks passed", run.stdout)
            self.assertIn("M219 per-date reading position controls passed", run.stdout)
            self.assertIn("M217 actions and M220 template checks passed", run.stdout)
            wire = subprocess.run(["java", "-cp", root, "org.mimikko.launcher.planner.RosterEntryBindingProbe"],
                                  capture_output=True, text=True, timeout=30)
            self.assertEqual(wire.returncode, 0, wire.stderr)
            self.assertIn("8 host checks passed", wire.stdout)
