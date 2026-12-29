"""Exercise the production foreground weekly controller with a synthetic Android owner."""
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
STUBS = {
    "Activity.java": """package android.app;
        public class Activity { }""",
    "Bundle.java": """package android.os; public class Bundle { }""",
    "Build.java": """package android.os;
        public final class Build { public static final class VERSION { public static int SDK_INT = 35; } }""",
    "Context.java": """package android.content;
        public class Context { public static final int RECEIVER_NOT_EXPORTED = 4; }""",
    "Intent.java": """package android.content;
        public final class Intent {
            public static final String ACTION_TIME_TICK = "android.intent.action.TIME_TICK";
            public static final String ACTION_TIME_CHANGED = "android.intent.action.TIME_SET";
            private final String action;
            public Intent(String action) { this.action = action; }
            public String getAction() { return action; }
        }""",
    "IntentFilter.java": """package android.content;
        public final class IntentFilter {
            private final java.util.Set<String> actions = new java.util.HashSet<>();
            public void addAction(String action) { actions.add(action); }
            public boolean hasAction(String action) { return actions.contains(action); }
        }""",
    "BroadcastReceiver.java": """package android.content;
        public abstract class BroadcastReceiver {
            public abstract void onReceive(Context context, Intent intent);
        }""",
    "Application.java": """package android.app;
        import android.os.Bundle;
        import android.content.*;
        public class Application extends Context {
            public final KeyguardManager lock = new KeyguardManager();
            public ActivityLifecycleCallbacks registered;
            public BroadcastReceiver clock;
            public IntentFilter clockFilter;
            public int flags;
            public Runnable duringUnregister = () -> {};
            public Intent registerReceiver(BroadcastReceiver receiver, IntentFilter filter) {
                return registerReceiver(receiver, filter, 0);
            }
            public Intent registerReceiver(BroadcastReceiver receiver, IntentFilter filter, int flags) {
                if (clock != null) throw new AssertionError("duplicate clock receiver");
                clock = receiver;
                clockFilter = filter;
                this.flags = flags;
                return null;
            }
            public void unregisterReceiver(BroadcastReceiver receiver) {
                if (clock != receiver) throw new AssertionError("wrong receiver");
                duringUnregister.run();
                clock = null;
                clockFilter = null;
            }
            public void time(String action) {
                if (clock != null && clockFilter.hasAction(action)) clock.onReceive(this, new Intent(action));
            }
            public <T> T getSystemService(Class<T> type) { return type.cast(lock); }
            public void registerActivityLifecycleCallbacks(ActivityLifecycleCallbacks c) { registered = c; }
            public void unregisterActivityLifecycleCallbacks(ActivityLifecycleCallbacks c) {
                if (registered == c) registered = null;
            }
            public interface ActivityLifecycleCallbacks {
                void onActivityCreated(Activity a, Bundle state);
                void onActivityStarted(Activity a);
                void onActivityResumed(Activity a);
                void onActivityPaused(Activity a);
                void onActivityStopped(Activity a);
                void onActivitySaveInstanceState(Activity a, Bundle state);
                void onActivityDestroyed(Activity a);
            }
        }""",
    "KeyguardManager.java": """package android.app;
        public class KeyguardManager {
            public volatile boolean locked;
            public boolean isKeyguardLocked() { return locked; }
            public boolean isDeviceLocked() { return locked; }
        }""",
    "View.java": """package android.view;
        public class View {
            public final ViewTreeObserver tree = new ViewTreeObserver();
            public boolean attached = true, shown = true, focused;
            public OnAttachStateChangeListener attachment;
            public boolean isAttachedToWindow() { return attached; }
            public boolean isShown() { return shown; }
            public boolean hasWindowFocus() { return focused; }
            public ViewTreeObserver getViewTreeObserver() { return tree; }
            public void addOnAttachStateChangeListener(OnAttachStateChangeListener next) { attachment = next; }
            public void removeOnAttachStateChangeListener(OnAttachStateChangeListener old) {
                if (attachment == old) attachment = null;
            }
            public void focus(boolean next) {
                focused = next;
                if (tree.focus != null) tree.focus.onWindowFocusChanged(next);
            }
            public void detach() { attached = false; if (attachment != null) attachment.onViewDetachedFromWindow(this); }
            public interface OnAttachStateChangeListener {
                void onViewAttachedToWindow(View view);
                void onViewDetachedFromWindow(View view);
            }
        }""",
    "ViewTreeObserver.java": """package android.view;
        public class ViewTreeObserver {
            public OnPreDrawListener draw;
            public OnWindowFocusChangeListener focus;
            public boolean isAlive() { return true; }
            public void addOnPreDrawListener(OnPreDrawListener listener) { draw = listener; }
            public void removeOnPreDrawListener(OnPreDrawListener listener) { if (draw == listener) draw = null; }
            public void addOnWindowFocusChangeListener(OnWindowFocusChangeListener listener) { focus = listener; }
            public void removeOnWindowFocusChangeListener(OnWindowFocusChangeListener listener) {
                if (focus == listener) focus = null;
            }
            public interface OnPreDrawListener { boolean onPreDraw(); }
            public interface OnWindowFocusChangeListener { void onWindowFocusChanged(boolean focused); }
        }""",
    "Launcher.java": """package com.android.launcher3;
        import android.app.Application;
        import java.io.File;
        final class Launcher extends android.app.Activity {
            final Application app = new Application();
            final Workspace workspace = new Workspace();
            final Drag drag = new Drag();
            boolean drawer;
            public Application getApplication() { return app; }
            public File getNoBackupFilesDir() { return new File("."); }
            public Workspace getWorkspace() { return workspace; }
            public boolean isFinishing() { return false; }
            public boolean isDestroyed() { return false; }
            public boolean canOpenHomeMenu() {
                return !drawer && !workspace.overview && !workspace.transition && !drag.dragging;
            }
        }
        final class Workspace {
            boolean overview, transition;
            boolean isInOverviewMode() { return overview; }
            boolean isSwitchingState() { return transition; }
            boolean isPageInTransition() { return transition; }
        }
        final class Drag {
            boolean dragging;
            boolean isDragging() { return dragging; }
        }
        final class AbstractFloatingView {
            static Object getTopOpenView(Launcher launcher) { return null; }
        }""",
    "WallpaperSlotStore.java": """package com.android.launcher3;
        import java.io.IOException;
        import java.nio.file.Path;
        import java.time.Instant;
        import java.util.concurrent.BlockingQueue;
        import java.util.concurrent.CountDownLatch;
        import java.util.concurrent.LinkedBlockingQueue;
        import java.util.concurrent.TimeUnit;
        import java.util.function.Supplier;
        final class WallpaperSlotStore {
            static final BlockingQueue<Attempt> attempts = new LinkedBlockingQueue<>();
            static final class Interrupted extends IOException { }
            interface MutationFence { void check() throws IOException; }
            interface ScheduledHomeEffect { int apply(byte[] jpeg, MutationFence fence) throws IOException; }
            static volatile boolean weeklyAllowed = true, rotatingAllowed = true;
            static final class Attempt {
                final CountDownLatch atEdge = new CountDownLatch(1);
                final CountDownLatch move = new CountDownLatch(1);
                final CountDownLatch returned = new CountDownLatch(1);
                final boolean rotating;
                final Instant selectedAt;
                boolean written;
                Attempt(boolean rotating, Instant selectedAt) {
                    this.rotating = rotating;
                    this.selectedAt = selectedAt;
                }
            }
            WallpaperSlotStore(Path root) { }
            boolean applyWeekly(Supplier<Instant> now, MutationFence fence, ScheduledHomeEffect effect)
                    throws IOException {
                return attempt(false, now.get(), fence, effect);
            }
            boolean applyRotating(MutationFence fence, ScheduledHomeEffect effect) throws IOException {
                return attempt(true, null, fence, effect);
            }
            private boolean attempt(boolean rotating, Instant selectedAt, MutationFence fence,
                    ScheduledHomeEffect effect) throws IOException {
                Attempt attempt = new Attempt(rotating, selectedAt);
                attempts.add(attempt);
                try {
                    fence.check();
                    attempt.atEdge.countDown();
                    if (!attempt.move.await(3, TimeUnit.SECONDS)) throw new AssertionError("test never released edge");
                    attempt.written = (rotating ? rotatingAllowed : weeklyAllowed)
                            && effect.apply(new byte[]{1}, fence) > 0;
                    return attempt.written;
                } catch (InterruptedException interruption) {
                    throw new IOException(interruption);
                } finally {
                    attempt.returned.countDown();
                }
            }
        }""",
    "WallpaperSlotsPlatform.java": """package com.android.launcher3;
        final class WallpaperSlotsPlatform {
            static int applyHome(android.app.Application app, byte[] jpeg, WallpaperSlotStore.MutationFence fence)
                    throws java.io.IOException {
                fence.check(); // Observe the exact retired owner at the simulated Android call.
                return 17;
            }
        }""",
}


@unittest.skipUnless(shutil.which("java"), "JDK required")
class WeeklyWallpaperHomeTest(unittest.TestCase):
    def test_native_hooks_revoke_before_the_following_draw(self):
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        self.assertIn("+    public void revokeWeeklyWallpaperVisit() {", patch)
        self.assertEqual(patch.count("+        mLauncher.revokeWeeklyWallpaperVisit();"), 2)
        self.assertIn("+        if (isWorkspaceLocked()) revokeWeeklyWallpaperVisit();", patch)
        self.assertGreaterEqual(patch.count("+        revokeWeeklyWallpaperVisit();"), 2)

    def test_focus_pause_lock_and_detach_cancel_the_native_owner(self):
        java = shutil.which("java")
        sources = STUBS | {
            "WallpaperWeeklyHome.java": (APP / "WallpaperWeeklyHome.java").read_text(encoding="utf-8")
                                        .replace("Instant::now", "WallpaperWeeklyHomeProbe::clockNow"),
            "WallpaperSlots.java": (APP / "WallpaperSlots.java").read_text(encoding="utf-8"),
            "WallpaperPageTurn.java": (APP / "WallpaperPageTurn.java").read_text(encoding="utf-8"),
            "WallpaperWeeklyHomeProbe.java": (ROOT / "tests/analysis/WallpaperWeeklyHomeProbe.java.in")
                                          .read_text(encoding="utf-8"),
        }
        with tempfile.TemporaryDirectory(prefix="weekly-wallpaper-home-") as path:
            for name, source in sources.items():
                Path(path, name).write_text(source, encoding="utf-8")
            compiled = subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main",
                                       "-source", "8", "-target", "8", "-Xlint:-options",
                                       "-d", ".", *sources], cwd=path, capture_output=True, timeout=30)
            self.assertEqual(compiled.returncode, 0, compiled.stderr.decode())
            ran = subprocess.run([java, "-cp", ".", "com.android.launcher3.WallpaperWeeklyHomeProbe"],
                                 cwd=path, capture_output=True, timeout=25)
            self.assertEqual(ran.returncode, 0, ran.stderr.decode())
            self.assertIn("only live settled Home writes and all owners retired", ran.stdout.decode())
            self.assertIn("Shanghai day rollover and owned clock delivery passed", ran.stdout.decode())
            self.assertIn("a rejected day is retried only by a clock signal", ran.stdout.decode())
            self.assertIn("weekly and rotating leases retire before clock unregistration", ran.stdout.decode())
