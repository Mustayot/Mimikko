"""Exercise the real waiting activity with a controllable user-unlock boundary."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PACKAGE = "org/mimikko/launcher"
SOURCE = ROOT / "app/src/main/java" / PACKAGE / "LockedHomeActivity.java"


class LockedHomeTest(unittest.TestCase):
    def test_launcher_exits_before_touching_the_workspace(self):
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        start = patch.index("diff --git a/src/com/android/launcher3/Launcher.java ")
        launcher = patch[start:patch.index("diff --git ", start + 1)]
        guard = launcher.index("if (!getSystemService(android.os.UserManager.class).isUserUnlocked())")
        early = launcher[guard:launcher.index("DesktopIconPreferences.read(this)")]
        self.assertIn("mWaitingForUnlock = true;", early)
        self.assertIn("super.onCreate(null);", early)
        self.assertIn("LockedHomeActivity.class));\n+            finish();\n+            return;", early)
        self.assertIn("if (mWaitingForUnlock) {\n+            super.onDestroy();\n+            return;", launcher)

    def test_foreground_unlock_handoff(self):
        sources = {
            "android/os/Bundle": "public class Bundle {}",
            "android/os/UserManager": """public class UserManager {
                public boolean unlocked;
                public boolean isUserUnlocked() { return unlocked; }
            }""",
            "android/content/Context": "public class Context {}",
            "android/content/BroadcastReceiver": """public abstract class BroadcastReceiver {
                public abstract void onReceive(Context c, Intent i);
            }""",
            "android/content/Intent": """public class Intent {
                public static final String ACTION_USER_UNLOCKED = "unlock";
                private final String action;
                public Intent(String action) { this.action = action; }
                public String getAction() { return action; }
            }""",
            "android/content/IntentFilter": """public class IntentFilter {
                public IntentFilter(String action) {
                    if (!Intent.ACTION_USER_UNLOCKED.equals(action)) throw new AssertionError();
                }
            }""",
            "android/view/Gravity": "public class Gravity { public static final int CENTER = 1; }",
            "android/widget/TextView": """public class TextView {
                public TextView(android.content.Context c) {}
                public void setText(int id) {}
                public void setGravity(int gravity) {}
                public void setOnClickListener(java.util.function.Consumer<TextView> listener) {}
            }""",
            "com/android/launcher3/R": """public class R {
                public static class string { public static final int home_wait_for_unlock = 1; }
            }""",
            "android/app/Activity": """import android.content.*;
                import android.os.*;
                public class Activity extends Context {
                    public final UserManager users = new UserManager();
                    public BroadcastReceiver receiver;
                    public int finishes;
                    protected void onCreate(Bundle b) {}
                    protected void onResume() {}
                    protected void onPause() {}
                    public void setContentView(Object v) {}
                    public UserManager getSystemService(Class<UserManager> type) { return users; }
                    public void registerReceiver(BroadcastReceiver r, IntentFilter f) {
                        if (receiver != null) throw new AssertionError();
                        receiver = r;
                    }
                    public void unregisterReceiver(BroadcastReceiver r) {
                        if (receiver != r) throw new AssertionError();
                        receiver = null;
                    }
                    public boolean isFinishing() { return finishes != 0; }
                    public void finish() { finishes++; }
                }""",
            PACKAGE + "/HomeEntry": """final class HomeEntry {
                static int opens;
                static boolean available = true;
                static boolean open(android.app.Activity a) {
                    if (a.receiver == null || !a.users.unlocked) throw new AssertionError();
                    opens++;
                    return available;
                }
            }""",
            PACKAGE + "/Probe": """import android.content.*;
                public class Probe {
                    public static void main(String[] args) {
                        Intent unlock = new Intent(Intent.ACTION_USER_UNLOCKED);
                        LockedHomeActivity home = new LockedHomeActivity();
                        home.onCreate(null);
                        home.onResume();
                        BroadcastReceiver r = home.receiver;
                        r.onReceive(home, unlock);
                        home.users.unlocked = true;
                        r.onReceive(home, new Intent("unrelated"));
                        assert HomeEntry.opens == 0;
                        r.onReceive(home, unlock);
                        r.onReceive(home, unlock);
                        assert HomeEntry.opens == 1 && home.finishes == 1;
                        home.onPause();
                        assert home.receiver == null;

                        home = new LockedHomeActivity();
                        home.onCreate(null);
                        home.onResume();
                        r = home.receiver;
                        home.onPause();
                        home.users.unlocked = true;
                        r.onReceive(home, unlock);
                        assert HomeEntry.opens == 1;
                        HomeEntry.available = false;
                        home.onResume();
                        assert HomeEntry.opens == 2 && home.finishes == 0;
                        home.onPause();
                        HomeEntry.available = true;
                        home.onResume();
                        assert HomeEntry.opens == 3 && home.finishes == 1;
                        home.onPause();
                    }
                }""",
        }
        with tempfile.TemporaryDirectory() as tmp:
            files = [str(SOURCE)]
            for path, body in sources.items():
                f = Path(tmp) / (path + ".java")
                f.parent.mkdir(parents=True, exist_ok=True)
                package = path.rsplit("/", 1)[0].replace("/", ".")
                f.write_text(f"package {package};\n{body}", encoding="utf-8")
                files.append(str(f))
            subprocess.run(["javac", "--release", "8", "-d", tmp, *files], check=True)
            subprocess.run(["java", "-ea", "-cp", tmp, "org.mimikko.launcher.Probe"], check=True)
