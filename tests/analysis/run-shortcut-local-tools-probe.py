#!/usr/bin/env python3
"""Compile production P6 pool and local launch wiring against isolated JVM doubles."""
from pathlib import Path
import re
import subprocess
import tempfile
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"


def method(source, signature):
    begin = source.index("    " + signature)
    return source[begin:source.index("\n    }", begin) + len("\n    }")]


def run():
    pool = (APP / "HomeShortcutPool.java").read_text()
    broadcast = (APP / "ShortcutBroadcast.java").read_text()
    broadcast = broadcast[broadcast.index("final class ShortcutBroadcast"):]
    menu = (APP / "HomeMenuDialog.java").read_text()
    old = (APP / "HomeOldQuickMenu.java").read_text()
    # Keep the actual saved rows, exchange, launch, labels and resolver. Omit Android row rendering.
    old = (old[old.index("final class HomeOldQuickMenu"):old.index("    BaseAdapter previewRows()")]
           + old[old.index("    private Slots state()"):])
    assert "Row<AppInfo> current = oldSlots.get(slot.index);" in menu
    assert "if (oldMenu.launch(view, current)) dismiss();" in menu
    desktop = (APP / "DesktopTools.java").read_text()
    workspace = (APP / "WorkspaceMenu.java").read_text()
    assert workspace.count("this::openAssistantShortcut, this::openWallpaperShortcut);") == 2
    wallpaper = (APP / "WallpaperSlotsActivity.java").read_text()
    assert "WallpaperSlotsActivity.open(home);" in method(
        workspace, "private boolean openWallpaperShortcut(View source, BooleanSupplier stillPinned)")
    adapter = (ROOT / "app/src/main/java/org/mimikko/launcher/assistant/MyAssistantWorkspaceEntry.java").read_text()
    adapter = "static " + adapter[adapter.index("final class MyAssistantWorkspaceEntry"):]
    handoff = "\n".join(method(workspace, signature) for signature in (
        "private boolean openAssistantShortcut(View source, BooleanSupplier stillPinned)",
        "private boolean openWallpaperShortcut(View source, BooleanSupplier stillPinned)",
        "private boolean requestShortcut(View source, BooleanSupplier stillPinned, Predicate<View> open)",
        "private boolean requestOnWorkspace(View page, BooleanSupplier action)",
        "private void cancelWorkspaceAction()",
        "void closeBottomPanel()",
        "private View currentWorkspacePage()",
    ))
    planner = (ROOT / "app/src/main/java/org/mimikko/launcher/planner/PlannerActivity.java").read_text()
    roster = re.search(r'private static final String DUTY_ROSTER = "[a-z_]+";', planner)
    assert roster and "roster = getIntent().getBooleanExtra(DUTY_ROSTER, false);" in planner
    assert "if (roster) {" in planner
    tint = re.search(r'private static final String HOME_TINT = "[a-z_]+";', desktop)
    assert tint and "boolean tint = getIntent().getBooleanExtra(HOME_TINT, false);" in desktop
    assert re.search(r"if \(tint\) \{\s*tintPanel = new HomeTintSettings\(this, body\);\s*return;", desktop)
    manifest = ET.parse(ROOT / "app/src/main/AndroidManifest.xml")
    attr = "{http://schemas.android.com/apk/res/android}"
    panel = next(node for node in manifest.findall("./application/activity")
                 if node.attrib[attr + "name"].endswith(".DesktopTools"))
    assert panel.attrib[attr + "exported"] == "false"
    proper = pool[pool.index("final class HomeShortcutPool"):]
    launch = method(menu, "private void openItem(View view, int index)")
    labels = ("roster_title", "tint_title", "launcher_settings_title", "shortcut_pool_target",
              "shortcut_pool_add_choice", "shortcut_pool_replace_choice", "tool_unavailable",
              "service_grid_bangumi", "shortcut_pool_today_bangumi", "shortcut_pool_broadcast", "plan_title", "desktop_tools", "service_grid_mine", "service_grid_schedule",
              "desktop_old_menu_system", "service_grid_wallpaper", "desktop_old_menu_empty_slot",
              "service_grid_blocked", "shortcut_pool_wallpaper", "desktop_old_menu_wallpaper")
    shapes = ("ic_menu_agenda", "ic_menu_view", "ic_menu_preferences", "sym_def_app_icon",
              "ic_menu_myplaces", "ic_menu_slideshow", "ic_menu_gallery", "ic_media_play")
    constants = lambda names: "".join(f"static final int {name}={i};" for i, name in enumerate(names))
    resources = ("static class R{static class string{" + constants(labels)
                 + "}} static class android{static class R{static class drawable{" + constants(shapes) + "}}}")
    launcher = (Path(__file__).with_name("ShortcutLocalToolsProbe.java.in").read_text()
                .replace("$HOME_TINT", tint[0])
                .replace("$EYE", method(desktop, "public static void openEyeComfort(Context context)"))
                .replace("$ROSTER_EXTRA", roster[0])
                .replace("$ROSTER", method(planner, "public static void openRoster(Context context)"))
                .replace("$WP_OPEN", method(wallpaper, "public static void open(Context context)"))
                .replace("$WP_BACK", method(wallpaper, "@Override public void onBackPressed()").replace("@Override ", ""))
                .replace("$R", resources)
                .replace("$OLD", "static " + old)
                .replace("$POOL", "static " + proper)
                .replace("$BROADCAST", "static " + broadcast)
                .replace("$ON_CLICK", launch)
                .replace("$ACCEPTS_ENTRY", method(menu, "private boolean acceptsNewEntry(View view)"))
                .replace("$WORKSPACE_HANDOFF", handoff)
                .replace("$WORKSPACE_ADAPTER", adapter))
    with tempfile.TemporaryDirectory(prefix="mimikko-p6-local-") as folder:
        probe = Path(folder, "ShortcutLocalToolsProbe.java")
        probe.write_text(launcher)
        inputs = [APP / (name + ".java") for name in
                  ("ShortcutDraft", "ShortcutProjection", "ShortcutPresets", "ShortcutSelection",
                   "OldQuickMenu", "OldQuickMenuCatalog")]
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                        *map(str, inputs), str(probe)], check=True)
        subprocess.run(["java", "-cp", folder, "com.android.launcher3.ShortcutLocalToolsProbe"], check=True)


if __name__ == "__main__":
    run()
