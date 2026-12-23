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
    start = launcher.index("        if (mPendingRequestArgs != null && requestCode == pendingCode\n")
    guard = launcher[start:launcher.index("\n\n        if (widgetResult)", start)]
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
    public long container, screenId;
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
    static final int SHORTCUT = 1, WIDGET = 2;
    static class Log { static void w(String tag, String msg) {} }
    static class Widgets {
        int abandoned;
        void abandonForCompanionEpoch(PendingRequestArgs args) { abandoned++; }
    }
    private PendingRequestArgs mPendingRequestArgs;
    private CompanionPageTopology.Snapshot mBoundCompanionTopology;
    private final Widgets mHostedWidgets = new Widgets();
    int ordinaryResults;
    void setWaitingForResult(PendingRequestArgs next) { mPendingRequestArgs = next; }
    void dispatch(int requestCode) {
        int pendingCode = mPendingRequestArgs == null ? -1 : mPendingRequestArgs.getRequestCode();
        boolean widgetResult = requestCode == WIDGET;
$GUARD
        ordinaryResults++;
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
        System.out.println("Actual PendingRequestArgs Parcel/stage copy and native result ownership guard PASS");
    }
}
""".replace("$GUARD", guard),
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
