#!/usr/bin/env python3
"""Drive the actual startup ownership callbacks and reminder window against host peers."""
import re
import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

root = Path(sys.argv[1])
source = (root / "src/com/android/launcher3/Launcher.java").read_text()
def block(start, end):
    start = source.index(start)
    return source[start:source.index(end, start)]
resume = block("        applyWallpaperContrast();\n        mHomeResumed = true;", "\n    }")
focus = block("    public void onWindowFocusChanged(boolean hasFocus) {\n", "\n    }") + "\n    }"
binding = block("        setWorkspaceLoading(false);\n        // A model rebind invalidates", "\n    }")
def optional_method(name):
    match = re.search(r"^    private (?:boolean|void) " + name + r"\(", source, re.M)
    if not match:
        return ""
    return source[match.start():source.index("\n    }", match.end()) + len("\n    }")]

owners = optional_method("ownsHomeRoleReminderVisit") + "\n" + optional_method("maybeOfferHomeRoleReminder")
body = """import java.util.function.BooleanSupplier;

public class DefaultHomeVisitProbe extends Base {
    boolean mHomeResumed, mHasFocus, loading = true;
    int opened;
    boolean ready = true, finished, takingTouch, covered;
    Menu mNotesDrawerTouch;
    boolean isHomeWorkspaceReady() { return mHomeResumed && !loading; }
    boolean isFinishing() { return finished; }
    boolean isDestroyed() { return false; }
    class Workspace {
        void ensureOverviewAddPage() {}
        boolean isTouchActive() { return takingTouch; }
    }
OWNERS
    final FirstRun mFirstRun = new FirstRun();
    final Menu mWorkspaceMenu = new Menu();
    final Apps mAppsView = new Apps();
    final Model mModel = new Model();
    final AppsController mAllAppsController = new AppsController();
    boolean shouldShowDiscoveryBounce() {return false;}
    static final class Model {void refreshShortcutsIfRequired() {}}
    static final class AppsController {void showDiscoveryBounce() {}}
    final LauncherCallbacks mLauncherCallbacks = null;
    final Workspace mWorkspace = new Workspace();
    final Widgets mHostedWidgets = new Widgets();
    final Provider mPopupDataProvider = new Provider();
    final ActivityResultInfo mPendingRequestArgs = null;
    ActivityResultInfo mPendingActivityResult;
    HomeSurface mHomeServices, mHomeCompanion;
    void interruptOverviewPageDrop() {}
    void cancelCompanionWorkspaceTouch() {}
    void cancelNotesDrawerTouch() {}
    void applyWallpaperContrast() {}
    void refreshDesktopIconSizing() {}
    void handleActivityResult(int request, int result, Object data) {}
    void setWorkspaceLoading(boolean value) { loading = value; }
    boolean canOpenHomeMenu() { return mHasFocus && mHomeResumed && !loading; }
    class FirstRun {
        void resume() {}
        void offerHomeRoleReminder(BooleanSupplier sameOwner) {
            if (ready && opened == 0 && sameOwner.getAsBoolean()) opened++;
        }
    }
    static class Touch { void cancel() {} }
    static class Batch { void dismiss() {} }
    class Menu {
        boolean hasHomeIntentOverlay() { return covered; }
        final Touch touch = new Touch();
        Batch drawerBatchAdd(){return new Batch();}
        void applyStyle() {}
        void bindDrawerBatch(Object view) {}
    }
    static class Apps { void refreshDrawerLayout() {} Object findViewById(int id){return null;} }
    static class R {static class id {static final int search_container_all_apps = 1;}}
    static class HomeSurface { void setResumed(boolean resumed) {} void refreshWeather() {} }
    static class LauncherCallbacks { void onWindowFocusChanged(boolean focus) {} void finishBindingItems(boolean own) {} void onResume() {} }
    static class ActivityResultInfo { int requestCode, resultCode; Object data; }
    static class Widgets { void reconcile() {} }
    static class Provider {}
    static class NotificationListener { static void setNotificationsChangedListener(Provider p) {} }
    static class LauncherAppState { static final boolean PROFILE_STARTUP = false; }
    static class Trace { static void endSection() {} }
    static class InstallShortcutReceiver {
        static final int FLAG_LOADER_RUNNING = 1, FLAG_ACTIVITY_PAUSED = 2;
        static void disableAndFlushInstallQueue(int reason, Object owner) {}
    }
    void resume() {
RESUME
    }
FOCUS
    void finishBinding() {
BINDING
    }
    static void check(boolean condition, String description) {
        if (!condition) throw new AssertionError(description);
    }
    public static void main(String[] args) {
        var launch = new DefaultHomeVisitProbe();
        launch.resume();
        if (launch.opened != 0) throw new AssertionError("no offer during loading");
        launch.onWindowFocusChanged(true);
        if (launch.opened != 0) throw new AssertionError("no offer until first valid desktop bind");
        launch.finishBinding();
        if (launch.opened != 1) throw new AssertionError("eligible prepared ordinary Home never received the original daily role offer; observed=" + launch.opened);
        launch.onWindowFocusChanged(false);
        launch.onWindowFocusChanged(true);
        check(launch.opened == 1, "no duplicate on the same active visit");
        for (String guard : java.util.List.of("unverified", "finished", "touch", "covered", "defocused")) {
            var blocked = new DefaultHomeVisitProbe();
            switch (guard) {
                case "unverified" -> blocked.ready = false;
                case "finished" -> blocked.finished = true;
                case "touch" -> blocked.takingTouch = true;
                case "covered" -> blocked.covered = true;
            }
            blocked.resume();
            blocked.onWindowFocusChanged(!"defocused".equals(guard));
            blocked.finishBinding();
            check(blocked.opened == 0, guard + " offered a sheet");
        }
        System.out.println("P3 Home-role lifecycle PASS");
    }
}
class Base {public void onWindowFocusChanged(boolean focused){}}
""".replace("RESUME", resume).replace("FOCUS", focus).replace("BINDING", binding).replace("OWNERS", owners)
with TemporaryDirectory(prefix="mimikko-home-role-native-") as directory:
    fixture = Path(directory, "DefaultHomeVisitProbe.java")
    fixture.write_text(body)
    subprocess.run(["java", str(fixture)], check=True, timeout=30)
