#!/usr/bin/env python3
"""Run the actual Workspace's deferred pending drop handoff with synchronous host peers."""
import argparse
from pathlib import Path
import subprocess
import tempfile


def main(native):
    source = (native / "Workspace.java").read_text(encoding="utf-8")
    start = source.index("            Runnable onAnimationCompleteRunnable =",
                         source.index("    private void onDropExternal("))
    arm = source[start:source.index("            boolean isWidget", start)]
    before = ""
    if "    private Runnable armPendingExternalDrop(" in source:
        begin = source.index("    private Runnable armPendingExternalDrop(")
        before = source[begin:source.index("    public Bitmap createWidgetBitmap(", begin)]
    start = source.index("    public void removeAllWorkspaceScreens(")
    rebind = source[start:source.index("    public void insertNewWorkspaceScreenBeforeEmptyScreen(", start)]
    template = r"""
public final class PendingDropHandoffProbe {
    static final int DESKTOP = -100;
    static class LauncherSettings {
        static class Favorites { static final int CONTAINER_DESKTOP = DESKTOP; }
    }
    static class CellLayout {
        Object parent;
        boolean attached = true;
        boolean vacant = true;
        Object getParent() { return parent; }
        boolean isAttachedToWindow() { return attached; }
        boolean isRegionVacant(int x, int y, int w, int h) { return vacant; }
    }
    static class View { Object getParent() { return null; } }
    static class ViewGroup { void removeView(View ignored) {} }
    static class R { static class id { static final int search_container_workspace = 1; } }
    static class ItemInfo { int spanX = 1, spanY = 2; }
    static class PendingAddItemInfo extends ItemInfo {}
    static class PendingAddWidgetInfo extends PendingAddItemInfo {
        boolean localBoard;
    }
    static class ClassicBoardWidget {
        static boolean isBoardDrag(PendingAddWidgetInfo pending) { return pending.localBoard; }
        // The exact geometry/profile/missing-screen adapter is separately exercised in its host test.
        static boolean ownsDrop(Launcher launcher, PendingAddWidgetInfo pending, long screen,
                CellLayout page, int[] cell, int width, int height) {
            return screen >= 0 && page.attached && page.vacant && !launcher.boardRetired
                    && cell[0] == 0 && width == 4 && height == 1;
        }
    }
    static class CompanionTopologyRuntime {
        static class Binding {
            boolean live = true;
            long destination = 91;
            boolean active() { return live; }
            boolean canBindScreen(long id) { return active() && id == destination; }
        }
    }
    static class Launcher {
        static final int EXIT_SPRINGLOADED_MODE_SHORT_TIMEOUT = 0;
        int opened, local, x, y, w, h, exit;
        long screen;
        boolean closing, loading, locked, boardRetired;
        Object waiting;
        CompanionTopologyRuntime.Binding topology;
        boolean isFinishing() { return closing; }
        boolean isDestroyed() { return closing; }
        boolean isWorkspaceLoading() { return loading; }
        boolean isWorkspaceLocked() { return loading || locked || waiting != null; }
        CompanionTopologyRuntime.Binding companionBindOwner() { return topology; }
        void exitSpringLoadedDragModeDelayed(boolean success, int delay, Object after) { exit++; }
        void addPendingItem(PendingAddItemInfo info, long container, long screen, int[] cell,
                int w, int h) {
            opened++;
            if (info instanceof PendingAddWidgetInfo && ((PendingAddWidgetInfo) info).localBoard) {
                local++;
            } else {
                waiting = info; // Opening a stale system stage would replace the active receipt.
            }
            this.screen = screen;
            this.x = cell[0]; this.y = cell[1]; this.w = w; this.h = h;
        }
    }
    final Launcher mLauncher = new Launcher();
    int[] mTargetCell = {1, 2};
    int deferred;
    boolean isAttachedToWindow() { return true; }
    void deferRemoveExtraEmptyScreen() { deferred++; }
    CellLayout page = new CellLayout();
    long pageId = 91;
    Runnable mPendingExternalDrop;
    final java.util.ArrayList<Long> mScreenOrder = new java.util.ArrayList<>();
    final java.util.HashMap<Long, CellLayout> mWorkspaceScreens = new java.util.HashMap<>();
    Runnable duringClear;
    void retireWidgetResizeHandoff() {}
    void resetClassicFolderHover(boolean retire) {}
    void disableLayoutTransitions() {}
    boolean hasCustomContent() { return false; }
    void removeCustomContentPage() {}
    View findViewById(int index) { return null; }
    void removeAllViews() {
        page.attached = false;
        page.parent = null;
        if (duringClear != null) duringClear.run();
    }
    void bindAndInitFirstWorkspaceScreen(View qsb) {
        page = new CellLayout();
        page.parent = this;
    }
    void enableLayoutTransitions() {}
    @PASTE_REBIND@
    CellLayout getScreenWithId(long id) { return id == pageId ? page : null; }
    @PASTE_HELPERS@
    Runnable arm(final PendingAddItemInfo pendingInfo, final long container, final long screenId,
            final CellLayout cellLayout) {
        final ItemInfo item = pendingInfo;
@PASTE_ARM@
        return onAnimationCompleteRunnable;
    }
    static void check(boolean condition, String msg) {
        if (!condition) throw new AssertionError(msg);
    }
    static PendingDropHandoffProbe workspace(boolean typed) {
        PendingDropHandoffProbe work = new PendingDropHandoffProbe();
        work.page.parent = work;
        if (typed) work.mLauncher.topology = new CompanionTopologyRuntime.Binding();
        return work;
    }
    private static void ordinaryRebind(boolean during) {
        PendingDropHandoffProbe home = workspace(false);
        home.pageId = 1000; // A legacy ordinary page that may have the same ID after reload.
        CellLayout old = home.page;
        Runnable late = home.arm(new PendingAddItemInfo(), DESKTOP, home.pageId, old);
        home.mLauncher.loading = true;
        if (during) home.duringClear = late;
        home.removeAllWorkspaceScreens();
        home.mLauncher.loading = false;
        if (!during) late.run();
        check(old != home.page && !old.attached && home.mLauncher.opened == 0
                && home.mLauncher.exit == 0 && home.deferred == 0,
                during ? "ordinary callback during rebind must not start shortcut"
                        : "ordinary callback after same-ID rebind must stay retired");
        Runnable now = home.arm(new PendingAddItemInfo(), DESKTOP, home.pageId, home.page);
        now.run();
        check(home.mLauncher.opened == 1 && home.mLauncher.screen == 1000,
                "ordinary drop on the current rebound layout still reaches its original screen");
    }

    private static void newerWait(boolean loading, boolean typed) {
        PendingDropHandoffProbe home = workspace(typed);
        Runnable late = home.arm(new PendingAddItemInfo(), DESKTOP, home.pageId, home.page);
        Object newer = loading ? null : new Object();
        home.mLauncher.waiting = newer;
        home.mLauncher.loading = loading;
        late.run();
        check(home.mLauncher.opened == 0 && home.mLauncher.waiting == newer
                && home.mLauncher.exit == 0 && home.deferred == 0,
                "loading or a newer wait must silently retire older consent for "
                        + (typed ? "typed" : "legacy"));
    }

    private static void localBoard(String variant) {
        PendingDropHandoffProbe home = workspace(false);
        PendingAddWidgetInfo board = new PendingAddWidgetInfo();
        board.localBoard = true;
        board.spanX = 4;
        board.spanY = 1;
        home.mTargetCell = new int[] {0, 2};
        Runnable drop = home.arm(board, variant.equals("board-dock") ? -101 : DESKTOP,
                home.pageId, home.page);
        if (variant.equals("board-stale")) home.mLauncher.boardRetired = true;
        if (variant.equals("board-covered")) home.page.vacant = false;
        if (variant.equals("board-deleted")) home.page.attached = false;
        drop.run();
        drop.run();
        check(home.deferred == 0 && home.mLauncher.waiting == null,
                "a local Board never starts a system widget stage or its prune hold");
        int expected = variant.equals("board-valid") ? 1 : 0;
        check(home.mLauncher.opened == expected && home.mLauncher.local == expected,
                "only an exact local Board target hands off once: " + variant);
    }

    public static void main(String[] args) {
        if (args.length > 0) {
            if (args[0].startsWith("board-")) {
                localBoard(args[0]);
                return;
            }
            switch (args[0]) {
                case "during-rebind": ordinaryRebind(true); return;
                case "after-rebind": ordinaryRebind(false); return;
                case "legacy-newer-wait": newerWait(false, false); return;
                case "typed-newer-wait": newerWait(false, true); return;
                case "legacy-loading": newerWait(true, false); return;
                default: throw new AssertionError(args[0]);
            }
        }
        // Ordinary DragController.endDrag clears its driver before DragLayer's final callback.
        // A later drag can reuse the target array, and a canceled Animator invokes onAnimationEnd.
        PendingDropHandoffProbe ordinary = workspace(false);
        PendingAddItemInfo widget = new PendingAddWidgetInfo();
        Runnable first = ordinary.arm(widget, DESKTOP, ordinary.pageId, ordinary.page);
        ordinary.mTargetCell[0] = 3;
        ordinary.mTargetCell[1] = 0;
        widget.spanX = 2;
        widget.spanY = 1;
        first.run();
        check(ordinary.mLauncher.opened == 1 && ordinary.mLauncher.x == 1
                && ordinary.mLauncher.y == 2 && ordinary.mLauncher.w == 1 && ordinary.mLauncher.h == 2,
                "pending handoff must keep the accepted cell/span after hover state is reused");
        first.run();
        check(ordinary.mLauncher.opened == 1 && ordinary.deferred == 1,
                "duplicate animation completion must not open another system stage");

        PendingDropHandoffProbe typed = workspace(true);
        Runnable current = typed.arm(new PendingAddWidgetInfo(), DESKTOP, typed.pageId, typed.page);
        current.run();
        check(typed.mLauncher.opened == 1 && typed.mLauncher.screen == 91, "valid typed drop");
        PendingDropHandoffProbe stale = workspace(true);
        Runnable displaced = stale.arm(new PendingAddWidgetInfo(), DESKTOP, stale.pageId, stale.page);
        stale.mLauncher.topology = new CompanionTopologyRuntime.Binding();
        displaced.run();
        check(stale.mLauncher.opened == 0 && stale.deferred == 0,
                "a different bind ticket must not acquire the system prompt");
        PendingDropHandoffProbe vanished = workspace(true);
        Runnable gone = vanished.arm(new PendingAddWidgetInfo(), DESKTOP, vanished.pageId, vanished.page);
        vanished.page.attached = false;
        gone.run();
        check(vanished.mLauncher.opened == 0 && vanished.deferred == 0,
                "a retired layout cannot begin a pending drop");
        PendingDropHandoffProbe occupied = workspace(true);
        Runnable stillFull = occupied.arm(new PendingAddWidgetInfo(), DESKTOP, occupied.pageId, occupied.page);
        occupied.page.vacant = false;
        stillFull.run();
        check(occupied.mLauncher.opened == 0 && occupied.deferred == 0,
                "a full or newly occupied widget target cannot launch consent");
        PendingDropHandoffProbe obsolete = workspace(false);
        Runnable canceled = obsolete.arm(new PendingAddWidgetInfo(), DESKTOP, obsolete.pageId, obsolete.page);
        obsolete.mTargetCell = new int[] {0, 0};
        Runnable replacement = obsolete.arm(new PendingAddWidgetInfo(), DESKTOP, obsolete.pageId, obsolete.page);
        canceled.run();
        replacement.run();
        check(obsolete.mLauncher.opened == 1 && obsolete.mLauncher.x == 0,
                "only the last accepted animation may launch a pending stage");

        PendingDropHandoffProbe newlyTyped = workspace(false);
        Runnable preMigration = newlyTyped.arm(new PendingAddWidgetInfo(),
                DESKTOP, newlyTyped.pageId, newlyTyped.page);
        newlyTyped.mLauncher.topology = new CompanionTopologyRuntime.Binding();
        preMigration.run();
        check(newlyTyped.mLauncher.opened == 0, "legacy animation cannot acquire newly typed authority");
        PendingDropHandoffProbe locked = workspace(true);
        Runnable newStage = locked.arm(new PendingAddWidgetInfo(), DESKTOP, locked.pageId, locked.page);
        locked.mLauncher.locked = true;
        newStage.run();
        check(locked.mLauncher.opened == 0, "a pending system stage cannot be replaced by animation end");
        PendingDropHandoffProbe uncommitted = workspace(true);
        uncommitted.pageId = 92; // Local extra page promotion, not part of the bound snapshot.
        Runnable overflow = uncommitted.arm(new PendingAddWidgetInfo(), DESKTOP, 92, uncommitted.page);
        overflow.run();
        check(uncommitted.mLauncher.opened == 0 && uncommitted.deferred == 0,
                "unknown typed overflow must not create a premature external request");
        PendingDropHandoffProbe legacyNew = workspace(false);
        legacyNew.pageId = 1000;
        Runnable legacyOverflow = legacyNew.arm(new PendingAddWidgetInfo(),
                DESKTOP, legacyNew.pageId, legacyNew.page);
        legacyOverflow.run();
        check(legacyNew.mLauncher.opened == 1 && legacyNew.mLauncher.screen == 1000,
                "legacy extra ordinary page or numeric 1000 must not require typed authority");
        System.out.println("Actual pending drop animation handoff PASS");
    }
}
"""
    template = template.replace("PendingDropHandoffProbe", "Workspace").replace(
        "@PASTE_HELPERS@", before).replace("@PASTE_ARM@", arm).replace("@PASTE_REBIND@", rebind)
    with tempfile.TemporaryDirectory(prefix="mimikko-native-pending-drop-") as d:
        tmp = Path(d)
        f = tmp / "Workspace.java"
        f.write_text(template, encoding="utf-8")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", str(tmp), str(f)],
                       check=True)
        failed = []
        for case in ("during-rebind", "after-rebind", "legacy-newer-wait", "typed-newer-wait",
                     "legacy-loading", "board-valid", "board-dock", "board-stale",
                     "board-covered", "board-deleted", ""):
            result = subprocess.run(["java", "-cp", str(tmp), "Workspace", *([case] if case else [])],
                                    text=True, capture_output=True)
            if result.returncode:
                failed.append(case or "original ownership controls")
                print(result.stderr, end="")
            else:
                print(result.stdout.strip() or case + " PASS")
        if failed:
            raise SystemExit("Failed: " + ", ".join(failed))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path)
    main(parser.parse_args().launcher3)
