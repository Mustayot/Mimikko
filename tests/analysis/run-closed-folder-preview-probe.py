#!/usr/bin/env python3
"""Exercise the closed-folder overlay with the exact pinned Launcher3 folder sources."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
PREFIX = "src/com/android/launcher3/folder/"
OVERLAY_FILES = ("FolderIcon", "FolderIconPreviewVerifier", "PreviewBackground", "PreviewItemManager", "FolderAnimationManager")


def method(text, signature):
    start = text.index(signature)
    end = text.index("{", start) + 1
    depth = 1
    while depth:
        depth += (text[end] == "{") - (text[end] == "}")
        end += 1
    return text[start:end]


def methods(text, names):
    return "\n".join(method(text, name) for name in names)


def check_retained_consumers(native):
    folder = (native / "Folder.java").read_text(encoding="utf-8")
    grid = (native / "FolderPagedView.java").read_text(encoding="utf-8")
    animator = (native / "FolderAnimationManager.java").read_text(encoding="utf-8")
    assert "textView.setOnClickListener(mFolder);" in grid
    assert "mLauncher.onClick(v);" in method(folder, "public void onClick(View v)")
    assert "getItemsInReadingOrder()" in method(folder, "public List<BubbleTextView> getItemsOnPage")
    restore = method(folder, "public void onDropCompleted(final View target")
    # Keep the real failed-drag return path ahead of the existing batch rank write.
    stages = [restore.index(call) for call in ("views.add(info.rank, icon);",
              "mContent.arrangeChildren(views, views.size());", "mFolderIcon.onDrop(d);",
              "updateItemLocationsInDatabaseBatch();")]
    assert stages == sorted(stages)
    anim = method(animator, "private void addPreviewItemAnimators")
    for call in ("getPreviewItemsOnPage(", "rule.scaleForItem(", "rule.computePreviewItemDrawingParams("):
        assert call in anim


def run():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path, help="unmodified pinned Launcher3 source root")
    args = parser.parse_args()
    native = args.launcher3.resolve() / PREFIX
    check_retained_consumers(native)
    workspace_source = args.launcher3.resolve() / "src/com/android/launcher3/Workspace.java"
    launcher_source = workspace_source.with_name("Launcher.java")
    native_add = method(launcher_source.read_text(encoding="utf-8"), "FolderIcon addFolder(")
    assert native_add.index("mWorkspace.addInScreen(newFolder, folderInfo)") < native_add.index(
        "parent.getShortcutsAndWidgets().measureChild(newFolder)")
    patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
    sections = re.split(r"(?=^diff --git )", patch, flags=re.M)
    wanted = {PREFIX + name + ".java" for name in OVERLAY_FILES} | {"src/com/android/launcher3/Workspace.java"}

    with tempfile.TemporaryDirectory(prefix="closed-folder-preview-") as tmp:
        work = Path(tmp)
        for name in OVERLAY_FILES:
            path = work / PREFIX / (name + ".java")
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes((native / path.name).read_bytes())
        workspace = work / "src/com/android/launcher3/Workspace.java"
        workspace.write_bytes(workspace_source.read_bytes())
        targeted = "".join(section for section in sections if section
                           and section.splitlines()[0].split(" b/")[-1] in wanted)
        (work / "preview.patch").write_text(targeted, encoding="utf-8")
        subprocess.run(["git", "apply", "--unidiff-zero", "--ignore-space-change", "preview.patch"],
                       cwd=work, check=True)
        sources = {name: (work / PREFIX / (name + ".java")).read_text(encoding="utf-8")
                   for name in OVERLAY_FILES}
        icon = sources["FolderIcon"]
        background = sources["PreviewBackground"]
        manager = sources["PreviewItemManager"]
        animator = sources["FolderAnimationManager"]
        start = animator.index("        final int finalColor =")
        stop = animator.index("        mFolderBackground.setColor", start)
        colors = animator[start:stop]
        radius_start = animator.find("        final boolean classic =")
        if radius_start < 0:  # Also run the regression against the unchanged baseline.
            radius_start = animator.index("        float initialRadius =")
        radius_end = animator.index("\n", animator.index(";", animator.index("float finalRadius", radius_start)))
        radii = animator[radius_start:radius_end]
        reset_start = animator.index("        PropertyResetListener colorResetListener =")
        reset_stop = animator.index("        for (BubbleTextView icon", reset_start)
        reset = animator[reset_start:reset_stop]
        # The real native provider interpolates those two exact endpoints, in reverse on close.
        driver = method(animator, "public AnimatorSet getAnimator()")
        assert "outlineProvider.createRevealAnimator(mFolder, !mIsOpening)" in driver
        native_outline = native.parent / "anim/RoundedRectRevealOutlineProvider.java"
        outline = method(native_outline.read_text(encoding="utf-8"), "public void setProgress(float progress)")
        corner_accessor = ("float getScaledClassicCornerRadius()",) if (
            "float getScaledClassicCornerRadius()" in background) else ()
        interface = method(icon, "interface PreviewLayoutRule")
        cap = re.search(r"public static final int NUM_ITEMS_IN_PREVIEW =.+?;", icon, re.S).group()
        fixture = Path(__file__).with_name("ClosedFolderPreviewProbe.java.in").read_text(encoding="utf-8")
        nested_click = method((native / "Folder.java").read_text(encoding="utf-8"), "public void onClick(View v)")
        sizing = (ROOT / "app/src/main/java/com/android/launcher3/ClassicFolderIconSizing.java").read_text(encoding="utf-8")
        workspace = workspace.read_text(encoding="utf-8")
        assert "mFolderCreationMeasure = null;" in method(workspace, "private void resetClassicFolderHover(")
        assert "mClassicFolderDrag = dragObject;" in method(workspace, "public void onDragStart(")
        assert "resetClassicFolderHover(true);" in method(
            workspace, "protected void onDetachedFromWindow()")
        assert "mWorkspace.removeAllWorkspaceScreens();" in method(
            launcher_source.read_text(encoding="utf-8"), "public void startBinding(")
        inflate = method(icon, "private static FolderIcon inflateIcon(")
        assert ".inflate(resId, parent, false)" in inflate and "FolderInfo" not in inflate
        factory = method(icon, "public static FolderIcon creationMeasure(")
        assert "inflateIcon(R.layout.folder_icon" in factory and "fromXml(" not in factory
        fixture = (fixture.replace("$HOVER_LISTENER", method(workspace, "class FolderCreationAlarmListener"))
                   .replace("$HOVER_FLOW", methods(workspace, (
                       "void setCurrentDropOverCell(", "void setDragMode(", "private void cleanupFolderCreation(",
                       "private void manageFolderFeedback(", "public void onDragExit(",
                       "void setCurrentDropLayout(", "public void removeAllWorkspaceScreens(",
                       "private void resetClassicFolderHover(", "private void retireClassicFolderHover(",
                       "public void onDragEnd(", "public void onChildViewRemoved(",
                   )))
                   .replace("$CREATE_USER_FOLDER", method(workspace, "boolean createUserFolderIfNecessary("))
                   .replace("$FOLDER_CLICK", nested_click).replace("$ICON_CAP", cap)
                   .replace("$SIZE_HELPER", method(sizing, "public static int preview("))
                   .replace("$ANIMATOR_COLORS", colors)
                   .replace("$ANIMATOR_RADII", radii)
                   .replace("$ANIMATOR_LABEL_RESET", reset)
                   .replace("$NATIVE_OUTLINE_PROGRESS", outline)
                   .replace("$RULE_INTERFACE", interface)
                   .replace("$ICON_METHODS", methods(icon, (
                       "private void init()", "protected void onMeasure(", "int classicPreviewSize(",
                       "private static FolderIcon inflateIcon(", "public static FolderIcon creationMeasure(",
                       "public void setupCreationPreview(",
                       "public void setTextVisible(", "public boolean getTextVisible()",
                       "public void setFolderBackground(", "public Drawable prepareCreateAnimation(",
                       "protected void dispatchDraw(Canvas canvas)",
                       "public List<BubbleTextView> getPreviewItems()",
                       "public List<BubbleTextView> getPreviewItemsOnPage", "private float getLocalCenterForIndex",
                       "private void onDrop(final ShortcutInfo", "public void onFolderClose(int currentPage)"
                   )))
                   .replace("$BACKGROUND_METHODS", methods(background, (
                        "public void setup(Launcher", "    void setup(Launcher",
                        "int getRadius()", "int getScaledRadius()",
                        "int getOffsetX()", "int getOffsetY()", "public int getBgColor()", "public int getBackgroundAlpha()",
                        "public void drawBackground(Canvas", "public void drawBackgroundStroke", "public void drawLeaveBehind",
                        "private void drawPreviewShape", *corner_accessor,
                        "private float classicCorner", "public Path getClipPath()"
                   )))
                   .replace("$MANAGER_METHODS", methods(manager, (
                        "public void hidePreviewItem", "PreviewItemDrawingParams computePreviewItemDrawingParams",
                        "void buildParamsForPage", "void onFolderClose(", "void updateItemDrawingParams",
                        "Drawable prepareCreateAnimation(",
                        "private void computePreviewDrawingParams", "private PreviewItemDrawingParams getFinalIconParams"
                   ))))
        compiled = work / "compiled"
        compiled.mkdir()
        files = {
            PREFIX + "ClosedFolderPreviewProbe.java": fixture,
            PREFIX + "FolderIconPreviewVerifier.java": sources["FolderIconPreviewVerifier"],
            PREFIX + "ClassicFolderPreviewLayoutRule.java": (
                ROOT / "app/src/main/java/com/android/launcher3/folder/ClassicFolderPreviewLayoutRule.java"
            ).read_text(encoding="utf-8"),
            "src/com/android/launcher3/config/FeatureFlags.java": """
                package com.android.launcher3.config;
                public final class FeatureFlags {
                    public static boolean LAUNCHER3_LEGACY_FOLDER_ICON;
                    public static boolean LAUNCHER3_NEW_FOLDER_ANIMATION = true;
                }""",
            "src/com/android/launcher3/FolderInfo.java": """
                package com.android.launcher3;
                public final class FolderInfo {
                    public final java.util.List<Object> contents = new java.util.ArrayList<>();
                }""",
            "src/com/android/launcher3/InvariantDeviceProfile.java": """
                package com.android.launcher3;
                public final class InvariantDeviceProfile { public int numFolderRows = 3, numFolderColumns = 3; }
                """,
        }
        for name in ("Alarm", "OnAlarmListener"):
            source = (workspace_source.parent / (name + ".java")).read_text(encoding="utf-8")
            files[PREFIX + name + ".java"] = source.replace(
                "package com.android.launcher3;", "package com.android.launcher3.folder;")
        files["src/android/os/Handler.java"] = """
            package android.os;
            public final class Handler {
                private static final java.util.ArrayDeque<Runnable> queue = new java.util.ArrayDeque<>();
                public void postDelayed(Runnable task, long delay) {
                    if (delay != 0) throw new AssertionError("expected the native zero-delay alarm");
                    queue.add(task);
                }
                public void removeCallbacks(Runnable task) { queue.remove(task); }
                public static void dispatch() { while (!queue.isEmpty()) queue.remove().run(); }
            }"""
        files["src/android/os/SystemClock.java"] = """
            package android.os;
            public final class SystemClock { public static long uptimeMillis() { return 1; } }"""
        for name, text in files.items():
            path = work / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text, encoding="utf-8")
        res = (ROOT / "app/src/main/res/values/classic_closed_folder_preview.xml").read_text(encoding="utf-8")
        dims = dict(re.findall(r'<dimen name="classic_closed_folder_(\w+)">(\d+)dp</dimen>', res))
        assert dims == {"inset": "5", "gap": "1", "corner": "13"}
        assert '<color name="classic_open_folder_surface">#33ffffff</color>' in res
        open_background = (ROOT / "app/src/main/res/drawable/classic_open_folder_background.xml").read_text(
            encoding="utf-8")
        assert 'android:color="@color/classic_open_folder_surface"' in open_background
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8",
                        "-target", "8", "-Xlint:-options", "-d", str(compiled),
                        *(str(work / name) for name in files)], check=True)
        command = ["java", "-cp", str(compiled), "com.android.launcher3.folder.ClosedFolderPreviewProbe"]
        subprocess.run(command, check=True)
        subprocess.run([*command, "legacy"], check=True)


if __name__ == "__main__":
    run()
