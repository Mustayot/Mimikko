"""Exercise actual grid restore coordinator against deterministic model and UI queues."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"

PEERS = {
    "android/content/Context.java": """package android.content;
        public class Context {
            public static final String WINDOW_SERVICE="window";
            public final android.view.WindowManager windows=new android.view.WindowManager();
            public Object getSystemService(String name){return windows;}
        }""",
    "android/graphics/Point.java": """package android.graphics;
        public class Point {public int x,y;}""",
    "android/view/WindowManager.java": """package android.view;
        public class WindowManager {
            public final Display display=new Display();
            public Display getDefaultDisplay(){return display;}
            public static class Display {
                public int width=1080,height=2400;
                public void getRealSize(android.graphics.Point p){p.x=width;p.y=height;}
            }
        }""",
    "android/os/Looper.java": """package android.os; public class Looper {}""",
    "android/os/Handler.java": """package android.os;
        public class Handler {
            public static final java.util.ArrayDeque<Runnable> worker=new java.util.ArrayDeque<>();
            public static boolean reject;
            public Handler(Looper ignored){}
            public boolean post(Runnable r){return !reject&&worker.add(r);}
        }""",
}


class DesktopGridRestoreCoordinatorTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_grid_restore_worker_and_resume_order(self):
        with tempfile.TemporaryDirectory(prefix="desktop-grid-restore-") as folder:
            root = Path(folder)
            peers = []
            for name, body in PEERS.items():
                path = root / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(body, encoding="utf-8")
                peers.append(path)
            probe = root / "DesktopGridRestoreCoordinatorProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/DesktopGridRestoreCoordinatorProbe.java.in").read_bytes())
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-source", "8", "-target", "8", "-d", folder, *peers, probe,
                            *(APP / (name + ".java") for name in (
                                "DesktopGridChange", "ClassicGridProfile", "DesktopSnapshot",
                                "WallpaperImageFormat"))], check=True, timeout=30)
            subprocess.run(["java", "-cp", folder, "com.android.launcher3.DesktopGridRestoreCoordinatorProbe"],
                           check=True, timeout=30)
