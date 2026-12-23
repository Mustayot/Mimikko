"""Exercise original-only M144 admission and owner release off device."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"

CONTEXT = """
package android.content;
public class Context {
    public Context getApplicationContext() { return this; }
}
"""

HANDLER = """
package android.os;
public class Handler {
    public Handler(Looper looper) {}
    public boolean postDelayed(Runnable action, long delay) { return true; }
    public void removeCallbacks(Runnable action) {}
}
"""

LOOPER = """
package android.os;
public class Looper {
    public static Looper getMainLooper() { return new Looper(); }
}
"""

CLOCK = """
package android.os;
public class SystemClock {
    public static long elapsedRealtime() { return 0; }
}
"""

READINESS = """
package org.mimikko.launcher.companion;
import android.content.Context;
public final class ClassicReadiness {
    public static boolean configured;
    public static int requests;
    public static Snapshot live = new Snapshot("missing", false);
    public interface Request { void cancel(); }
    public interface Callback { void onResult(Snapshot snapshot); }
    public static final class Snapshot {
        public final String reason;
        private final boolean qualified;
        public Snapshot(String reason, boolean qualified) {
            this.reason = reason; this.qualified = qualified;
        }
        public boolean isPreparedOriginal() { return qualified; }
    }
    public static boolean hasOriginalSource() { return configured; }
    public static Snapshot current() { return live; }
    public static Request prepare(Context context, Callback callback) {
        requests++;
        return () -> {};
    }
}
"""

PROBE = """
package org.mimikko.launcher;
import android.content.Context;
import org.mimikko.launcher.companion.ClassicReadiness;
import org.mimikko.launcher.companion.ClassicReadiness.Snapshot;

public final class ClassicPreparationProbe implements ClassicPreparation.Backend {
    private static final Snapshot MISSING = new Snapshot("missing", false);
    private static final Snapshot FIXTURE = new Snapshot("ready", false);
    private static final Snapshot ORIGINAL = new Snapshot("ready", true);
    private static final Snapshot REPLACEMENT = new Snapshot("ready", true);

    static final class Clock implements ClassicPreparation.Timer {
        long now, delay;
        Runnable scheduled;
        boolean reject;
        @Override public long now() { return now; }
        @Override public boolean post(Runnable action, long after) {
            if (reject) return false;
            scheduled = action;
            delay = after;
            return true;
        }
        @Override public void remove(Runnable action) {
            if (scheduled == action) scheduled = null;
        }
        void fire() {
            Runnable action = scheduled;
            scheduled = null;
            action.run();
        }
    }

    final Clock clock = new Clock();
    Snapshot live = MISSING;
    ClassicReadiness.Callback callback;
    int writes, cancels;
    Runnable onWrite = () -> {};
    boolean synchronous, fail;

    @Override public Snapshot current() { return live; }
    @Override public ClassicReadiness.Request prepare(ClassicReadiness.Callback result) {
        if (fail) throw new IllegalStateException();
        callback = result;
        if (synchronous) result.onResult(live);
        return () -> cancels++;
    }

    Preparation page(Preparation.Source source) {
        Preparation result = new Preparation(source, () -> { writes++; onWrite.run(); }, () -> {});
        source.prepare(result);
        return result;
    }

    static void check(boolean state, String failure) {
        if (!state) throw new AssertionError(failure);
    }

    static void deadline() {
        ClassicPreparationProbe w = new ClassicPreparationProbe();
        ClassicPreparation source = new ClassicPreparation(w, w.clock);
        Preparation stalled = w.page(source);
        ClassicReadiness.Callback oldResult = w.callback;
        Runnable oldTimer = w.clock.scheduled;
        check(w.clock.delay == 10_000, "first-use deadline not scheduled in place");
        w.clock.now = 9_999;
        w.clock.fire();
        check(w.clock.delay == 1 && stalled.state() == Preparation.State.PREPARING,
                "early timer ended preparation instead of waiting");
        w.clock.now = 10_000;
        w.clock.fire();
        w.live = ORIGINAL;
        oldResult.onResult(ORIGINAL);
        check(stalled.state() == Preparation.State.CANCELLED && stalled.retryable()
                && w.cancels == 1 && w.writes == 0 && w.clock.scheduled == null,
                "stalled attempt did not retire exactly its ticket and restore Retry");

        Preparation sameOwnerRetry = w.page(source);
        oldTimer.run();
        oldResult.onResult(ORIGINAL);
        check(sameOwnerRetry.state() == Preparation.State.PREPARING && w.writes == 0,
                "old timer or completion took the new attempt");
        w.clock.now = 19_999;
        w.callback.onResult(ORIGINAL);
        check(sameOwnerRetry.state() == Preparation.State.READY && w.writes == 1
                && w.cancels == 1 && w.clock.scheduled == null,
                "valid result one millisecond before the deadline could not enter");
        sameOwnerRetry.detach();

        Preparation callbackFirst = w.page(source);
        Runnable delayedTimer = w.clock.scheduled;
        w.clock.now += ClassicPreparation.TIMEOUT_MS;
        w.callback.onResult(ORIGINAL);
        delayedTimer.run();
        check(callbackFirst.state() == Preparation.State.CANCELLED && w.writes == 1
                && w.cancels == 2 && w.clock.scheduled == null,
                "late callback beat an as-yet-undelivered deadline");

        ClassicPreparationProbe shared = new ClassicPreparationProbe();
        ClassicPreparation first = new ClassicPreparation(shared, shared.clock);
        Clock otherClock = new Clock();
        ClassicPreparation other = new ClassicPreparation(shared, otherClock);
        Preparation firstRun = shared.page(first);
        Preparation otherOwner = shared.page(other);
        shared.clock.now = 10_000;
        shared.clock.fire();
        shared.live = ORIGINAL;
        shared.callback.onResult(ORIGINAL);
        check(firstRun.state() == Preparation.State.CANCELLED
                && otherOwner.state() == Preparation.State.READY && shared.writes == 1
                && shared.cancels == 1 && otherClock.scheduled == null,
                "first-run deadline cancelled another owner's subscription");

        ClassicPreparationProbe noTimer = new ClassicPreparationProbe();
        noTimer.clock.reject = true;
        Preparation rejected = noTimer.page(new ClassicPreparation(noTimer, noTimer.clock));
        check(rejected.retryable() && noTimer.callback == null && noTimer.writes == 0,
                "a dead scheduler started an unowned reader");
    }

    public static void main(String[] args) {
        deadline();
        ClassicPreparationProbe w = new ClassicPreparationProbe();
        Preparation.Source noProvider = ClassicPreparation.forOwner(new Context());
        check(noProvider == Preparation.MISSING, "ordinary build enabled original preparation");
        Preparation unavailable = w.page(noProvider);
        check(unavailable.state() == Preparation.State.UNAVAILABLE, "missing pair was not explicit");
        check(ClassicReadiness.requests == 0 && w.writes == 0, "ordinary route started work or wrote version");

        ClassicPreparation source = new ClassicPreparation(w, w.clock);
        Preparation first = w.page(source);
        w.live = FIXTURE;
        w.callback.onResult(FIXTURE);
        check(first.state() == Preparation.State.UNAVAILABLE && w.writes == 0, "drawing-only fixture admitted");
        first.detach();

        Preparation stale = w.page(source);
        w.live = REPLACEMENT;
        w.callback.onResult(ORIGINAL);
        check(stale.state() == Preparation.State.CANCELLED && w.writes == 0, "old generation advanced M144");

        Preparation paused = w.page(source);
        ClassicReadiness.Callback retired = w.callback;
        int before = w.cancels;
        paused.cancel();
        retired.onResult(REPLACEMENT);
        check(paused.state() == Preparation.State.CANCELLED && w.cancels == before + 1
                && w.writes == 0, "paused owner accepted a late load or retained its ticket");
        check(paused.retryable(), "pause captured an unrecoverable preparation");

        Preparation live = w.page(source);
        retired.onResult(REPLACEMENT);
        check(live.state() == Preparation.State.PREPARING, "retired callback bound to new owner");
        w.callback.onResult(REPLACEMENT);
        check(live.state() == Preparation.State.READY && source.verified() && w.writes == 1,
                "original generation did not complete both stages");
        w.callback.onResult(REPLACEMENT);
        check(w.writes == 1, "duplicate callback rewrote completion");
        w.live = ORIGINAL;
        check(!source.verified(), "Enter accepted a replacement generation before Retry");
        live.detach();

        w.live = MISSING; // A new process cannot use the prior version as readiness.
        ClassicPreparation cold = new ClassicPreparation(w, w.clock);
        check(!cold.verified(), "cold process inherited readiness");
        Preparation reopened = w.page(cold);
        w.live = ORIGINAL;
        w.callback.onResult(ORIGINAL);
        check(reopened.state() == Preparation.State.READY && w.writes == 2, "cold owner did not reload");
        reopened.detach();

        w.onWrite = () -> w.live = REPLACEMENT;
        w.synchronous = true;
        Preparation changed = w.page(cold);
        check(changed.state() == Preparation.State.UNAVAILABLE && !cold.verified(),
                "publication changed during version write but Enter stayed enabled");
        changed.detach();
        w.synchronous = false;

        w.onWrite = () -> { throw new IllegalStateException(); };
        Preparation denied = w.page(cold);
        w.callback.onResult(REPLACEMENT);
        check(denied.state() == Preparation.State.ERROR && denied.retryable(), "write error looked ready");
        denied.detach();
        w.fail = true;
        Preparation broken = w.page(cold);
        check(broken.state() == Preparation.State.ERROR && broken.retryable(), "load error looked ready");
        broken.detach();
        System.out.println("Classic M144 preparation owner controls passed");
    }
}
"""


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicPreparationOwnerTest(unittest.TestCase):
    def test_missing_stale_pause_and_cold_qualification(self):
        compiler = [shutil.which("javac")] if shutil.which("javac") else [
            "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            inputs = []
            for name, data in (("Context.java", CONTEXT), ("Handler.java", HANDLER),
                               ("Looper.java", LOOPER), ("SystemClock.java", CLOCK),
                               ("ClassicReadiness.java", READINESS),
                               ("ClassicPreparationProbe.java", PROBE)):
                path = root / name
                path.write_text(data, encoding="utf-8")
                inputs.append(path)
            compiled = subprocess.run(
                compiler + ["-source", "8", "-target", "8", "-Xlint:-options", "-d", root]
                + inputs + [JAVA / name for name in ("Preparation.java", "ClassicPreparation.java")],
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(
                ["java", "-cp", root, "org.mimikko.launcher.ClassicPreparationProbe"],
                capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("Classic M144 preparation owner controls passed", result.stdout)
