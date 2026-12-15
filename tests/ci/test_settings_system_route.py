"""Exercise the exact M150 to offline M157 launch paths with Intent doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


FILE = (Path(__file__).resolve().parents[2]
        / "app/src/main/java/com/android/launcher3/DesktopTools.java")
HARNESS = """
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

final class SettingsRouteProbe {
    static final String DEFAULT_HELP = "private-help";
    static final class Settings {
        static final String ACTION_HOME_SETTINGS = "home";
        static final String ACTION_MANAGE_DEFAULT_APPS_SETTINGS = "default-apps";
        static final String ACTION_SETTINGS = "system";
    }
    static final class R {
        static final class string { static final int tool_unavailable = 1; }
    }
    static final class Intent {
        final String action;
        Intent(String action) { this.action = action; }
    }
    static final class ActivityNotFoundException extends RuntimeException { }
    final List<String> opened = new ArrayList<>();
    final List<String> denied = new ArrayList<>();

    void startActivity(Intent intent) {
        opened.add(intent.action);
        int failure = denied.indexOf(intent.action);
        if (failure == 0) throw new ActivityNotFoundException();
        if (failure > 0) throw new SecurityException();
    }
    void openPanel(String panel) { opened.add(panel); }
    void message(int id) {
        if (id != R.string.tool_unavailable) throw new AssertionError("wrong error");
        opened.add("unavailable");
    }

$METHODS

    void expect(String... exact) {
        if (!opened.equals(Arrays.asList(exact))) {
            throw new AssertionError("expected " + Arrays.asList(exact) + ", got " + opened);
        }
        opened.clear();
    }

    public static void main(String[] args) {
        SettingsRouteProbe owner = new SettingsRouteProbe();
        owner.openDefaultHome();
        owner.expect("home");

        owner.denied.add("home");
        owner.openDefaultHome();
        owner.expect("home", "private-help");

        owner.openDefaultApps(); // A separate tap inside the fallback pane.
        owner.expect("default-apps");

        owner.denied.add("default-apps");
        owner.openDefaultApps();
        owner.expect("default-apps", "system");

        owner.denied.add("system");
        owner.openDefaultApps();
        owner.expect("default-apps", "system", "unavailable");

        owner.denied.clear();
        owner.denied.add("unrelated");
        owner.denied.add("home");
        owner.openDefaultHome();
        owner.expect("home", "private-help"); // SecurityException, not just a missing handler.
    }
}
"""


@unittest.skipUnless(shutil.which("java"), "JDK required")
class SettingsSystemRouteTest(unittest.TestCase):
    def test_fallback_is_separate_and_system_attempts_are_ordered(self):
        source = FILE.read_text(encoding="utf-8")
        methods = []
        for signature in ("void openDefaultHome()", "void openDefaultApps()",
                          "boolean launchSystem(Intent intent)"):
            start = source.index("    private " + signature + " {")
            end = source.index("\n    }", start) + len("\n    }")
            methods.append(source[start:end])
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "SettingsRouteProbe.java"
            probe.write_text(HARNESS.replace("$METHODS", "\n\n".join(methods)), encoding="utf-8")
            subprocess.run(["java", str(probe)], check=True)
