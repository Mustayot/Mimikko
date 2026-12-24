#!/usr/bin/env python3
"""Exercise exact generated PendingRequestArgs and Launcher result gating without Android."""
import argparse
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"


def main(native):
    launcher = (native / "Launcher.java").read_text(encoding="utf-8")
    begin = launcher.index("    private void handleActivityResult(")
    dispatch = launcher[begin:launcher.index("\n    @Override", begin)]
    begin = launcher.index("    private long ensurePendingDropLayoutExists(")
    fallback = launcher[begin:launcher.index("\n    @Override", begin)]
    if "    private boolean hasAttachedPendingDropLayout(" in launcher:
        begin = launcher.index("    private boolean hasAttachedPendingDropLayout(")
        fallback += launcher[begin:launcher.index("\n    /**", begin)]
    replay = launcher.index("        if (mPendingActivityResult != null)", launcher.index("// Only sweep candidates"))
    replay = launcher[replay:launcher.index("\n\n", replay)]
    files = {
        "android/os/Parcelable.java": """package android.os;
public interface Parcelable { int describeContents(); void writeToParcel(Parcel dest, int flags);
interface Creator<T> { T createFromParcel(Parcel source); T[] newArray(int size); } }""",
        "android/os/Parcel.java": """package android.os;
public final class Parcel {
    final java.util.ArrayList<Object> data = new java.util.ArrayList<>();
    int index;
    public void writeInt(int value) { data.add(value); }
    public int readInt() { return (Integer) data.get(index++); }
    public void writeParcelable(Parcelable value, int flags) { data.add(value); }
    @SuppressWarnings("unchecked") public <T> T readParcelable(ClassLoader loader) { return (T) data.get(index++); }
    public Object peek() { return data.get(0); }
}""",
        "android/content/ContentValues.java": """package android.content;
import android.os.*;
public final class ContentValues implements Parcelable {
    private final java.util.HashMap<String, Long> longs = new java.util.HashMap<>();
    public void put(String key, long value) { longs.put(key, value); }
    public Long getAsLong(String key) { return longs.get(key); }
    public int describeContents() { return 0; }
    public void writeToParcel(Parcel dest, int flags) { dest.writeParcelable(this, flags); }
    public static final Creator<ContentValues> CREATOR = new Creator<ContentValues>() {
        public ContentValues createFromParcel(Parcel p) { return p.readParcelable(null); }
        public ContentValues[] newArray(int size) { return new ContentValues[size]; }
    };
}""",
        "android/content/Intent.java": """package android.content;
import android.os.*;
public final class Intent implements Parcelable {
    public int describeContents() { return 0; }
    public void writeToParcel(Parcel dest, int flags) {}
}""",
        "com/android/launcher3/widget/WidgetAddFlowHandler.java": """package com.android.launcher3.widget;
import android.os.*;
public final class WidgetAddFlowHandler implements Parcelable {
    public int describeContents() { return 0; }
    public void writeToParcel(Parcel dest, int flags) {}
}""",
        "com/android/launcher3/util/ContentWriter.java": """package com.android.launcher3.util;
import android.content.ContentValues;
public final class ContentWriter {
    public final ContentValues values;
    public ContentWriter(ContentValues values, Object unused) { this.values = values; }
}""",
        "com/android/launcher3/ItemInfo.java": """package com.android.launcher3;
import android.os.Parcelable;
import android.content.ContentValues;
import com.android.launcher3.util.ContentWriter;
public class ItemInfo {
    static final int NO_ID = -1;
    public long container, screenId;
    public int cellX, cellY;
    public Parcelable user;
    public void copyFrom(ItemInfo other) { container = other.container; screenId = other.screenId; user = other.user; }
    public void readFromValues(ContentValues values) {
        screenId = values.getAsLong("screen");
        container = values.getAsLong("container");
    }
    public void writeToValues(ContentWriter out) {
        out.values.put("screen", screenId);
        out.values.put("container", container);
    }
}""",
        "com/android/launcher3/PendingEpochProbe.java": """package com.android.launcher3;
import android.content.*;
import android.os.*;
import com.android.launcher3.util.PendingRequestArgs;
import java.util.List;
import java.util.Set;
public final class PendingEpochProbe {
    static class LauncherSettings {
        static class Favorites { static final int CONTAINER_DESKTOP = -100; }
    }
    static final String TAG = "test";
    static final int SHORTCUT = 1, WIDGET = 2, REQUEST_CREATE_SHORTCUT = SHORTCUT;
    static final int RESULT_OK = 1, RESULT_CANCELED = 0, REQUEST_PICK_WALLPAPER = 3;
    static final int EXIT_SPRINGLOADED_MODE_SHORT_TIMEOUT = 0, ON_ACTIVITY_RESULT_ANIMATION_DELAY = 0;
    static class CellLayout {
        final Workspace parent;
        boolean attached = true;
        CellLayout(Workspace parent) { this.parent = parent; }
        Object getParent() { return parent; }
        boolean isAttachedToWindow() { return attached; }
    }
    static class Workspace {
        final java.util.Map<Long, CellLayout> screens = new java.util.HashMap<>();
        int allocations;
        CellLayout getScreenWithId(long screen) { return screens.get(screen); }
        void addExtraEmptyScreen() {}
        long commitExtraEmptyScreen() { allocations++; return 900 + allocations; }
        boolean isInOverviewMode() { return false; }
        int getPageNearestToCenterOfScreen() { return 0; }
        void setCurrentPage(int unused) {}
        void removeExtraEmptyScreenDelayed(boolean a, Runnable b, int c, boolean d) {}
    }
    static class DragLayer { void clearAnimatedView() {} }
    final Workspace mWorkspace = new Workspace();
    final DragLayer mDragLayer = new DragLayer();
    long writtenScreen;
    void showWorkspace(boolean animated) {}
    void exitSpringLoadedDragModeDelayed(boolean ok, int timeout, Object after) {}
    void completeAddShortcut(Intent data, long container, long screen, int x, int y,
            PendingRequestArgs args) { ordinaryResults++; writtenScreen = screen; }
    static class Log { static void w(String tag, String msg) {} }
    static class Widgets {
        int abandoned, successfulResults;
        void result(PendingRequestArgs args, int code, int result, Intent data) {
            if (result == RESULT_OK) successfulResults++;
        }
        void abandonForCompanionEpoch(PendingRequestArgs args) { abandoned++; }
    }
    private PendingRequestArgs mPendingRequestArgs;
    private CompanionPageTopology.Snapshot mBoundCompanionTopology;
    private final Widgets mHostedWidgets = new Widgets();
    int ordinaryResults;
    void setWaitingForResult(PendingRequestArgs next) { mPendingRequestArgs = next; }
    record ActivityResultInfo(int requestCode, int resultCode, Intent data) {}
    static class HostedWidgets {
        static boolean handles(int code) { return code == WIDGET; }
        static Intent snapshotResult(Intent data) { return data; }
    }
    static class Ticket {
        boolean current = true;
        boolean active() { return current; }
    }
    Ticket mCompanionBindOwner = new Ticket();
    ActivityResultInfo mPendingActivityResult;
    boolean loading;
    boolean isWorkspaceLoading() { return loading; }
    void dispatch(int requestCode) { handleActivityResult(requestCode, 1, new Intent()); }
$DISPATCH
$FALLBACK
    void finishBind() {
$REPLAY
    }
    private static void expect(boolean good, String msg) { if (!good) throw new AssertionError(msg); }
    public static void main(String[] ignored) {
        CompanionPageTopology.Snapshot first = CompanionPageTopology.claim(List.of(0L, 5L),
                Set.of(), true, true, 0, 0);
        CompanionPageTopology.Snapshot parked = CompanionPageTopology.changeVisibility(first, first, false);
        CompanionPageTopology.Snapshot fresh = CompanionPageTopology.changeVisibility(parked, parked, true);
        ItemInfo cell = new ItemInfo();
        cell.container = LauncherSettings.Favorites.CONTAINER_DESKTOP;
        cell.screenId = CompanionPageTopology.COMPANION;

        PendingRequestArgs current = PendingRequestArgs.forIntent(SHORTCUT, new Intent(), cell);
        current.classifyCompanionDestination(first.revision);
        Parcel p = new Parcel();
        current.writeToParcel(p, 0);
        PendingRequestArgs restored = PendingRequestArgs.CREATOR.createFromParcel(p);
        expect(restored.companionDestinationRevision() == first.revision && restored.screenId == cell.screenId,
                "exact pending role revision survives Parcel");
        PendingRequestArgs configure = PendingRequestArgs.forIntent(WIDGET, new Intent(), restored);
        configure.classifyCompanionDestination(fresh.revision);
        expect(configure.companionDestinationRevision() == first.revision, "next widget stage cannot refresh scope");

        PendingRequestArgs untyped = PendingRequestArgs.forIntent(SHORTCUT, new Intent(), cell);
        untyped.classifyCompanionDestination(-1);
        Parcel q = new Parcel();
        untyped.writeToParcel(q, 0);
        expect(((ContentValues) q.peek()).getAsLong("mimikkoCompanionDestinationRevision") == null,
                "ordinary request does not change the saved Parcel shape");
        PendingRequestArgs old = PendingRequestArgs.CREATOR.createFromParcel(q);
        old.classifyCompanionDestination(fresh.revision);
        expect(old.companionDestinationRevision() == -1, "legacy Parcel is not granted a current role epoch");

        PendingEpochProbe home = new PendingEpochProbe();
        home.mWorkspace.screens.put(1000L, new CellLayout(home.mWorkspace));
        home.mWorkspace.screens.put(5L, new CellLayout(home.mWorkspace));
        home.mBoundCompanionTopology = first;
        home.mPendingRequestArgs = restored;
        home.dispatch(SHORTCUT);
        expect(home.ordinaryResults == 1, "current scoped request continues");
        home.mPendingRequestArgs = restored;
        home.mBoundCompanionTopology = parked;
        home.dispatch(SHORTCUT);
        expect(home.ordinaryResults == 1 && home.mPendingRequestArgs == null, "parked shortcut cannot redirect");
        home.mPendingRequestArgs = configure;
        home.mBoundCompanionTopology = fresh;
        home.dispatch(WIDGET);
        expect(home.ordinaryResults == 1 && home.mHostedWidgets.abandoned == 1
                && home.mPendingRequestArgs == null, "same-ID replacement abandons exact old widget");
        home.mPendingRequestArgs = old;
        home.dispatch(SHORTCUT);
        expect(home.ordinaryResults == 1 && home.mPendingRequestArgs == null,
                "ordinary legacy request to the same numeric ID cannot hit a new role");
        home.mPendingRequestArgs = old;
        home.mBoundCompanionTopology = null;
        home.dispatch(SHORTCUT);
        expect(home.ordinaryResults == 2, "numeric 1000 remains ordinary without typed authority");
        // The worker replaced the model ticket, but startBinding has not reached the Activity.
        home.mBoundCompanionTopology = first;
        home.mPendingRequestArgs = configure;
        home.mCompanionBindOwner.current = false;
        home.dispatch(WIDGET);
        expect(home.ordinaryResults == 2 && home.mPendingActivityResult != null,
                "retired native bind must defer instead of accepting its cached role snapshot");
        ActivityResultInfo firstReturn = home.mPendingActivityResult;
        home.dispatch(WIDGET);
        expect(home.mPendingActivityResult == firstReturn, "keep the first pending widget result");
        home.finishBind();
        expect(home.mPendingActivityResult != null && home.ordinaryResults == 2,
                "a retired bind cannot swallow the deferred result");
        home.mBoundCompanionTopology = fresh;
        home.mCompanionBindOwner = new Ticket();
        home.finishBind();
        expect(home.mHostedWidgets.abandoned == 2 && home.mPendingActivityResult == null
                && home.ordinaryResults == 2, "new generation rejects old saved widget");
        home.mPendingRequestArgs = restored;
        home.mBoundCompanionTopology = first;
        home.mCompanionBindOwner.current = false;
        home.dispatch(SHORTCUT);
        ActivityResultInfo shortcutReturn = home.mPendingActivityResult;
        home.dispatch(97); // unrelated external result, not the pending shortcut
        home.handleActivityResult(SHORTCUT, 0, null);
        expect(shortcutReturn != null && home.mPendingActivityResult == shortcutReturn,
                "unrelated and duplicate callbacks cannot overwrite the scoped shortcut");
        home.mCompanionBindOwner = new Ticket();
        home.finishBind();
        expect(home.mPendingActivityResult == null && home.ordinaryResults == 3,
                "same generation can complete on a newly qualified ticket");

        cell.screenId = 5;
        PendingRequestArgs ordinary = PendingRequestArgs.forIntent(SHORTCUT, new Intent(), cell);
        ordinary.classifyCompanionDestination(CompanionPendingDestination.capture(first, cell.screenId));
        Parcel ordinaryParcel = new Parcel();
        ordinary.writeToParcel(ordinaryParcel, 0);
        ordinary = PendingRequestArgs.CREATOR.createFromParcel(ordinaryParcel);
        home.mPendingRequestArgs = ordinary;
        home.dispatch(SHORTCUT);
        expect(home.ordinaryResults == 4, "same ordinary destination is usable");
        home.mPendingRequestArgs = ordinary;
        home.mBoundCompanionTopology = fresh;
        home.dispatch(SHORTCUT);
        expect(home.mPendingRequestArgs == null && home.ordinaryResults == 4,
                "late ordinary shortcut cannot redirect on a new generation");
        home.mBoundCompanionTopology = first;
        home.mPendingRequestArgs = ordinary;
        ordinary.screenId = 0;
        home.dispatch(SHORTCUT);
        expect(home.mPendingRequestArgs == null && home.ordinaryResults == 4,
                "same generation cannot retarget the saved request to another visible screen");
        ordinary.screenId = 5;
        home.mPendingRequestArgs = ordinary;
        home.mBoundCompanionTopology = CompanionPageTopology.Snapshot.fromRecord(
                2, true, 0, 0, List.of(1000L, 0L));
        home.dispatch(SHORTCUT);
        expect(home.mPendingRequestArgs == null && home.ordinaryResults == 4,
                "removed page never takes the native shortcut fallback");
        home.mBoundCompanionTopology = first;
        home.mWorkspace.screens.remove(5L); // Worker has not yet published the screen prune.
        home.mPendingRequestArgs = ordinary;
        home.dispatch(SHORTCUT);
        expect(home.mPendingRequestArgs == null && home.ordinaryResults == 4
                && home.mWorkspace.allocations == 0,
                "still-in-snapshot but removed typed shortcut must perform no writes or allocation");
        CellLayout detached = new CellLayout(home.mWorkspace);
        detached.attached = false;
        home.mWorkspace.screens.put(5L, detached);
        home.mPendingRequestArgs = ordinary;
        home.dispatch(SHORTCUT);
        expect(home.ordinaryResults == 4 && home.mWorkspace.allocations == 0,
                "cached CellLayout must also have live window attachment");
        CellLayout foreign = new CellLayout(new Workspace());
        home.mWorkspace.screens.put(5L, foreign);
        home.mPendingRequestArgs = ordinary;
        home.dispatch(SHORTCUT);
        expect(home.ordinaryResults == 4 && home.mWorkspace.allocations == 0,
                "attached page needs the same owning Workspace");
        home.mPendingRequestArgs = PendingRequestArgs.forIntent(WIDGET, new Intent(), ordinary);
        home.dispatch(WIDGET);
        expect(home.mHostedWidgets.successfulResults == 0 && home.mHostedWidgets.abandoned == 3
                && home.mWorkspace.allocations == 0,
                "detached typed widget cannot cross placement and must discard its own allocation");
        home.mPendingRequestArgs = PendingRequestArgs.forIntent(WIDGET, new Intent(), ordinary);
        home.mWorkspace.screens.remove(5L);
        home.handleActivityResult(WIDGET, RESULT_CANCELED, null);
        expect(home.mHostedWidgets.successfulResults == 0 && home.mHostedWidgets.abandoned == 3,
                "same-generation cancellations still reach ordinary widget cleanup");
        home.mWorkspace.screens.put(5L, new CellLayout(home.mWorkspace));
        home.mPendingRequestArgs = ordinary;
        home.dispatch(SHORTCUT);
        expect(home.ordinaryResults == 5 && home.writtenScreen == 5 && home.mWorkspace.allocations == 0,
                "bound typed shortcut writes once to its exact ID without allocating");
        home.mPendingRequestArgs = PendingRequestArgs.forIntent(WIDGET, new Intent(), ordinary);
        home.dispatch(WIDGET);
        expect(home.mHostedWidgets.successfulResults == 1 && home.mWorkspace.allocations == 0,
                "bound typed widget reaches normal placement for the original ID");
        home.mWorkspace.screens.remove(5L);
        home.mBoundCompanionTopology = null;
        home.mPendingRequestArgs = PendingRequestArgs.forIntent(SHORTCUT, new Intent(), cell);
        home.dispatch(SHORTCUT);
        expect(home.ordinaryResults == 6 && home.writtenScreen == 901 && home.mWorkspace.allocations == 1,
                "genuine untyped missing legacy screen retains fallback");
        ContentValues oldValues = new ContentValues();
        oldValues.put("screen", 1000L); oldValues.put("container", -100L);
        oldValues.put("mimikkoCompanionDestinationRevision", first.revision);
        Parcel legacy = new Parcel();
        legacy.writeParcelable(oldValues, 0); legacy.writeParcelable(null, 0);
        legacy.writeInt(SHORTCUT); legacy.writeInt(1); legacy.writeParcelable(null, 0);
        PendingRequestArgs oldRole = PendingRequestArgs.CREATOR.createFromParcel(legacy);
        expect(oldRole.keepsCompanionDestinationScreen(), "previous role-only Parcel remains valid");
        oldRole.screenId = 5;
        expect(!oldRole.keepsCompanionDestinationScreen(), "legacy role Parcel cannot retarget");
        System.out.println("Actual native dispatch, drop fallback and pending Parcel ownership PASS");
    }
}
""".replace("$DISPATCH", dispatch).replace("$FALLBACK", fallback).replace("$REPLAY", replay),
    }
    with tempfile.TemporaryDirectory(prefix="mimikko-pending-companion-") as directory:
        work = Path(directory)
        for filename, content in files.items():
            path = work / filename
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content, encoding="utf-8")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", str(work),
                        *(str(p) for p in work.rglob("*.java")), str(native / "util/PendingRequestArgs.java"),
                        str(JAVA / "CompanionPageTopology.java"), str(JAVA / "CompanionPendingDestination.java")],
                       check=True)
        subprocess.run(["java", "-cp", str(work), "com.android.launcher3.PendingEpochProbe"], check=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path, help="materialized pinned src/com/android/launcher3")
    main(parser.parse_args().launcher3)
