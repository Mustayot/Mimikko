"""Compose the maintained Settings theme transitions with disposable host results and images."""

import hashlib
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"
RES = ROOT / "app/src/main/res"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class SettingsThemeTest(unittest.TestCase):
    def test_exact_picker_apply_and_shell_transitions(self):
        panel = (JAVA / "SettingsThemePanel.java").read_text(encoding="utf-8")
        surface = (JAVA / "SettingsThemeSurface.java").read_text(encoding="utf-8")

        def method(source, name):
            start = re.search(rf"^    +(?! )(?:@Override )?(?:private |protected |public )?(?!else\b|return\b|throw\b)\w+ {name}\(", source, re.M)
            self.assertIsNotNone(start, name)
            closing = "\n" + " " * (len(start.group()) - len(start.group().lstrip())) + "}"
            end = source.index(closing, start.end()) + len(closing)
            return source[start.start():end]

        code = (ROOT / "tests/analysis/SettingsThemeProbe.java.in").read_text(encoding="utf-8")
        code = code.replace("$PANEL", "\n\n".join(method(panel, n) for n in (
            "owns", "back", "close", "edit", "canChooseSavedTheme", "retireSavedThemePrompt", "pick", "choosePhoto", "ownsSource", "captureForeground", "takingPhoto", "takePhoto", "onCameraResult", "windowFocusChanged", "prepareCapture", "interruptCaptureDecode", "finishCaptureWithoutImage", "retireCapture", "cancelPhoto", "launchDocument", "onPhotoResult", "framePhoto", "acceptFrame",
            "takeAlbumPhoto", "readAlbumPhoto", "retirePhotoRead", "closeAlbum", "setForeground", "resumeAfterPicker", "applyCustom", "commit", "requestBlur", "canApply", "work")))
        code = code.replace("$SURFACE", "static " + re.sub(r"\bDrawable\b", "Object",
                            surface[surface.index("final class "):]))
        private_skin = (JAVA / "PrivatePageSkin.java").read_text(encoding="utf-8")
        code = code.replace("$PRIVATE_PAGE_SKIN", "static " + private_skin[private_skin.index("public final class "):]
                            .replace("Drawable defaultScroll", "Object defaultScroll"))
        help_activity = (JAVA / "LauncherHelpActivity.java").read_text(encoding="utf-8")
        code = code.replace("$HELP", "static " + help_activity[help_activity.index("public final class "):])
        roster = (JAVA / "RosterSkin.java").read_text(encoding="utf-8")
        code = code.replace("$ROSTER_SKIN", "static " + roster[roster.index("final class "):])
        calendar = (ROOT / "app/src/main/java/org/mimikko/launcher/planner/ScheduleCalendar.java").read_text()
        code = code.replace("$CALENDAR_PALETTE", "\n\n".join(method(calendar, n).strip().removeprefix("@Override ")
                            for n in ("setWeekAccent", "paintWeek", "circle", "onBindViewHolder",
                                      "onViewAttachedToWindow", "onViewDetachedFromWindow")))
        for key, declaration in (("$PHASE", "enum Phase"), ("$OPERATION", "interface Operation")):
            found = re.search(r"    private " + declaration + r" \{[^}]+}", panel)
            self.assertIsNotNone(found, declaration)
            code = code.replace(key, found.group())
        palette = (JAVA / "SettingsThemePalette.java").read_text(encoding="utf-8")
        code = code.replace("$ACTUAL_PANEL", "static " + panel[panel.index("final class "):])
        code = code.replace("$ACTUAL_PALETTE", "static " + palette[palette.index("final class "):])
        loader = (JAVA / "PhotoReviewLoad.java").read_text(encoding="utf-8")
        code = code.replace("$ACTUAL_PHOTO_READ", "static " + loader[loader.index("final class "):]
                            .replace("ContentResolver resolver", "Activity resolver"))
        names = sorted(set(re.findall(r"(?<!android\.)R\.string\.(\w+)", code)))
        values = " ".join(f"static final int {name} = {i};" for i, name in enumerate(names, 1))
        ids = sorted(set(re.findall(r"(?<!android\.)R\.id\.(\w+)", code)))
        id_values = " ".join(f"static final int {name} = {i};" for i, name in enumerate(ids, 1))
        extra_resources = []
        for kind in ("drawable", "bool"):
            names = sorted(set(re.findall(r"(?<!android\.)R\." + kind + r"\.(\w+)", code)))
            extra_resources.append("static class " + kind + " {" + " ".join(
                f"static final int {name} = {i};" for i, name in enumerate(names, 1)) + "}")
        code = code.replace("$RESOURCES", "static class R { static class string {" + values
                            + "} static class id {" + id_values
                            + "} static class layout { static final int launcher_help = 1; } "
                            + "".join(extra_resources) + " }")
        tools = (JAVA / "DesktopTools.java").read_text(encoding="utf-8")
        routed = method(tools, "onActivityResult")
        self.assertIn("if (code == SettingsThemePanel.PHOTO && themePanel != null)", routed)
        self.assertIn("themePanel.onPhotoResult(result, intent);", routed)
        self.assertIn("if (themePanel != null && themePanel.onCameraResult(code, result)) return;", routed)
        self.assertIn("themePanel.windowFocusChanged(focused);", method(tools, "onWindowFocusChanged"))
        self.assertIn("themePanel.setForeground(false);", method(tools, "onPause"))
        self.assertIn("themePanel.setForeground(true);", method(tools, "onResume"))
        self.assertIn("themeSurface.resume();", method(tools, "onResume"))
        self.assertIn("themeSurface.invalidate();", method(tools, "onPause"))
        self.assertIn("themeSurface.close();", method(tools, "onDestroy"))
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            probe = root / "SettingsThemeProbe.java"
            probe.write_text(code, encoding="utf-8")
            javac = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(javac + ["-source", "8", "-target", "8", "-Xlint:-options",
                                   "-d", root, probe, JAVA / "SettingsTheme.java", JAVA / "SquareCrop.java"],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            for mode in ("assistant_skin", "product_skin", "help_skin", "ordinary", "frame", "import", "blur", "shell", "shell_backdrop_listener", "shell_ack_remove", "shell_ack_default", "shell_observers", "roster_shell", "cancel_blur",
                         "cancel_ordinary", "cancel_stale", "default_confirm", "retain_default",
                         "forget_active", "forget_dormant", "retain_failure", "theme_disk",
                         "covered_remove", "pending_remove", "covered_replace", "pending_replace",
                         "unreadable_remove", "corrupt_remove",
                         "corrupt_replace", "orphan_remove", "orphan_failure", "album", "retire_read", "camera"):
                with self.subTest(mode=mode):
                    exercised = subprocess.run(
                        ["java", "-cp", root, "com.android.launcher3.SettingsThemeProbe", mode],
                        cwd=root, capture_output=True, text=True, timeout=30)
                    self.assertEqual(exercised.returncode, 0, exercised.stderr)
                    self.assertIn("Settings theme:", exercised.stdout)

    def test_saved_theme_is_private_and_excluded_from_backup(self):
        android = "{http://schemas.android.com/apk/res/android}"
        manifest = ET.parse(ROOT / "app/src/main/AndroidManifest.xml")
        self.assertEqual(manifest.find("application").get(android + "allowBackup"), "false")
        panel = (JAVA / "SettingsThemePanel.java").read_text(encoding="utf-8")
        store = (JAVA / "SettingsTheme.java").read_text(encoding="utf-8")
        surface = (JAVA / "SettingsThemeSurface.java").read_text(encoding="utf-8")
        tools = (JAVA / "DesktopTools.java").read_text(encoding="utf-8")
        self.assertIn("new SettingsTheme(owner.getFilesDir())", panel)
        self.assertIn('resolve("settings-theme.mmt")', store)
        self.assertIn("if (theme) {\n            getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);", tools)
        self.assertIn("Bitmap effect = loaded.custom()", surface)
        # Both exact managed roots exclude the separate app-private theme file.
        shelf = (JAVA / "LocalBackupShelf.java").read_text(encoding="utf-8")
        self.assertIn("this(privateFiles, false);", shelf)
        self.assertIn("new LocalBackupShelf(noBackupFiles, true)", shelf)
        self.assertIn('privateFiles.toPath().resolve(notesLocation ? "managed_notes_backups" : "local_backups")',
                      shelf)
        managed = (JAVA / "ManagedBackupShelf.java").read_text(encoding="utf-8")
        self.assertIn("desktop = new LocalBackupShelf(files);", managed)
        self.assertIn("notes = LocalBackupShelf.notes(noBackupFiles);", managed)
        form = (JAVA / "NewBackupForm.java").read_text(encoding="utf-8")
        self.assertIn("new LocalBackupShelf(app.getFilesDir()).saveWithNotesNameFence(app.getNoBackupFilesDir()",
                      form)
        self.assertIn("new ManagedBackupShelf(app.getFilesDir(), app.getNoBackupFilesDir())", form)
        self.assertIn("new ManagedBackupShelf(getFilesDir(), getNoBackupFilesDir())", tools)
        view = (JAVA / "BackupShelfView.java").read_text(encoding="utf-8")
        self.assertIn("new ManagedBackupShelf(owner.getFilesDir(), owner.getNoBackupFilesDir())", view)
        for name in ("WallpaperImageFormat", "DesktopSnapshot", "DesktopStore", "LocalBackupRequest", "LocalBackupShelf",
                     "DesktopWallpaperBackup", "BackupShare", "ManagedBackupCopy", "ManagedBackupShelf",
                     "ManagedBackupCreate"):
            backup = (JAVA / (name + ".java")).read_text(encoding="utf-8")
            self.assertNotRegex(backup, r"SettingsTheme|settings-theme")
        planner = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
        for name in ("ManagedNotesBackup", "ManagedNotesArchive", "NotebookArchive", "NotebookBackupStore"):
            backup = (planner / (name + ".java")).read_text(encoding="utf-8")
            self.assertNotRegex(backup, r"SettingsTheme|settings-theme")
        for locale, default, remove in (("values", "stay saved on this device", "Remove"),
                                        ("values-zh-rCN", "仍保存在此设备上", "移除")):
            strings = ET.parse(RES / locale / "settings_theme.xml").getroot()
            self.assertIn(default, strings.find("string[@name='settings_theme_default_confirm']").text)
            self.assertIn(remove, strings.find("string[@name='settings_theme_forget_confirm']").text)

    def test_editor_palette_focus_and_toolbar_apply(self):
        palette = (JAVA / "SettingsThemePalette.java").read_text(encoding="utf-8")
        template = (ROOT / "tests/analysis/ThemePaletteProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as directory:
            probe = Path(directory) / "ThemePaletteProbe.java"
            probe.write_text(template.replace("$PALETTE", "static " + palette[palette.index("final class "):]),
                             encoding="utf-8")
            run = subprocess.run(["java", str(probe)], capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("M202 palette: pass", run.stdout)

        root = ET.parse(RES / "layout/launcher_settings_shell.xml").getroot()
        android = "{http://schemas.android.com/apk/res/android}"
        apply = root.find(f"./FrameLayout/Button[@{android}id='@+id/settings_theme_toolbar_apply']")
        self.assertIsNotNone(apply)
        self.assertEqual(apply.get(android + "visibility"), "gone")
        self.assertEqual(apply.get(android + "layout_gravity"), "end|center_vertical")
        panel = (JAVA / "SettingsThemePanel.java").read_text(encoding="utf-8")
        self.assertIn("apply.setVisibility(editing ? View.VISIBLE : View.GONE)", panel)
        self.assertIn("view.hasWindowFocus() && owns(ticket)", panel)
        self.assertIn("&& !reloadIfStale()) applyCustom()", panel)
        self.assertNotIn("labelButton(R.string.settings_theme_apply", panel)

    def test_reference_palette_and_bilingual_resources(self):
        source = (JAVA / "SettingsTheme.java").read_text(encoding="utf-8")
        colors = re.search(r"COLORS = \{([^}]+)}", source)
        self.assertIsNotNone(colors)
        actual = re.findall(r"0xff([0-9a-f]{6})", colors.group(1))
        arrays = ET.parse(ROOT / "archived/decoded/res/values/arrays.xml")
        expected = [node.text.removeprefix(r"\#") for node in arrays.findall("string-array[@name='d']/item")]
        self.assertEqual(len(expected), 17)
        self.assertEqual(actual, expected)
        en, zh = [{node.get("name") for node in ET.parse(RES / locale / "settings_theme.xml").getroot()}
                  for locale in ("values", "values-zh-rCN")]
        self.assertEqual(en, zh)

    def test_legacy_cards_and_ordinary_boundary(self):
        frozen = ROOT / "archived/decoded/res"
        art = ET.parse(frozen / "layout/bh.xml").findall(".//ImageView")
        aliases = [view.get("{http://schemas.android.com/apk/res/android}src") for view in art]
        self.assertEqual(aliases, ["@drawable/a0z", "@drawable/a0y"])
        ordinary = ET.parse(RES / "values/settings_previews.xml")
        self.assertEqual(len(ordinary.find("array[@name='settings_theme_previews']")), 0)
        script = (ROOT / "app/local-classic.gradle").read_text(encoding="utf-8")
        for mode, key in (("default", "a0z"), ("custom", "a0y")):
            path = f"drawable-xxhdpi/{key}.png"
            digest = hashlib.sha256((frozen / path).read_bytes()).hexdigest()
            self.assertIn(f"'settings_preview_{mode}.png').bytes = read('res/{path}',\n        '{digest}'", script)
        self.assertIn("<item>@drawable/settings_preview_default</item>"
                      "<item>@drawable/settings_preview_custom</item>", script)

    def test_selector_ownership_and_saved_mode(self):
        source = (JAVA / "SettingsThemeChoices.java").read_text(encoding="utf-8")
        panel = (JAVA / "SettingsThemePanel.java").read_text(encoding="utf-8")
        self.assertRegex(panel, r"SettingsThemeChoices.bind\(content, saved.custom\(\), phase == Phase.READY,"
                                r"\s+this::selectDefault, this::edit\)")
        template = (ROOT / "tests/analysis/ThemeChoicesProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "ThemeChoicesProbe.java"
            probe.write_text(template.replace("$CHOICES", "static " + source[source.index("final class "):]),
                             encoding="utf-8")
            run = subprocess.run(["java", str(probe)], capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("Theme selector:", run.stdout)
