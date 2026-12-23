#!/usr/bin/env python3
"""Reproduce the existing native boundaries that prevent safe topology activation."""
import argparse
from pathlib import Path
import re
import sqlite3
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java"
PACKAGE = JAVA / "com/android/launcher3"


def method(source, signature):
    match = re.search(r"^([ ]+)" + re.escape(signature), source, re.M)
    if match is None:
        raise ValueError("Required generated method missing: " + signature)
    closing = "\n" + match[1] + "}"
    return source[match.start():source.index(closing, match.end()) + len(closing)]


def backup_probe():
    desktop = (PACKAGE / "DesktopStore.java").read_text(encoding="utf-8")
    typed_adapter = "private Preview scanInside(int sections)" in desktop
    scan = method(desktop, "private Preview scanInside(int sections)"
                  if typed_adapter else "Preview scan(int sections)")
    restore = method(desktop, "private void movePins(")
    # Use the persisted rank query as written, not a projection that silently omits the role.
    query = re.search(r'db\.rawQuery\("([^"]+)"', scan).group(1)
    assert "int page = dock ? DesktopSnapshot.DOCK : pages.indexOf(c.getLong(3));" in scan
    if typed_adapter:
        assert "pages = topology.ordinaryPages;" in scan
        assert "c.getLong(3) == topology.rolePage" in scan
        assert "if (now.topology != null)" in restore and "item.page == now.topology.rolePage" in restore
        assert "DesktopLayout.plan(desired, occupied, now.matches,\n                now.pages" in restore
    else:
        assert "DesktopLayout.plan(desired, workspace.readItems(), now.matches,\n                now.pages" in restore
    with tempfile.TemporaryDirectory(prefix="mimikko-topology-ordinals-") as directory:
        with sqlite3.connect(Path(directory) / "workspace.db") as db:
            db.executescript("""
                CREATE TABLE workspaceScreens (_id INTEGER PRIMARY KEY, screenRank INTEGER);
                INSERT INTO workspaceScreens VALUES (0,0), (7,1), (5,2);
            """)

            def ordinal_map():
                return [0, *(row[0] for row in db.execute(query))]

            legacy = ordinal_map()
            assert legacy == [0, 7, 5]
            saved = legacy.index(7)
            db.executescript("""
                UPDATE workspaceScreens SET screenRank=screenRank+1;
                INSERT INTO workspaceScreens VALUES (1000,0);
            """)
            after = ordinal_map()
            assert after == [0, 1000, 7, 5] and after[saved] == 1000
            assert [screen for screen in after if screen != 1000] == legacy
    print("CONTROL: raw Legacy DesktopStore rank query maps old ordinary ordinal to 1000"
          " without the typed adapter; the actual adapter is separately exercised on SQLite")


def main(native):
    launcher = (native / "Launcher.java").read_text(encoding="utf-8")
    loader = (native / "model/LoaderTask.java").read_text(encoding="utf-8")
    results = (native / "model/LoaderResults.java").read_text(encoding="utf-8")
    provider = (native / "LauncherProvider.java").read_text(encoding="utf-8")
    workspace = (native / "Workspace.java").read_text(encoding="utf-8")
    widget = (PACKAGE / "HostedWidgets.java").read_text(encoding="utf-8")
    flags = (native / "config/BaseFlags.java").read_text(encoding="utf-8")
    assert "boolean QSB_ON_FIRST_SCREEN = true;" in flags
    prune = loader.split("            // Remove any empty screens\n", 1)[1].split("\n        }", 1)[0]
    assert "HomePages.reconcileScreens(" in prune and "updateWorkspaceScreenOrderFromLoader(" in prune
    # Confirm the exact filter is invoked for both item types before the UI bind.
    assert "filterCurrentWorkspaceItems(currentScreenId, workspaceItems," in results
    assert "filterCurrentWorkspaceItems(currentScreenId, appWidgets," in results
    assert "callbacks.bindScreens(orderedScreenIds, bindPage.revealScreenId, topology);" in results
    assert "orderedScreenIds.addAll(mBgDataModel.workspaceScreens);" in results
    assert "available, vacant(args), localClock" in method(widget, "private void advance(")
    assert 'LauncherSettings.Settings.METHOD_NEW_SCREEN_ID)' in method(workspace, "public long commitExtraEmptyScreen()")
    # Without an earlier ownership fence the late shortcut code may pick a different physical owner.
    assert "ensurePendingDropLayoutExists(requestArgs.screenId)" in method(launcher, "private void handleActivityResult(")
    template = Path(__file__).with_name("CompanionTopologyBoundaryProbe.java.in").read_text(encoding="utf-8")
    for token, body in (
        ("$LOADER_PRUNE", prune),
        ("$LOADER_FILTER", method(results, "private <T extends ItemInfo> void filterCurrentWorkspaceItems(")),
        ("$BINDERS", "\n\n".join(method(launcher, sig) for sig in (
            "public void bindScreens(ArrayList<Long> orderedScreenIds, long revealScreenId)",
            "public void bindScreens(ArrayList<Long> orderedScreenIds, long revealScreenId,\n"
            "            CompanionTopologyRuntime.Binding topology)",
            "private void bindAddScreens(ArrayList<Long> orderedScreenIds)",
            "private long ensurePendingDropLayoutExists(long screenId)",
        ))),
        ("$ALLOCATOR", "\n".join(method(provider, sig) for sig in (
            "public synchronized long generateNewScreenId()", "synchronized Object beginCompanionScreenReservation()",
            "synchronized void finishCompanionScreenReservation(",
        ))),
        ("$VACANT", method(widget, "private boolean vacant(ItemInfo item)")),
    ):
        assert template.count(token) == 1
        template = template.replace(token, body)
    with tempfile.TemporaryDirectory(prefix="mimikko-native-topology-boundaries-") as directory:
        work = Path(directory)
        test = work / "CompanionTopologyBoundaryProbe.java"
        test.write_text(template, encoding="utf-8")
        prefs = work / "SharedPreferences.java"
        prefs.write_text("""package android.content;
public interface SharedPreferences {
    long getLong(String key, long fallback);
    Editor edit();
    interface Editor { Editor putLong(String key, long value); Editor remove(String key); void apply(); }
}
""", encoding="utf-8")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                        "-d", str(work), str(test), str(prefs),
                        *(str(JAVA / path) for path in (
                            "org/mimikko/launcher/companion/HomePages.java",
                            "org/mimikko/launcher/HomePageChoice.java",
                            "com/android/launcher3/WidgetDrop.java",
                            "com/android/launcher3/CompanionPageTopology.java",
                            "com/android/launcher3/CompanionWorkspaceProjection.java",
                            "com/android/launcher3/CompanionScreenReservation.java",
                            "com/android/launcher3/CompanionPendingDestination.java",
                        ))], check=True)
        subprocess.run(["java", "-cp", str(work), "com.android.launcher3.CompanionTopologyBoundaryProbe"],
                       check=True)
    backup_probe()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path, help="materialized and pin-verified src/com/android/launcher3")
    main(parser.parse_args().launcher3)
