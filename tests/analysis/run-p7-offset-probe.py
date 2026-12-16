#!/usr/bin/env python3
"""Compile the pinned production offset class, with an entirely synthetic wallpaper sink."""
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

DOUBLES = {
    "android/os/IBinder.java": "package android.os; public interface IBinder {}",
    "android/app/WallpaperManager.java": """
        package android.app;
        import android.os.IBinder;
        public class WallpaperManager {
            public static int writes;
            public static float last;
            public static void reset(){ writes = 0; last = -1; android.view.Choreographer.queued=0; }
            public static WallpaperManager getInstance(Object context){ return new WallpaperManager(); }
            public void setWallpaperOffsets(IBinder token, float x, float y){ writes++; last = x; }
            public void setWallpaperOffsetSteps(float x, float y) {
                if (!Float.isFinite(x) || x < 0) throw new AssertionError("bad wallpaper step");
            }
            public Object getWallpaperInfo(){ return null; }
        }
    """,
    "android/view/Choreographer.java": """
        package android.view;
        public class Choreographer {
            public static int queued, removes;
            public interface FrameCallback { void doFrame(long n); }
            public static Choreographer getInstance(){ return new Choreographer(); }
            public void postFrameCallback(FrameCallback f){ queued++; }
            public void removeFrameCallback(FrameCallback f){ removes++; }
        }
    """,
    "android/view/animation/Interpolator.java": """
        package android.view.animation;
        public interface Interpolator { float getInterpolation(float value); }
    """,
    "android/view/animation/DecelerateInterpolator.java": """
        package android.view.animation;
        public class DecelerateInterpolator implements Interpolator {
            public DecelerateInterpolator(float factor){}
            public float getInterpolation(float value){ return Math.min(1, value); }
        }
    """,
    "android/util/Log.java": """
        package android.util;
        public class Log { public static void e(String tag, String message){} }
    """,
    "com/android/launcher3/Utilities.java": """
        package com.android.launcher3;
        public class Utilities {
            public static boolean isRtl(boolean resources){ return resources; }
            public static float boundToRange(float x,float min,float max){
                return Math.max(min,Math.min(x,max));
            }
        }
    """,
    "com/android/launcher3/Workspace.java": """
        package com.android.launcher3;
        public class Workspace {
            public static final long EXTRA_EMPTY_SCREEN_ID = -201;
            public int childCount, custom, add, extra, scroll;
            private final boolean rtl;
            public Workspace(boolean rtl){ this.rtl = rtl; }
            public Object getContext(){ return this; }
            public boolean getResources(){ return rtl; }
            public int getChildCount(){ return childCount; }
            public int numCustomPages(){ return custom; }
            public int getWallpaperOverviewAddPageIndex(){ return add; }
            public int getPageIndexForScreenId(long id){ return id == EXTRA_EMPTY_SCREEN_ID ? extra : -1; }
            public int getScrollForPage(int page){ return (rtl ? childCount - 1 - page : page) * 100; }
            public int getLayoutTransitionOffsetForPage(int i){ return 0; }
            public int getScrollX(){ return scroll; }
        }
    """,
}


def main(generated):
    with tempfile.TemporaryDirectory(prefix="mimikko-p7-") as d:
        root = Path(d)
        for name, source in DOUBLES.items():
            path = root / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(source)
        package = root / "com/android/launcher3/util"
        package.mkdir()
        shutil.copyfile(generated, package / "WallpaperOffsetInterpolator.java")
        shutil.copyfile("app/src/main/java/com/android/launcher3/util/WallpaperPageRange.java",
                        package / "WallpaperPageRange.java")
        for name in ("WallpaperPageRangeProbe", "P7OffsetProbe"):
            shutil.copyfile(Path(__file__).with_name(name + ".java.in"), package / (name + ".java"))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                        *map(str, root.rglob("*.java"))], check=True)
        for name in ("WallpaperPageRangeProbe", "P7OffsetProbe"):
            subprocess.run(["java", "-cp", str(root), "com.android.launcher3.util." + name], check=True)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-p7-offset-probe.py path/to/generated/WallpaperOffsetInterpolator.java")
    main(Path(sys.argv[1]))
