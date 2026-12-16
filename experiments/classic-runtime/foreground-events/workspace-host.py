"""Check the actual Home owner seam with synthetic attachments, windows and registration."""
from pathlib import Path
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java"

HOST = """
import java.util.function.BooleanSupplier;
class MotionEvent {}
class ClassicReadiness {
    static class Snapshot {
        boolean original = true;
        boolean isPreparedOriginal() { return original; }
    }
}
class HomeCompanion {
    static class Playback {
        boolean observed;
        int seen, cancelled;
        void setWorkspaceTouchObserved(boolean value) { observed = value; }
        void observeWorkspaceTouch(MotionEvent sample) {
            check(observed);
            seen++;
        }
        void cancelWorkspaceTouch() { cancelled++; }
    }
    class ClassicAttachment {
        final Playback playback = new Playback();
        ClassicReadiness.Snapshot snapshot = new ClassicReadiness.Snapshot();
        boolean resumed = true;
        Object trial;
        ClassicAttachment view() { return this; }
    }
    boolean enabled = true, mounted = true;
    ClassicAttachment classic = new ClassicAttachment();
    boolean canUseClassicTouch(ClassicAttachment view) { return enabled; }
    WorkspaceInput workspaceInput, installed;
    int updates;
    TouchRegistration touchRegistration = (home, input) -> {
        updates++;
        if (home != this || !mounted) return false;
        installed = input;
        return true;
    };
    // PRODUCTION
    static int checks;
    static void check(boolean condition) {
        if (!condition) throw new AssertionError("control " + checks);
        checks++;
    }
    void run() {
        boolean[] current = {true};
        BooleanSupplier window = () -> current[0];
        ClassicAttachment first = classic;
        first.snapshot.original = false;
        updateInput(first, window);
        first.snapshot.original = true;
        first.trial = new Object();
        updateInput(first, window);
        first.trial = null;
        first.resumed = false;
        updateInput(first, window);
        first.resumed = true;
        updateInput(first, null);
        check(updates == 0);
        mounted = false;
        updateInput(first, window);
        check(!first.playback.observed && workspaceInput == null);
        mounted = true;
        updateInput(first, window);
        WorkspaceInput old = installed;
        check(first.playback.observed && installed == workspaceInput);
        for (int i = 0; i < 100; i++) updateInput(first, window);
        check(updates == 2);
        old.observe(new MotionEvent());
        old.cancel();
        check(first.playback.seen == 1 && first.playback.cancelled == 1);
        current[0] = false;
        old.observe(new MotionEvent());
        check(!first.playback.observed && installed == null && first.playback.seen == 1);
        BooleanSupplier resized = () -> true;
        updateInput(first, resized);
        old.cancel();
        old.observe(new MotionEvent());
        check(first.playback.cancelled == 1 && first.playback.seen == 1);
        check(installed != old && first.playback.observed);
        first.snapshot = new ClassicReadiness.Snapshot();
        installed.observe(new MotionEvent());
        check(first.playback.seen == 1 && installed == null);
        updateInput(first, resized);
        old = installed;
        classic = new ClassicAttachment();
        updateInput(classic, () -> true);
        check(!first.playback.observed && classic.playback.observed);
        updateInput(first, null);
        old.observe(new MotionEvent());
        old.cancel();
        installed.observe(new MotionEvent());
        check(classic.playback.seen == 1 && classic.playback.cancelled == 0);
        enabled = false;
        installed.observe(new MotionEvent());
        check(installed == null && !classic.playback.observed && classic.playback.seen == 1);
        System.out.println("PASS: " + checks + " synthetic Home registration controls");
    }
    public static void main(String[] args) { new HomeCompanion().run(); }
}
"""


def main():
    source = SOURCE.read_text(encoding="utf-8")
    adapter = source[source.index("public interface TouchRegistration"):source.index("    boolean canReact()")]
    with tempfile.TemporaryDirectory() as tmp:
        test = Path(tmp) / "HomeCompanion.java"
        test.write_text(HOST.replace("// PRODUCTION", adapter), encoding="utf-8")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-encoding", "UTF-8",
                        "-d", tmp, test], check=True)
        subprocess.run(["java", "-cp", tmp, "HomeCompanion"], check=True)


if __name__ == "__main__":
    main()
