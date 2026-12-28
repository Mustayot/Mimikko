#!/usr/bin/env python3
"""Exercise the pinned Launcher3 P8 Weather sizing and new-drop allocator."""
import argparse
from pathlib import Path
import re
import sqlite3
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]
PIN = "51722a312d590cd591ae53a87dcf13c113e8407d"
SOURCES = ("LauncherAppWidgetProviderInfo.java", "widget/PendingAddWidgetInfo.java",
           "CellLayout.java", "model/WidgetsModel.java", "model/WidgetItem.java",
           "widget/WidgetCell.java", "Workspace.java", "LauncherAppWidgetInfo.java",
           "model/LoaderTask.java", "model/ModelWriter.java", "accessibility/LauncherAccessibilityDelegate.java")
WEATHER = ROOT / "app/src/main/java/org/mimikko/launcher/assistant/WeatherClock.java"


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + 6]


def verify_persisted_pending_move(stdout, database):
    # Disposable storage seam: values come from the actual active native ModelWriter branch.
    # A rejected move produced no operation, so do not issue an UPDATE for that attempt.
    rows = {}
    for line in stdout.splitlines():
        key, _, values = line.partition(" ")
        if key in ("PENDING-SEED", "PENDING-REFUSED", "PENDING-WRITE"):
            assert key not in rows
            rows[key] = tuple(map(int, values.split()))
    assert rows["PENDING-REFUSED"] == (0,)
    with sqlite3.connect(database) as sql:
        sql.execute("CREATE TABLE favorite (id INTEGER PRIMARY KEY, screen, x, y, width, height)")
        sql.execute("INSERT INTO favorite VALUES (67, ?, ?, ?, ?, ?)", rows["PENDING-SEED"])
    sql.close()
    with sqlite3.connect(database) as sql:
        before = sql.execute("SELECT screen,x,y,width,height FROM favorite WHERE id=67").fetchone()
        assert before == (41, 0, 0, 5, 1), before
        sql.execute("UPDATE favorite SET screen=?, x=?, y=?, width=?, height=? WHERE id=67",
                    rows["PENDING-WRITE"])
    sql.close()
    with sqlite3.connect(database) as sql:
        after = sql.execute("SELECT screen,x,y,width,height FROM favorite WHERE id=67").fetchone()
        assert after == (42, 0, 2, 5, 1), after
    sql.close()
    print("Disposable SQLite: refused partial row retains 41/(0,0)/5x1;"
          " valid native write reopens 42/(0,2)/5x1")


def main():
    arg = argparse.ArgumentParser(description=__doc__)
    arg.add_argument("launcher3", type=Path)
    arg.add_argument("--patch", type=Path, default=ROOT / "app/launcher3.patch")
    arg.add_argument("--clock", type=Path, default=WEATHER)
    opts = arg.parse_args()
    archive = opts.launcher3.is_file()
    with tempfile.TemporaryDirectory(prefix="mimikko-weather-span-") as work:
        root = Path(work)
        if archive:
            sys.path.insert(0, str(ROOT))
            from tools.build.prepare_home import unpack
            unpack(opts.launcher3, root)
        patched = {}
        parts = re.split(r"(?=^diff --git )", opts.patch.read_text(), flags=re.M)
        for name in SOURCES:
            native = f"src/com/android/launcher3/{name}"
            destination = root / native
            destination.parent.mkdir(parents=True, exist_ok=True)
            if not archive:
                destination.write_bytes(subprocess.check_output(
                    ["git", "-C", str(opts.launcher3), "show", f"{PIN}:{native}"]))
            sections = [part for part in parts if part.startswith(f"diff --git a/{native} ")]
            if sections:
                text, = sections
                patch = root / "current.patch"
                patch.write_text(text)
                for flags in (("--check",), (), ("-R", "--check")):
                    subprocess.run(["git", "apply", "--unidiff-zero", *flags, str(patch)], cwd=root, check=True)
            patched[name] = destination.read_text()
        controls = (ROOT / "tests/analysis/TallWeatherSpanProbe.java.in").read_text()
        clock = opts.clock.read_text()
        provider = patched["LauncherAppWidgetProviderInfo.java"]
        controls = controls.replace("$SPANS", method(provider, "public void initSpans("))
        signatures = ("private static Form providerForm(", "public static int fixedProviderSpanX(",
                      "public static boolean isHorizontalProvider(")
        registry = "\n".join(method(clock, signature) for signature in signatures)
        marker, = re.findall(r"(?m)^    public static final int HORIZONTAL_MIN_COLUMNS = \d+;", clock)
        controls = controls.replace("$EXACT_PROVIDER", marker + "\n" + registry)
        form = method(clock, "private enum Form").replace("SharedPreferences store", "Object store")
        controls = controls.replace("$FORM", form)
        pending = patched["widget/PendingAddWidgetInfo.java"]
        controls = controls.replace("$PENDING", "\n".join(method(pending, signature) for signature in (
            "public PendingAddWidgetInfo(LauncherAppWidgetProviderInfo",
            "public PendingAddWidgetInfo(WidgetItem")))
        picker_item = patched["model/WidgetItem.java"]
        controls = controls.replace("$WIDGET_ITEM", method(picker_item, "WidgetItem(LauncherAppWidgetProviderInfo"))
        widget_cell = patched["widget/WidgetCell.java"]
        post, = re.findall(r"(?m)^            setTag\((new PendingAddWidgetInfo\(item\))\);$", widget_cell)
        controls = controls.replace("$PICKER_TAG", "return " + post + ";")
        workspace = patched["Workspace.java"]
        start = workspace.index("                    if (container != LauncherSettings.Favorites.CONTAINER_HOTSEAT")
        end = workspace.index("                    mLauncher.getModelWriter().modifyItemInDatabase", start)
        controls = controls.replace("$BOUND_DROP", workspace[start:end])
        controls = controls.replace("$BOUND_RESIZE", method(workspace, "private Runnable widgetResizeAfterDrop("))
        info = patched["LauncherAppWidgetInfo.java"]
        options = [line for line in info.splitlines()
                   if "static final int OPTION_FIXED_WEATHER_FOOTPRINT =" in line
                   or "private int mPlacementOptions;" in line]
        assert len(options) == 2
        options += [method(info, signature) for signature in (
            "public void setPlacementOptions(", "public boolean hasFixedWeatherFootprint(",
            "public static boolean permitsResize(", "public void onAddToDatabase(",
        )]
        controls = controls.replace("$PLACEMENT_OPTIONS", "\n".join(options))
        cold, = re.findall(r"(?m)^\s+(appWidgetInfo.setPlacementOptions\(context, c.getInt\(optionsIndex\)\);)$",
                           patched["model/LoaderTask.java"])
        controls = controls.replace("$LOAD_OPTIONS", cold)
        delegate = patched["accessibility/LauncherAccessibilityDelegate.java"]
        assert "if (actions.isEmpty()) return false;" in method(delegate,
                    "public boolean performAction(")
        controls = controls.replace("$ACCESS_RESIZE", "\n".join(method(delegate, signature) for signature in (
            "private CellLayout ownedWidgetResizeLayout(",
            "private ArrayList<Integer> getSupportedResizeActions(",
            "@Thunk void performResizeAction(",
        )).replace("@Thunk ", ""))
        hosted = (ROOT / "app/src/main/java/com/android/launcher3/HostedWidgets.java").read_text()
        controls = controls.replace("$NATIVE_HOST", "\n".join(method(hosted, signature) for signature in (
            "private AppWidgetHostView create(", "AppWidgetHostView inflate(",
        )))
        drop = method(workspace, "private void placeDrop(")
        a = drop.index("                ItemInfo item = d.dragInfo;")
        z = drop.index("                droppedOnOriginalCell =", a)
        controls = controls.replace("$SAVED_MINIMA", drop[a:z])
        a = drop.index("                boolean foundCell = mTargetCell[0] >= 0")
        z = drop.index("                if (foundCell) {", a)
        controls = controls.replace("$APPLY_DROP_SPANS", drop[a:z])
        a = drop.index("                    mLauncher.getModelWriter().modifyItemInDatabase")
        z = drop.index(";", a) + 1
        controls = controls.replace("$WRITE_DROP", drop[a:z])
        writer = patched["model/ModelWriter.java"]
        controls = controls.replace("$NATIVE_MOVE_WRITE", "\n".join(method(writer, signature)
                    for signature in ("public void modifyItemInDatabase(", "private void submitUpdate(")))
        allocator = patched["CellLayout.java"]
        controls = controls.replace("$ALLOCATOR", "\n".join(method(allocator, signature) for signature in (
            "int[] findNearestVacantArea(", "private void lazyInitTempRectStack(",
            "private void recycleTempRects(", "private int[] findNearestArea(int pixelX",
            "private ItemConfiguration findConfigurationNoShuffle(")))
        source = patched["model/WidgetsModel.java"]
        controls = controls.replace("$PICKER_FACTORY", method(source, "private static WidgetItem forWidgetPicker("))
        start = source.index("                int minSpanX = item.fullWidthWeather")
        end = source.index(" {", source.index("                if (minSpanX", start))
        gate = source[start:end].replace("                if (", "                return !(") + ";"
        controls = controls.replace("$PICKER", gate)
        candidate = root / "TallWeatherSpanProbe.java"
        candidate.write_text(controls)
        run = subprocess.run(["java", candidate], cwd=root, stdout=subprocess.PIPE, text=True)
        print(run.stdout, end="")
        run.check_returncode()
        verify_persisted_pending_move(run.stdout, root / "pending-weather.sqlite")


if __name__ == "__main__":
    main()
