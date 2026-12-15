#!/usr/bin/env python3
"""Exercise the patched P7 policy and native UI-state bit handling with synthetic colors."""
from pathlib import Path
import subprocess
import sys
import tempfile


def method(source, signature):
    start = source.index("    " + signature + " {\n")
    return source[start:source.index("\n    }", start) + len("\n    }")]


JAVA = """
final class P7ContrastProbe {
    static final class Build {
        static final class VERSION { static int SDK_INT; }
    }
    static final class R {
        static final class attr {
            static final int isWorkspaceDarkText = 1;
        }
    }
    static final class Themes {
        static boolean getAttrBoolean(P7ContrastProbe context, int attr) {
            if (attr != R.attr.isWorkspaceDarkText) throw new AssertionError("wrong theme attribute");
            return context.inherited;
        }
    }
    static final class WallpaperColorInfo {
        final boolean hint;
        WallpaperColorInfo(boolean hint) { this.hint = hint; }
        static WallpaperColorInfo getInstance(P7ContrastProbe context) {
            return new WallpaperColorInfo(context.hint);
        }
        boolean supportsDarkText() { return hint; }
    }
    static final class WallpaperBehaviorSettings {
        static boolean adapt(P7ContrastProbe context) { return context.adapt; }
$MARKS
    }
    static final class Overview {
        boolean dark;
        void setWallpaperDarkMarks(boolean value) { dark = value; }
    }
    static final class Utilities {
        static final boolean ATLEAST_OREO = true;
    }
    static final class View {
        static final int SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR = 16;
        static final int SYSTEM_UI_FLAG_LIGHT_STATUS_BAR = 8192;
        static final int IMMERSIVE_UNRELATED = 0x10000;
        int flags = IMMERSIVE_UNRELATED;
        int getSystemUiVisibility() { return flags; }
        void setSystemUiVisibility(int value) { flags = value; }
    }
    static final class Window {
        final View decor = new View();
        View getDecorView() { return decor; }
    }
    static final class SystemUiController {
        static final int UI_STATE_BASE_WINDOW = 0;
        static final int UI_STATE_ALL_APPS = 1;
        static final int FLAG_LIGHT_NAV = 1;
        static final int FLAG_DARK_NAV = 2;
        static final int FLAG_LIGHT_STATUS = 4;
        static final int FLAG_DARK_STATUS = 8;
        final Window mWindow = new Window();
        final int[] mStates = new int[4];
$CONTROLLER
    }

    boolean inherited, adapt, hint;
    final Overview mOverviewHeader = new Overview();
    final SystemUiController ui = new SystemUiController();
    SystemUiController getSystemUiController() { return ui; }
$LAUNCHER

    void expect(boolean statusDark, boolean navDark, boolean overviewDark, String label) {
        int flags = ui.mWindow.decor.flags;
        if (((flags & View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR) != 0) != statusDark
                || ((flags & View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR) != 0) != navDark
                || mOverviewHeader.dark != overviewDark
                || (flags & View.IMMERSIVE_UNRELATED) == 0) {
            throw new AssertionError(label + ": flags=" + flags + ", overview=" + mOverviewHeader.dark);
        }
    }

    public static void main(String[] args) {
        P7ContrastProbe instance = new P7ContrastProbe();
        instance.inherited = true;
        instance.applyWallpaperContrast();
        instance.expect(true, true, false, "K35 OFF must inherit dark status and nav glyphs");

        for (int mask = 0; mask < 16; mask++) {
            instance.inherited = (mask & 1) != 0;
            instance.adapt = (mask & 2) != 0;
            Build.VERSION.SDK_INT = (mask & 4) != 0 ? 31 : 30;
            instance.hint = (mask & 8) != 0;
            // Express the contract independently: only masks 14 and 15 have an explicit
            // user opt-in, supported public hint API and a positive light wallpaper hint.
            boolean explicitLight = mask >= 14;
            boolean inheritedDark = (mask % 2) != 0;
            instance.applyWallpaperContrast();
            instance.expect(inheritedDark || explicitLight, inheritedDark, explicitLight,
                    "contrast case " + mask);
        }

        instance.ui.updateUiState(SystemUiController.UI_STATE_ALL_APPS,
                SystemUiController.FLAG_DARK_NAV | SystemUiController.FLAG_DARK_STATUS);
        instance.applyWallpaperContrast();
        instance.expect(false, false, true, "base settings must not override the existing All Apps state");
        instance.ui.updateUiState(SystemUiController.UI_STATE_ALL_APPS, 0);
        instance.expect(true, true, true, "closing All Apps restores the latest base contrast");

        System.out.println("P7 contrast: 16 inherited/opt-in/API/hint combinations, unchanged nav and overlay priority passed");
    }
}
"""


def main(generated):
    launcher = (generated / "Launcher.java").read_text()
    controller = (generated / "util/SystemUiController.java").read_text()
    settings = Path("app/src/main/java/com/android/launcher3/WallpaperBehaviorSettings.java").read_text()
    code = JAVA.replace("$LAUNCHER", method(launcher, "private void applyWallpaperContrast()"))
    code = code.replace("$CONTROLLER", method(controller, "public void updateUiState(int uiState, int flags)"))
    code = code.replace("$MARKS", method(settings, "static boolean useDarkMarks(boolean enabled, boolean platformSupportsHints, boolean lightHint)"))
    with tempfile.TemporaryDirectory(prefix="mimikko-p7-contrast-") as directory:
        path = Path(directory, "P7ContrastProbe.java")
        path.write_text(code)
        subprocess.run(["java", str(path)], check=True)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-p7-contrast-probe.py path/to/generated/src/com/android/launcher3")
    main(Path(sys.argv[1]))
