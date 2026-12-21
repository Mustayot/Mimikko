"""Host a slice of the exact pinned Launcher and BubbleTextView dock sizing callbacks."""
import argparse
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
SRC = Path("src/com/android/launcher3")
PIN = "51722a312d590cd591ae53a87dcf13c113e8407d"

JAVA = r"""
package com.android.launcher3;
import java.util.ArrayList;

final class NativeDockSizeProbe {
    static int checks;
    static void check(boolean ok, String message) {
        if (!ok) throw new AssertionError(message);
        checks++;
    }

    public static void main(String[] args) {
        DesktopIconPreferences.saved = DesktopIconSizing.NORMAL;
        Launcher home = new Launcher();
        Bubble icon = new Bubble(home, Bubble.DISPLAY_WORKSPACE);
        icon.tag = new ShortcutInfo(LauncherSettings.Favorites.CONTAINER_HOTSEAT);
        icon.measure(70, 80);
        check(icon.icon == 54 && !icon.applied, "100% preserves native dock metrics");

        DesktopIconPreferences.saved = new DesktopIconSizing(125, 75);
        icon.measure(70, 80);
        check(icon.icon == 54 && !icon.applied, "unowned Home instance read a transient setting");
        home.mHomeResumed = true;
        home.refreshDesktopIconSizing();
        home.refreshDesktopIconSizing();
        home.mWorkspace.run();
        check(home.recreates == 1, "owned Settings return did not recreate once");

        // Recreation in the app reads the same committed sizing on the next instance.
        Launcher next = new Launcher();
        icon = new Bubble(next, Bubble.DISPLAY_WORKSPACE);
        icon.tag = new ShortcutInfo(LauncherSettings.Favorites.CONTAINER_HOTSEAT);
        icon.measure(70, 80);
        check(icon.icon == 67 && icon.label == 0 && icon.gap == 0
                && !icon.shouldTextBeVisible(), "M163 did not resize native dock shortcut");
        icon.measure(47, 80);
        check(icon.icon == 47 && icon.label == 0, "icon crossed the narrow dock cell");
        icon.measure(80, 49);
        check(icon.icon == 49 && icon.label == 0, "icon crossed the short dock cell");
        icon.tag.container = LauncherSettings.Favorites.CONTAINER_DESKTOP;
        icon.measure(80, 100);
        check(icon.icon == 67 && icon.label == 9 && icon.gap == 8,
                "dock-to-Home move retained an invisible label or lost the workspace sizing");
        icon.tag.container = LauncherSettings.Favorites.CONTAINER_HOTSEAT;
        icon.measure(80, 100);
        check(icon.icon == 67 && icon.label == 0 && icon.gap == 0,
                "Home-to-dock move changed label policy");

        icon.mDesktopSizingDisplay = Bubble.DISPLAY_ALL_APPS;
        icon.measure(80, 100);
        check(icon.icon == 54 && icon.label == 13 && !icon.applied,
                "drawer or incompatible display retained desktop scale");
        icon.mDesktopSizingDisplay = Bubble.DISPLAY_WORKSPACE;
        icon.parentIsFolderIcon = true;
        icon.measure(80, 100);
        check(icon.icon == 54 && !icon.applied, "closed folder title took dock metrics");

        DesktopIconPreferences.saved = new DesktopIconSizing(100, 125);
        Bubble labelOnly = new Bubble(new Launcher(), Bubble.DISPLAY_WORKSPACE);
        labelOnly.tag = new ShortcutInfo(LauncherSettings.Favorites.CONTAINER_HOTSEAT);
        labelOnly.measure(40, 40);
        check(labelOnly.icon == 54 && labelOnly.label == 13 && !labelOnly.applied
                && !labelOnly.shouldTextBeVisible(), "label-only setting changed dock presentation");
        labelOnly.tag.container = LauncherSettings.Favorites.CONTAINER_DESKTOP;
        labelOnly.measure(100, 100);
        check(labelOnly.icon == 54 && labelOnly.label == 16 && labelOnly.applied,
                "label slider no longer reaches independently visible Home labels");

        DesktopIconPreferences.saved = new DesktopIconSizing(75, 125);
        Bubble cold = new Bubble(new Launcher(), Bubble.DISPLAY_WORKSPACE);
        cold.tag = new ShortcutInfo(LauncherSettings.Favorites.CONTAINER_HOTSEAT);
        cold.measure(100, 100);
        check(cold.icon == 40 && cold.label == 0, "cold Home did not restore dock icon setting");

        Launcher retired = new Launcher();
        DesktopIconPreferences.saved = DesktopIconSizing.NORMAL;
        retired.refreshDesktopIconSizing();
        retired.mWorkspace.run();
        check(retired.recreates == 0, "retired Settings callback recreated Home");
        Launcher destroyed = new Launcher();
        destroyed.mHomeResumed = true;
        DesktopIconPreferences.saved = new DesktopIconSizing(125, 75);
        destroyed.refreshDesktopIconSizing();
        destroyed.destroyed = true;
        destroyed.mWorkspace.run();
        check(destroyed.recreates == 0, "destroyed launcher consumed a resize callback");
        System.out.println(checks + " native sizing/return controls PASS");
    }
}
final class LauncherSettings {
    static final class Favorites {
        static final long CONTAINER_DESKTOP = -100, CONTAINER_HOTSEAT = -101;
    }
}
class ItemInfo {
    long container;
    ItemInfo(long container) { this.container = container; }
}
final class ShortcutInfo extends ItemInfo {
    ShortcutInfo(long container) { super(container); }
}
class View {
    Object getTag() { return null; }
}
final class FolderIcon extends View {}
class TypedValue { static final int COMPLEX_UNIT_PX = 0; }
final class DesktopIconPreferences {
    static DesktopIconSizing saved;
    static DesktopIconSizing read(Launcher ignored) { return saved; }
}
final class Workspace {
    final ArrayList<Runnable> queue = new ArrayList<>();
    void post(Runnable r) { queue.add(r); }
    void run() { for (Runnable r: queue) r.run(); queue.clear(); }
}
final class Launcher {
    final DesktopIconSizing mDesktopIconSizing;
    boolean mHomeResumed, mDesktopIconRecreating, destroyed;
    int recreates;
    final Workspace mWorkspace = new Workspace();
    boolean isFinishing() { return false; }
    boolean isDestroyed() { return destroyed; }
    void recreate() { recreates++; }
    Launcher() { $INITIAL_READ }
    void refreshDesktopIconSizing() $RETURN
    DesktopIconSizing desktopIconSizing() { return mDesktopIconSizing; }
}
final class Bubble extends View {
    static final int DISPLAY_WORKSPACE = 0, DISPLAY_ALL_APPS = 1, DISPLAY_FOLDER = 2;

    final Launcher mLauncher;
    int mDesktopSizingDisplay;
    final int mDefaultIconSize = 54, mDesktopBaseLabel = 13, mDesktopBasePadding = 8;
    final float mDesktopFontHeight = 1.2f;
    final boolean mDrawerDisplay = false, mCenterVertically = true;
    int icon = 54, mIconSize = 54, label = 13, gap = 8;
    boolean mDesktopSizeApplied, parentIsFolderIcon, applied;
    ShortcutInfo tag;
    Bubble(Launcher launcher, int display) { mLauncher = launcher; mDesktopSizingDisplay = display; }
    @Override Object getTag() { return tag; }
    View getParent() { return parentIsFolderIcon ? new FolderIcon() : null; }
    int getPaddingLeft() { return 0; }
    int getPaddingRight() { return 0; }
    int getPaddingTop() { return 0; }
    int getPaddingBottom() { return 0; }
    int getTextSize() { return label; }
    void setTextSize(int units, int px) { label = px; }
    int getCompoundDrawablePadding() { return gap; }
    void setCompoundDrawablePadding(int px) { gap = px; }
    void setMeasuredIconSize(int px) { icon = mIconSize = px; }
    void measure(int widthMeasureSpec, int heightMeasureSpec) {
        $MEASURE
        applied = mDesktopSizeApplied;
    }
    $METHODS
    static final class MeasureSpec {
        static final int UNSPECIFIED = 0, EXACTLY = 1;
        static int getMode(int ignored) { return EXACTLY; }
        static int getSize(int v) { return v; }
    }
}
final class com { static final class android { static final class launcher3 {
    static final class allapps { static final class DrawerColumns {
        static int fitIcon(int icon, int w, int pad) { return Math.min(icon, w - pad); }
    } }
} } }
"""


def method(source, signature):
    begin = source.index("    " + signature)
    return source[begin:source.index("\n    }", begin) + 6]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pinned", type=Path)
    parser.add_argument("--settled-dock", action="store_true",
                        help="negative control retaining the previous workspace-only target scope")
    arg = parser.parse_args()
    head = subprocess.check_output(["git", "-C", str(arg.pinned), "rev-parse", "HEAD"],
                                   text=True).strip()
    if head != PIN:
        parser.error("Use the exact pinned Launcher3 source with the maintained overlay applied.")
    native = arg.pinned / SRC
    bubble = (native / "BubbleTextView.java").read_text(encoding="utf-8")
    launcher = (native / "Launcher.java").read_text(encoding="utf-8")
    if arg.settled_dock:
        snippet = "container == LauncherSettings.Favorites.CONTAINER_DESKTOP"
        tagged = snippet + "\n                        || container == LauncherSettings.Favorites.CONTAINER_HOTSEAT"
        assert bubble.count(tagged) == 1
        bubble = bubble.replace(tagged, snippet)
    start = bubble.index("        DesktopIconSizing desktop = isDesktopSizingTarget()")
    end = bubble.index("        if (mCenterVertically)", start)
    projection = "\n".join(method(bubble, signature) for signature in (
        "private boolean isDesktopSizingTarget(", "private void updateDesktopSizing(",
        "private void setDesktopMetrics(", "private static int availableCellDimension(",
        "public boolean shouldTextBeVisible(",
    ))
    read = "mDesktopIconSizing = DesktopIconPreferences.read(this);"
    assert launcher.count(read) == 1
    resume = method(launcher, "private void refreshDesktopIconSizing()")
    java = (JAVA.replace("$MEASURE", bubble[start:end])
            .replace("$INITIAL_READ", read)
            .replace("$RETURN", resume[resume.index("{"):])
            .replace("$METHODS", projection))
    with tempfile.TemporaryDirectory() as work:
        out = Path(work)
        source = out / "NativeDockSizeProbe.java"
        source.write_text(java, encoding="utf-8")
        real = ROOT / "app/src/main/java/com/android/launcher3/DesktopIconSizing.java"
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work,
                        str(real), str(source)], check=True, timeout=30)
        subprocess.run(["java", "-cp", work, "com.android.launcher3.NativeDockSizeProbe"],
                       check=True, timeout=30)


if __name__ == "__main__":
    main()
