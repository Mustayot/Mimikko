package com.android.launcher3;

import static com.android.launcher3.DesktopSnapshot.*;

import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.UserHandle;
import android.provider.Settings;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.Toast;

import com.android.launcher3.allapps.AppInfoComparator;
import com.android.launcher3.allapps.search.ClassicDrawerPinyin;
import com.android.launcher3.compat.UserManagerCompat;

import org.mimikko.launcher.assistant.MyAssistantWorkspaceEntry;
import org.mimikko.launcher.companion.HomePages;
import org.mimikko.launcher.discover.Discovery;

import java.lang.ref.WeakReference;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.function.BooleanSupplier;
import java.util.function.Function;
import java.util.function.Predicate;

/** Shortcuts to existing launcher actions, available by button as well as long press. */
public final class WorkspaceMenu {
    private static final String HIDDEN = "drawer.hidden.v1";
    // Only the launching Home may lend its bound rows to the private Settings activity.
    private static final String PREVIEW = "home.menu.preview";
    private static WeakReference<WorkspaceMenu> current = new WeakReference<>(null);
    private final String session = UUID.randomUUID().toString();
    private WeakReference<DesktopTools> preview = new WeakReference<>(null);
    private boolean bound;
    private long explicitDrawerRevision;
    private HomeFloatingButton floating;
    private final ViewTreeObserver.OnPreDrawListener checkFloating = this::updateFloating;

    private final Launcher home;
    private final Discovery discovery;
    private final WallpaperWeeklyHome weeklyWallpaper;
    private final SharedPreferences prefs;
    private final UserManagerCompat users;
    private final DrawerCatalog<AppInfo> catalog;
    private final HiddenAppsUi hider;
    private final HomeShortcutPool shortcuts;
    private final MyAssistantWorkspaceEntry assistantEntry;
    private final HomeOldQuickMenu oldMenu;
    private final DrawerBatchAdd batchAdd;
    private AlertDialog dialog;
    private DesktopBottomPage bottomPage;
    private ViewTreeObserver pendingWorkspaceObserver;
    private ViewTreeObserver.OnWindowFocusChangeListener pendingWorkspaceAction;
    private int workspaceActionGeneration;
    final HomeMenuTouch touch;

    WorkspaceMenu(Launcher home) {
        this.home = home;
        ClassicDrawerPinyin.configure(home);
        touch = new HomeMenuTouch(home, this::showSelected);
        discovery = new Discovery(home);
        weeklyWallpaper = new WallpaperWeeklyHome(home);
        org.mimikko.launcher.planner.ReminderReceiver.recoverOnHome(home);
        prefs = Utilities.getPrefs(home);
        users = UserManagerCompat.getInstance(home);
        catalog = new DrawerCatalog<>(prefs.getStringSet(HIDDEN, Collections.emptySet()));
        hider = new HiddenAppsUi(home, catalog, prefs, HIDDEN, this::key,
                this::canShowHiddenApp, this::isExactLaunchable, this::publish);
        assistantEntry = new MyAssistantWorkspaceEntry(home);
        shortcuts = new HomeShortcutPool(home, this::availableApps, this::key,
                this::isExactLaunchable, this::openAssistantShortcut, this::openWallpaperShortcut);
        oldMenu = new HomeOldQuickMenu(home, this::availableApps, this::key, this::isExactLaunchable,
                this::openSystemSettings, this::openAssistantShortcut, this::openWallpaperShortcut);
        batchAdd = new DrawerBatchAdd(home, this::batchApps, this::isExactLaunchable,
                () -> home.showWorkspace(true));
        WorkspaceMenu previous = current.get();
        current = new WeakReference<>(this);
        if (previous != null) previous.refreshPreview();
    }

    static void attachPreview(Context caller, Intent intent) {
        WorkspaceMenu owner = current.get();
        if (owner != null && owner.home == caller) intent.putExtra(PREVIEW, owner.session);
    }

    static void copyPreview(Intent source, Intent target) {
        String session = source.getStringExtra(PREVIEW);
        if (session != null) target.putExtra(PREVIEW, session);
    }

    static Function<HomeMenuVersion, BaseAdapter> settingsPreviewFor(DesktopTools tools) {
        WorkspaceMenu owner = current.get();
        if (owner == null || owner.home.isFinishing() || owner.home.isDestroyed()
                || !owner.session.equals(tools.getIntent().getStringExtra(PREVIEW))) {
            // A cold or restored Settings activity has no authoritative Home catalog.
            return null;
        }
        owner.preview = new WeakReference<>(tools);
        if (!owner.bound) return null;
        HomeMenuPreferences settings = new HomeMenuPreferences(tools);
        return selected -> HomeMenuDialog.previewRows(selected, settings.showsLabels(),
                owner.oldMenu, owner.shortcuts);
    }

    private List<AppInfo> availableApps() {
        // Home can be paused behind Settings. Check once per profile before binding rows.
        Map<UserHandle, Boolean> available = new HashMap<>();
        List<AppInfo> apps = catalog.visible();
        apps.removeIf(app -> !available.computeIfAbsent(app.user, this::profileAvailable));
        return apps;
    }

    private Map<String, AppInfo> batchApps() {
        Map<String, AppInfo> visible = new java.util.LinkedHashMap<>();
        for (AppInfo app : orderedApps()) {
            String key = key(app);
            if (key != null) visible.put(key, app);
        }
        return visible;
    }

    long explicitDrawerRevision() {
        return explicitDrawerRevision;
    }

    void retireExplicitDrawerVisit() {
        explicitDrawerRevision++;
        home.retireKeyboardDrawerAdd();
    }

    boolean ownsExplicitDrawerApp(AppInfo app, long revision) {
        if (!bound || current.get() != this || revision != explicitDrawerRevision
                || app == null || home.isFinishing() || home.isDestroyed()) return false;
        try {
            return catalog.ownsVisible(key(app), app) && isExactLaunchable(app);
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    void bindDrawerBatch(View container) {
        batchAdd.bind(container);
    }

    DrawerBatchAdd drawerBatchAdd() {
        return batchAdd;
    }

    private boolean profileAvailable(UserHandle user) {
        try {
            return !users.isQuietModeEnabled(user) && users.isUserUnlocked(user);
        } catch (SecurityException unavailable) {
            return false;
        }
    }

    private void refreshPreview() {
        DesktopTools tools = preview.get();
        preview.clear();
        if (tools != null) tools.refreshQuickMenu();
    }

    public static boolean reverse(Launcher launcher) {
        return (DesktopStore.flags(launcher) & REVERSE) != 0;
    }

    void applyStyle() {
        int flags = DesktopStore.flags(home);
        home.getHotseat().getLayout().setBackgroundColor((flags & DOCK_TINT) == 0 ? 0
                : (flags & CLASSIC) == 0 ? 0xb838524e : 0xb865324f);
        // Launcher.findViewById is scoped to the workspace root, not the window content.
        FrameLayout frame = home.getWindow().findViewById(android.R.id.content);
        if (frame == null) return;
        discovery.restore(frame);
        weeklyWallpaper.mount(frame);
        frame.getViewTreeObserver().removeOnPreDrawListener(checkFloating);
        frame.setForeground((flags & WARM) == 0 ? null : HomeTintSettings.layer(home));
        if (floating != null) frame.removeView(floating);
        floating = null;
        if ((flags & FLOAT) != 0) {
            floating = new HomeFloatingButton(home, frame);
            frame.addView(floating);
            frame.getViewTreeObserver().addOnPreDrawListener(checkFloating);
        }
    }

    WallpaperPageTurn wallpaperPageTurn() {
        return weeklyWallpaper.pageTurn;
    }

    void wallpaperPageSettled() {
        weeklyWallpaper.settledPageTurn(android.os.SystemClock.elapsedRealtime());
    }

    void revokeWeeklyWallpaperVisit() {
        weeklyWallpaper.retire();
    }

    boolean hasFloatingModeMenu() {
        return floating != null && floating.hasProxyMenu();
    }

    boolean hasShowingQuickMenu() {
        return dialog instanceof HomeMenuDialog && dialog.isShowing();
    }

    boolean hasHomeIntentOverlay() {
        // Quick Menu and the Bottom Panel are dialogs, not native floating views.
        return hasFloatingModeMenu() || hasShowingQuickMenu()
                || (bottomPage != null && bottomPage.isShowing());
    }

    void retireFloatingModeMenu() {
        if (floating != null) floating.dismissProxyMenu();
    }

    private boolean updateFloating() {
        Workspace page = home.getWorkspace();
        boolean visible = page != null && !home.isWorkspaceLocked() && !home.isAllAppsVisible()
                && !page.isInOverviewMode() && !page.isSwitchingState() && !page.isPageInTransition()
                && !home.getDragController().isDragging() && AbstractFloatingView.getTopOpenView(home) == null;
        if (floating != null) floating.update(visible);
        return true;
    }

    private String key(AppInfo app) {
        if (app.user == null || app.componentName == null) return null;
        return DrawerCatalog.key(users.getSerialNumberForUser(app.user),
                app.componentName.flattenToString());
    }

    void update(List<AppInfo> apps, boolean reset, boolean removed) {
        dismiss(); // Do not keep stale profile labels or a stale inline selection on screen.
        if (reset) {
            catalog.clear();
            bound = true;
        }
        Map<UserHandle, Boolean> available = new HashMap<>();
        // The icon handoff belongs to other launchers. L1 omits it in its own drawer.
        ComponentName entry = new ComponentName(home, org.mimikko.launcher.SetupActivity.class);
        for (AppInfo app : apps) {
            String key = key(app);
            if (key == null || entry.equals(app.componentName)) continue;
            boolean enabled = !removed && available.computeIfAbsent(app.user,
                    user -> !users.isQuietModeEnabled(user) && users.isUserUnlocked(user));
            catalog.update(key, enabled ? app : null);
        }
        publish();
    }

    private void publish() {
        retireExplicitDrawerVisit();
        refreshPreview();
        // Filter before binding: predictions, fast scroll and search share the same visible map.
        home.getAppsView().setApps(catalog.visible());
    }

    void dismiss() {
        closeBottomPanel();
        batchAdd.dismiss();
        touch.cancel();
        discovery.dismiss();
        hider.dismiss();
        if (dialog != null) {
            dialog.dismiss();
            dialog = null;
        }
    }

    void showSelected() {
        showSelected(HomeMenuGesture.Decision.UP);
    }

    private void showSelected(HomeMenuGesture.Decision direction) {
        dismiss();
        dialog = new HomeMenuDialog(home, oldMenu, shortcuts, direction);
        dialog.show();
    }

    private List<AppInfo> orderedApps() {
        List<AppInfo> apps = availableApps();
        apps.removeIf(app -> app.intent == null || app.isDisabled != 0);
        Collections.sort(apps, new AppInfoComparator(home));
        if (reverse(home)) Collections.reverse(apps);
        return apps;
    }

    public boolean show(View source) {
        if (home.isWorkspaceLocked() || home.getDragController().isDragging()
                || home.getWorkspace().isSwitchingState() || home.isAllAppsVisible()) return false;
        dismiss();
        int[] actions = {R.string.home_menu_open, R.string.desktop_bottom_panel,
                R.string.menu_apps, R.string.menu_hidden,
                reverse(home) ? R.string.menu_forward : R.string.menu_reverse,
                R.string.menu_refresh, R.string.menu_pages, R.string.menu_edit, R.string.widget_button_text,
                R.string.desktop_open_notes,
                R.string.discover_title, R.string.discover_gallery, R.string.wallpaper_button_text,
                R.string.home_settings, R.string.desktop_tools};
        if ((DesktopStore.flags(home) & TOOLS_FIRST) != 0) {
            System.arraycopy(actions, 0, actions, 1, actions.length - 1);
            actions[0] = R.string.desktop_tools;
        }
        String[] names = new String[actions.length];
        for (int i = 0; i < actions.length; i++) names[i] = home.getString(actions[i]);
        dialog = new AlertDialog.Builder(home)
                .setTitle(R.string.menu_title)
                .setItems(names, (d, i) -> act(actions[i], source))
                .setNegativeButton(android.R.string.cancel, null).show();
        return true;
    }

    private void act(int action, View source) {
        if (action == R.string.home_menu_open) {
            showSelected();
        } else if (action == R.string.desktop_bottom_panel) {
            View page = currentWorkspacePage();
            requestOnWorkspace(page, () -> showBottomPanel(page, source));
        } else if (action == R.string.desktop_tools) {
            DesktopTools.open(home);
        } else if (action == R.string.discover_title || action == R.string.discover_gallery) {
            discovery.open(action == R.string.discover_gallery);
        } else if (action == R.string.desktop_open_notes) {
            requestOnWorkspace(currentWorkspacePage(), home::openNotesFromMenu);
        } else if (action == R.string.menu_apps) {
            home.showAppsView(true, true);
        } else if (action == R.string.menu_hidden) {
            showHiddenChoices();
        } else if (action == R.string.menu_forward || action == R.string.menu_reverse) {
            try {
                new DesktopStore(home).set(DesktopStore.flags(home) ^ REVERSE);
            } catch (RuntimeException failed) {
                Toast.makeText(home, R.string.tool_failed, Toast.LENGTH_LONG).show();
                return;
            }
            publish();
            home.showAppsView(true, true);
        } else if (action == R.string.menu_refresh) {
            home.getModel().forceReload();
        } else if (action == R.string.menu_pages) {
            showPages();
        } else if (action == R.string.menu_edit || action == R.string.widget_button_text) {
            Workspace workspace = home.getWorkspace();
            if (home.isOnCustomContent()) {
                workspace.setCurrentPage(workspace.getPageIndexForScreenId(HomePages.COMPANION));
            }
            if (action == R.string.widget_button_text) home.onClickAddWidgetButton(source);
            else home.showOverviewMode(true);
        } else if (action == R.string.wallpaper_button_text) {
            home.onClickWallpaperPicker(source);
        } else {
            home.onClickSettingsButton(source);
        }
    }

    private View currentWorkspacePage() {
        Workspace workspace = home.getWorkspace();
        return workspace.getChildAt(workspace.getCurrentPage());
    }

    private boolean canUseBottomPanel(View page) {
        return page != null && page == currentWorkspacePage() && !home.isOnCustomContent()
                && home.canOpenHomeMenu() && !home.getWorkspace().isTouchActive();
    }

    private boolean showBottomPanel(View page, View source) {
        if (bottomPage != null || !canUseBottomPanel(page)) return false;
        DesktopBottomPage candidate = new DesktopBottomPage(home, (owner, action) -> {
            if (bottomPage != owner) return;
            bottomPage = null;
            requestOnWorkspace(page, () -> {
                if (!canUseBottomPanel(page)) return false;
                if (action != null) return openBottomDestination(action);
                if (source != null && source.isShown() && source.isAttachedToWindow()
                        && !source.isInTouchMode()) source.requestFocus();
                return true;
            });
        });
        bottomPage = candidate;
        try {
            candidate.show();
            return true;
        } catch (WindowManager.BadTokenException unavailable) {
            bottomPage = null;
            return false;
        }
    }

    private boolean openBottomDestination(DesktopBottomPageState.Action action) {
        switch (action) {
            case WIDGETS:
                home.onClickAddWidgetButton(home.getWidgetsButton());
                return true;
            case DESKTOP_SETTINGS:
                DesktopTools.open(home);
                return true;
            case CHECK_IN:
                return home.openBottomCheckIn();
            case HIDDEN_APPS:
                showHiddenChoices();
                return true;
            case SYSTEM_SETTINGS:
                return openSystemSettings();
            case HELP:
                return LauncherHelpActivity.open(home);
            default:
                return false;
        }
    }

    boolean openSystemSettings() {
        Intent intent = new Intent(Settings.ACTION_SETTINGS);
        try {
            ResolveInfo target = home.getPackageManager().resolveActivity(intent,
                    PackageManager.MATCH_SYSTEM_ONLY | PackageManager.MATCH_DEFAULT_ONLY);
            if (target == null || target.activityInfo == null) return false;
            home.startActivity(intent.setClassName(target.activityInfo.packageName,
                    target.activityInfo.name));
            return true;
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            return false;
        }
    }

    void closeBottomPanel() {
        cancelWorkspaceAction();
        assistantEntry.dispose();
        DesktopBottomPage current = bottomPage;
        bottomPage = null; // No delayed exit can consume a route after losing ownership.
        if (current != null) current.dismiss();
    }

    private boolean openAssistantShortcut(View source, BooleanSupplier stillPinned) {
        return requestShortcut(source, stillPinned, assistantEntry::open);
    }

    private boolean openWallpaperShortcut(View source, BooleanSupplier stillPinned) {
        return requestShortcut(source, stillPinned, page -> {
            try {
                // Same private M235 as Services. Entry itself neither picks nor sets an image.
                WallpaperSlotsActivity.open(home);
                return true;
            } catch (ActivityNotFoundException | SecurityException unavailable) {
                return false;
            }
        });
    }

    private boolean requestShortcut(View source, BooleanSupplier stillPinned, Predicate<View> open) {
        // Only the currently focused Old or New window may hand off.
        AlertDialog active = dialog;
        Workspace workspace = home.getWorkspace();
        if (!(active instanceof HomeMenuDialog) || !active.isShowing()
                || active.getWindow() == null || source == null || !source.isAttachedToWindow()
                || !source.isShown() || !source.hasWindowFocus() || workspace.hasWindowFocus()
                || source.getRootView() != active.getWindow().getDecorView()) {
            return false;
        }
        View page = currentWorkspacePage();
        return requestOnWorkspace(page, () -> !home.isOnCustomContent() && home.canOpenHomeMenu()
                && !workspace.isTouchActive() && page.isAttachedToWindow() && page.isShown()
                && page.hasWindowFocus() && stillPinned.getAsBoolean() && open.test(page));
    }

    private boolean requestOnWorkspace(View page, BooleanSupplier action) {
        // Native dialog dismissal returns focus asynchronously. A request is scoped to the
        // same Workspace page and canceled on rebind, Home intent, or Activity pause.
        cancelWorkspaceAction();
        if (page == null) return false;
        Workspace workspace = home.getWorkspace();
        ViewTreeObserver observed = workspace.getViewTreeObserver();
        if (!observed.isAlive()) return false;
        int generation = workspaceActionGeneration;
        pendingWorkspaceObserver = observed;
        pendingWorkspaceAction = focused -> {
            if (!focused || generation != workspaceActionGeneration) return;
            cancelWorkspaceAction();
            if (!home.isDestroyed() && !home.isFinishing() && page == currentWorkspacePage()
                    && !action.getAsBoolean()) {
                Toast.makeText(home, R.string.tool_unavailable, Toast.LENGTH_SHORT).show();
            }
        };
        observed.addOnWindowFocusChangeListener(pendingWorkspaceAction);
        if (workspace.hasWindowFocus()) pendingWorkspaceAction.onWindowFocusChanged(true);
        return true;
    }

    private void cancelWorkspaceAction() {
        workspaceActionGeneration++;
        if (pendingWorkspaceObserver != null && pendingWorkspaceObserver.isAlive()) {
            pendingWorkspaceObserver.removeOnWindowFocusChangeListener(pendingWorkspaceAction);
        }
        pendingWorkspaceObserver = null;
        pendingWorkspaceAction = null;
    }

    private void showPages() {
        Workspace workspace = home.getWorkspace();
        List<Long> ids = new java.util.ArrayList<>(workspace.getScreenOrder());
        ids.removeIf(id -> id < 0 && id != HomePages.SERVICE);
        String[] labels = new String[ids.size()];
        int number = 0;
        for (int i = 0; i < ids.size(); i++) {
            long id = ids.get(i);
            labels[i] = id == HomePages.SERVICE ? home.getString(R.string.service_title)
                    : id == HomePages.COMPANION ? home.getString(R.string.menu_companion)
                    : home.getString(R.string.menu_page, ++number);
        }
        dialog = new AlertDialog.Builder(home).setTitle(R.string.menu_pages)
                .setItems(labels, (d, i) -> {
                    long id = ids.get(i);
                    if (workspace.getScreenWithId(id) != null) workspace.snapToScreenId(id);
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private boolean canShowHiddenApp(AppInfo app) {
        if (app.componentName == null || app.user == null || app.isDisabled != 0
                || app instanceof PromiseAppInfo) return false;
        return profileAvailable(app.user);
    }

    private boolean isExactLaunchable(AppInfo app) {
        if (!canShowHiddenApp(app)) return false;
        try {
            LauncherApps launcherApps = home.getSystemService(LauncherApps.class);
            if (launcherApps == null) return false;
            for (LauncherActivityInfo item : launcherApps.getActivityList(
                    app.componentName.getPackageName(), app.user)) {
                if (app.user.equals(item.getUser()) && app.componentName.equals(item.getComponentName())) {
                    return true;
                }
            }
        } catch (RuntimeException unavailable) {
            return false;
        }
        return false;
    }

    void showHiddenChoices() {
        dismiss();
        hider.show();
    }
}
