package com.android.launcher3;

import static com.android.launcher3.DesktopSnapshot.*;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.provider.Settings;
import android.view.View;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.allapps.DrawerLayoutSettings;

import org.mimikko.launcher.LauncherInfoEditor;
import org.mimikko.launcher.planner.ManagedNotesArchive;
import org.mimikko.launcher.planner.ManagedNotesBackup;
import org.mimikko.launcher.planner.PlannerActivity;

import java.io.IOException;
import java.io.InputStream;
import java.util.concurrent.ForkJoinPool;
import java.util.concurrent.atomic.AtomicBoolean;

/** Private launcher settings and maintained local tools. */
public final class DesktopTools extends Activity {
    private static final String LOCAL_TOOLS = "local_tools";
    private static final String ICON_PACK_HOME_CALLER = "icon_pack_home_caller";
    private static final String SNAPSHOT_PANEL = "snapshot_panel";
    private static final String NEW_BACKUP = "new_backup";
    private static final String DRAWER_LAYOUT = "drawer_layout";
    private static final String SCROLL_EFFECTS = "scroll_effects";
    private static final String DESKTOP_SIZING = "desktop_sizing";
    private static final String QUICK_MENU = "quick_menu";
    private static final String WALLPAPER_BEHAVIOR = "wallpaper_behavior";
    private static final String ABOUT = "launcher_about";
    private static final String DEFAULT_HELP = "default_home_help";
    private static final String HOME_TINT = "home_tint";
    private static final String FLOAT_CONTROLS = "float_controls";
    private static final String SETTINGS_THEME = "settings_theme";
    private static final String PROFILE_DRAFT = "local_profile_draft";
    // Save request codes are the selected section mask. The open request is disjoint.
    private static final int LOAD = 10;
    private static final int DOCK_ART = 11;
    private DockChooser dockChooser;
    private static final String PICKER = "snapshot.request";
    private int pending;
    private final IconPackSettings iconPacks = new IconPackSettings(this, this::returnFromIconPack);
    static final int[] SNAPSHOT_SETTING_LABELS = {R.string.style_classic, R.string.style_dock,
            R.string.menu_reverse, R.string.style_fast, R.string.style_first,
            R.string.style_hide, R.string.style_warm, R.string.style_float};

    private LinearLayout body;
    private BackupShelfView backupShelf;
    private LinearLayout backupList;
    private DesktopRestorePanel restorePanel;
    private FrameLayout settingsViewport;
    private ScrollView settingsScroll;
    private int backupScroll;
    private boolean foreground;
    private AtomicBoolean wallpaperRestoreLease;
    private boolean restoreNotesSecure, restorePrivateNotes;
    private long wallpaperFocusEpoch;
    private SettingsThemeSurface themeSurface;
    private DefaultHomeNotice homeNotice;
    private HomeTintSettings tintPanel;
    private SettingsThemePanel themePanel;
    private DesktopSizingSettings desktopSizing;
    private LayoutPreference.PanelVisit layoutChoices;
    private NewBackupForm newBackup;
    private boolean working;
    private HomeMenuSettings quickMenu;
    private LauncherInfoEditor profile;

    public static void open(Context context) {
        Intent intent = new Intent(context, DesktopTools.class);
        if (context instanceof Launcher) intent.putExtra(ICON_PACK_HOME_CALLER, true);
        WorkspaceMenu.attachPreview(context, intent);
        context.startActivity(intent);
    }

    /** P9 and Mine open the selector directly in the caller's current task. */
    public static boolean openSettingsTheme(Activity owner) {
        try {
            owner.startActivity(new Intent(owner, DesktopTools.class).putExtra(SETTINGS_THEME, true));
            return true;
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            return false;
        }
    }

    /** The local destination of the original New shortcut /eys_shield/settings. */
    public static void openEyeComfort(Context context) {
        context.startActivity(new Intent(context, DesktopTools.class).putExtra(HOME_TINT, true));
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        if (getIntent().getBooleanExtra(ABOUT, false)) {
            LauncherAbout.bind(this);
            return;
        }
        if (saved != null) pending = saved.getInt(PICKER);
        // Old save picker states contained section masks. NewBackupForm owns creation now.
        if (pending != LOAD && pending != DOCK_ART) pending = 0;
        if (getIntent().getBooleanExtra(NEW_BACKUP, false)) {
            Object retained = getLastNonConfigurationInstance();
            newBackup = new NewBackupForm(this, saved, retained instanceof NewBackupForm.ExportJob
                    ? (NewBackupForm.ExportJob) retained : null);
            return;
        }
        setContentView(R.layout.launcher_settings_shell);
        ImageButton back = findViewById(R.id.launcher_settings_back);
        if (getResources().getBoolean(R.bool.launcher_settings_original_art)) {
            back.setImageResource(R.drawable.launcher_settings_up);
        }
        back.setOnClickListener(view -> {
            if (themePanel != null || restorePanel != null) onBackPressed();
            else finish();
        });
        body = findViewById(R.id.launcher_settings_content);
        settingsViewport = findViewById(R.id.launcher_settings_viewport);
        settingsScroll = findViewById(R.id.launcher_settings_scroll_area);
        themeSurface = new SettingsThemeSurface(this, settingsViewport,
                (View) findViewById(R.id.launcher_settings_heading).getParent());
        render();
        if (saved != null && getIntent().getBooleanExtra(LOCAL_TOOLS, false)) {
            Bundle draft = saved.getBundle(PROFILE_DRAFT);
            if (draft != null) editProfile(draft);
        }
    }

    @Override protected void onDestroy() {
        if (newBackup != null) newBackup.close();
        retireRestore(); // An accepted model transaction may finish, but never updates this view.
        if (tintPanel != null) tintPanel.close();
        if (themePanel != null) themePanel.close();
        if (themeSurface != null) themeSurface.close();
        if (profile != null) profile.dismiss();
        if (dockChooser != null) dockChooser.close();
        super.onDestroy();
    }

    @Override protected void onStart() {
        super.onStart();
        if (getIntent().getBooleanExtra(QUICK_MENU, false) && body != null) bindQuickMenu();
        if (newBackup != null) newBackup.start();
        if (backupShelf != null && restorePanel == null) backupShelf.refresh();
    }

    @Override protected void onStop() {
        if (quickMenu != null) {
            quickMenu.stop();
            body.removeAllViews();
            quickMenu = null;
        }
        if (newBackup != null) newBackup.stop();
        super.onStop();
    }

    void refreshQuickMenu() {
        if (quickMenu == null || isFinishing() || isDestroyed()) return;
        quickMenu.replacePagePreview(WorkspaceMenu.settingsPreviewFor(this));
    }

    private void bindQuickMenu() {
        quickMenu = new HomeMenuSettings(this, () -> {}, null);
        body.addView(quickMenu.controls(true));
        themeSurface.onBackgroundChanged(custom -> {
            if (quickMenu != null) quickMenu.setPageBackground(custom);
        });
        refreshQuickMenu();
    }

    @Override public Object onRetainNonConfigurationInstance() {
        return newBackup == null ? super.onRetainNonConfigurationInstance() : newBackup.retain();
    }

    @Override public void onBackPressed() {
        if (restorePanel != null) {
            restorePanel.back();
            return;
        }
        if (themePanel != null && themePanel.back()) return;
        if (newBackup != null && newBackup.backNotes()) return;
        if (newBackup == null || !newBackup.busy()) super.onBackPressed();
    }

    @Override protected void onResume() {
        super.onResume();
        foreground = true;
        if (newBackup != null) newBackup.resume();
        iconPacks.resume();
        if (backupShelf != null && restorePanel == null) backupShelf.resume();
        if (themeSurface != null) themeSurface.resume();
        if (homeNotice != null) homeNotice.refresh();
        if (desktopSizing != null) desktopSizing.resume();
        if (layoutChoices != null) layoutChoices.resume();
        if (tintPanel != null) tintPanel.resume();
        if (themePanel != null) themePanel.setForeground(true);
    }

    @Override protected void onPause() {
        foreground = false;
        if (newBackup != null) newBackup.pause();
        interruptNotesRestore();
        revokeWallpaperRestore();
        iconPacks.pause();
        if (themeSurface != null) themeSurface.invalidate();
        if (backupShelf != null) backupShelf.pause();
        if (themePanel != null) themePanel.setForeground(false);
        if (desktopSizing != null) desktopSizing.saveChanges();
        if (layoutChoices != null) layoutChoices.pause();
        if (tintPanel != null) tintPanel.pause();
        super.onPause();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (newBackup != null) newBackup.focusChanged(focused);
        if (!focused) {
            interruptNotesRestore();
            revokeWallpaperRestore();
        }
        if (tintPanel != null) tintPanel.windowFocusChanged(focused);
        if (themePanel != null) themePanel.windowFocusChanged(focused);
    }

    private void revokeWallpaperRestore() {
        wallpaperFocusEpoch++;
        if (wallpaperRestoreLease != null) wallpaperRestoreLease.set(false);
    }

    private void applyBackground() {
        boolean rose = (DesktopStore.flags(this) & CLASSIC) != 0;
        int paper = rose ? 0xffffedf1 : 0xfffff8ec;
        body.setBackgroundColor(paper);
        if (restorePanel != null) restorePanel.content.setBackgroundColor(paper);
    }

    private void render() {
        if (tintPanel != null) {
            tintPanel.close();
            tintPanel = null;
        }
        body.removeAllViews();

        boolean drawer = getIntent().getBooleanExtra(DRAWER_LAYOUT, false);
        boolean effects = getIntent().getBooleanExtra(SCROLL_EFFECTS, false);
        boolean sizing = getIntent().getBooleanExtra(DESKTOP_SIZING, false);
        boolean localTools = getIntent().getBooleanExtra(LOCAL_TOOLS, false);
        boolean snapshotPanel = getIntent().getBooleanExtra(SNAPSHOT_PANEL, false);
        boolean quick = getIntent().getBooleanExtra(QUICK_MENU, false);
        boolean wallpaper = getIntent().getBooleanExtra(WALLPAPER_BEHAVIOR, false);
        boolean defaultHelp = getIntent().getBooleanExtra(DEFAULT_HELP, false);
        boolean tint = getIntent().getBooleanExtra(HOME_TINT, false);
        boolean floating = getIntent().getBooleanExtra(FLOAT_CONTROLS, false);
        boolean theme = getIntent().getBooleanExtra(SETTINGS_THEME, false);
        TextView heading = findViewById(R.id.launcher_settings_heading);
        heading.setText(theme ? R.string.settings_theme_title
                : quick ? R.string.home_menu_settings_title
                : wallpaper ? R.string.desktop_wallpaper_lab
                : drawer ? R.string.drawer_layout_title
                : effects ? R.string.scroll_settings
                : sizing ? R.string.desktop_sizing_title
                : snapshotPanel ? R.string.launcher_settings_backups
                : defaultHelp ? R.string.launcher_settings_default_home
                : tint ? R.string.tint_title
                : floating ? R.string.floating_settings_title
                : localTools ? R.string.desktop_tools : R.string.launcher_settings_title);
        LauncherSettingsMenu.markHeading(heading);
        if (theme) {
            getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            themePanel = new SettingsThemePanel(this, body, themeSurface::refresh);
            return;
        }
        if (quick) return; // Rebind the live preview on each start.
        if (drawer) {
            layoutChoices = new LayoutPreference.PanelVisit();
            DrawerLayoutSettings.addRow(this, body, layoutChoices);
            return;
        }

        if (wallpaper) {
            layoutChoices = new LayoutPreference.PanelVisit();
            WallpaperBehaviorSettings.bind(this, body, layoutChoices);
            return;
        }

        if (effects) {
            layoutChoices = new LayoutPreference.PanelVisit();
            WorkspaceScrollSettings.bind(this, body, layoutChoices);
            return;
        }

        if (sizing) {
            desktopSizing = new DesktopSizingSettings(this, body);
            return;
        }

        if (defaultHelp) {
            TextView help = new TextView(this);
            help.setText(R.string.home_unavailable);
            int padding = Math.round(16 * getResources().getDisplayMetrics().density);
            help.setPadding(padding, padding, padding, padding);
            body.addView(help);
            tool(R.string.shell_default_settings, this::openDefaultApps);
            return;
        }

        if (tint) {
            tintPanel = new HomeTintSettings(this, body);
            return;
        }

        if (floating) {
            FloatingControlSettings.bind(this, body);
            return;
        }

        if (!localTools && !snapshotPanel) {
            dockChooser = new DockChooser(this);
            LauncherSettingsMenu.bind(this, body, this::openSetting);
            iconPacks.bind(body.findViewById(R.id.launcher_settings_icon_pack));
            homeNotice = new DefaultHomeNotice(this,
                    () -> openSetting(LauncherSettingsMenu.Action.DEFAULT_HOME));
            return;
        }

        if (snapshotPanel) {
            applyBackground();
            backupList = new LinearLayout(this);
            backupList.setOrientation(LinearLayout.VERTICAL);
            body.addView(backupList);
            backupButton(R.string.desktop_save, () -> openPanel(NEW_BACKUP));
            backupButton(R.string.desktop_load, () -> pickLocalDocument(LOAD));
            backupButton(R.string.notes_backup_title, () -> PlannerActivity.openNotesBackup(this));
            backupShelf = new BackupShelfView(this, backupList, this::openDeviceBackup);
            backupButton(android.R.string.cancel, this::finish);
            return;
        }

        // Keep the maintained footer separate from M150. Reuse the same toolbar and
        // kb/kg row structure rather than replacing it with a second settings design.
        group(R.string.launcher_settings_home);
        tool(R.string.launcher_info, () -> editProfile(null));
        tool(R.string.style_title, this::settings);
        tool(R.string.settings_theme_title, () -> openPanel(SETTINGS_THEME));
        tool(R.string.tint_title, () -> openPanel(HOME_TINT));
        tool(R.string.floating_settings_title, () -> openPanel(FLOAT_CONTROLS));
        NotesEdgeSettings.bind(this, body, () -> foreground && !working && pending == 0);
        group(R.string.plan_title);
        tool(R.string.book_title, () -> PlannerActivity.openNotebook(this));
        tool(R.string.roster_title, () -> PlannerActivity.openRoster(this));
        tool(R.string.plan_title, () -> PlannerActivity.open(this));
        group(R.string.launcher_settings_system);
        tool(R.string.photo_title, () -> startActivity(new Intent(this, PhotoActivity.class)));
        tool(R.string.task_settings, () -> openSystem(new Intent(Settings.ACTION_MANAGE_APPLICATIONS_SETTINGS)));
    }

    private void editProfile(Bundle draft) {
        if (profile != null) return;
        LauncherInfoEditor editor = LauncherInfoEditor.open(this, ForkJoinPool.commonPool(), draft);
        if (editor == null) {
            message(draft == null ? R.string.shell_profile_missing : R.string.launcher_info_stale);
            return;
        }
        profile = editor;
        editor.setOnDismissListener(dialog -> {
            if (profile == editor) profile = null;
        });
    }

    private void group(int label) {
        TextView title = (TextView) getLayoutInflater().inflate(R.layout.launcher_settings_category, body, false);
        title.setText(label);
        LauncherSettingsMenu.markHeading(title);
        if (body.getChildCount() != 0) {
            LinearLayout.LayoutParams params = (LinearLayout.LayoutParams) title.getLayoutParams();
            params.topMargin = Math.round(10 * getResources().getDisplayMetrics().density);
        }
        body.addView(title);
    }

    private void tool(int label, Runnable action) {
        View row = getLayoutInflater().inflate(R.layout.launcher_setting_row, body, false);
        ((TextView) row.findViewById(R.id.launcher_setting_title)).setText(label);
        row.findViewById(R.id.launcher_setting_summary).setVisibility(View.GONE);
        row.setContentDescription(getText(label));
        row.setAccessibilityDelegate(new View.AccessibilityDelegate() {
            @Override public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(host, info);
                info.setClassName(Button.class.getName());
            }
        });
        row.setOnClickListener(view -> {
            if (!working && pending == 0 && !isFinishing() && !isDestroyed()) action.run();
        });
        body.addView(row);
    }

    private void returnFromIconPack() {
        if (foreground && getIntent().getBooleanExtra(ICON_PACK_HOME_CALLER, false)
                && !isTaskRoot() && !isFinishing() && !isDestroyed()) finish();
    }

    private void openSetting(LauncherSettingsMenu.Action action) {
        if (working || pending != 0 || isFinishing() || isDestroyed()) return;
        if (action != LauncherSettingsMenu.Action.ICON_PACK
                && action != LauncherSettingsMenu.Action.ICON_CACHE) iconPacks.retire();
        switch (action) {
            case ICON_PACK:
                iconPacks.choose();
                break;
            case ICON_CACHE:
                iconPacks.confirmClear();
                break;
            case ICONS:
                openPanel(DESKTOP_SIZING);
                break;
            case DOCK:
                dockChooser.open(() -> pickLocalDocument(DOCK_ART));
                break;
            case DRAWER:
                openPanel(DRAWER_LAYOUT);
                break;
            case SCROLL:
                openPanel(SCROLL_EFFECTS);
                break;
            case SHORTCUTS:
                Intent settings = new Intent(this, DesktopTools.class).putExtra(QUICK_MENU, true);
                WorkspaceMenu.copyPreview(getIntent(), settings);
                startActivity(settings);
                break;
            case EYE_COMFORT:
                openPanel(HOME_TINT);
                break;
            case DEFAULT_HOME:
                openDefaultHome();
                break;
            case BACKUPS:
                openPanel(SNAPSHOT_PANEL);
                break;
            case LAB:
                openPanel(WALLPAPER_BEHAVIOR);
                break;
            case APP_INFO:
                openSystem(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                        .setData(Uri.fromParts("package", getPackageName(), null)));
                break;
            case ABOUT:
                openPanel(ABOUT);
                break;
            case TOOLS:
                openPanel(LOCAL_TOOLS);
                break;
        }
    }

    private void openPanel(String panel) {
        startActivity(new Intent(this, DesktopTools.class).putExtra(panel, true));
    }

    private void openDefaultHome() {
        // The offline M157 analogue is a separate back-stack entry, never an automatic retry.
        if (!launchSystem(new Intent(Settings.ACTION_HOME_SETTINGS))) openPanel(DEFAULT_HELP);
    }

    private void openDefaultApps() {
        if (!launchSystem(new Intent(Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS))
                && !launchSystem(new Intent(Settings.ACTION_SETTINGS))) message(R.string.tool_unavailable);
    }

    private boolean launchSystem(Intent intent) {
        try {
            startActivity(intent);
            return true;
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            return false;
        }
    }

    private void openSystem(Intent intent) {
        if (!launchSystem(intent)) message(R.string.tool_unavailable);
    }

    private void backupButton(int title, Runnable action) {
        Button view = new Button(this);
        view.setText(title);
        view.setOnClickListener(v -> {
            if (foreground && restorePanel == null && !working && pending == 0) action.run();
        });
        backupList.addView(view);
    }

    private void settings() {
        int flags = DesktopStore.flags(this);
        boolean[] choice = new boolean[SNAPSHOT_SETTING_LABELS.length];
        String[] labels = new String[SNAPSHOT_SETTING_LABELS.length];
        for (int i = 0; i < choice.length; i++) {
            labels[i] = getString(SNAPSHOT_SETTING_LABELS[i]);
            choice[i] = (flags & (1 << i)) != 0;
        }
        new AlertDialog.Builder(this).setTitle(R.string.style_title)
                .setMultiChoiceItems(labels, choice, (d, i, value) -> choice[i] = value)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, which) -> {
                    int value = 0;
                    for (int i = 0; i < choice.length; i++) if (choice[i]) value |= 1 << i;
                    try {
                        new DesktopStore(this).set(value);
                    } catch (RuntimeException failure) {
                        message(R.string.tool_failed);
                        return;
                    }
                    reloadSettings();
                }).show();
    }

    @Override protected void onSaveInstanceState(Bundle state) {
        if (newBackup == null) state.putInt(PICKER, pending);
        else newBackup.save(state);
        if (profile != null) {
            Bundle draft = profile.saveDraft();
            if (draft != null) state.putBundle(PROFILE_DRAFT, draft);
        }
        super.onSaveInstanceState(state);
    }

    private void pickLocalDocument(int request) {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE)
                .putExtra(Intent.EXTRA_LOCAL_ONLY, true).setType("*/*");
        try {
            pending = request;
            startActivityForResult(intent, request);
        } catch (RuntimeException unavailable) {
            pending = 0;
            message(R.string.tool_unavailable);
        }
    }

    @Override protected void onActivityResult(int code, int result, Intent intent) {
        super.onActivityResult(code, result, intent);
        if (themePanel != null && themePanel.onCameraResult(code, result)) return;
        if (code == SettingsThemePanel.PHOTO && themePanel != null) {
            themePanel.onPhotoResult(result, intent);
            return;
        }
        if (newBackup != null) {
            newBackup.onResult(code, result, intent);
            return;
        }
        if (code != pending || (code != LOAD && code != DOCK_ART)) return;
        pending = 0;
        if (result != RESULT_OK || isFinishing() || isDestroyed()) return;
        Uri uri = intent == null ? null : intent.getData();
        if (!external(uri)) {
            message(R.string.tool_failed);
            return;
        }
        if (code == DOCK_ART) {
            if (dockChooser != null) readDockIcons(uri);
            return;
        }
        inspectBackup(null, null, false, read -> {
            DesktopSnapshot checked = read.document(getContentResolver(), uri);
            return checked == null ? null : new ManagedBackupCopy(checked, null);
        });
    }

    private void openDeviceBackup(LocalBackupShelf.Entry entry) {
        inspectBackup(entry.name, entry.modifiedMillis(), entry.notesLocation, read ->
                new ManagedBackupShelf(getFilesDir(), getNoBackupFilesDir()).read(entry,
                        open -> read.snapshotRead(open, ManagedBackupCopy::read),
                        open -> {
                            DesktopSnapshot checked = read.snapshot(open);
                            return checked == null ? null : new ManagedBackupCopy(checked, null);
                        }));
    }

    private void inspectBackup(String name, Long modifiedMillis, boolean privateNotes,
            DesktopRestoreRead.Read<ManagedBackupCopy> source) {
        if (backupList == null || restorePanel != null || working || pending != 0
                || isFinishing() || isDestroyed()) return;
        backupScroll = settingsScroll.getScrollY();
        backupShelf.pause();
        settingsScroll.setVisibility(View.GONE);
        DesktopRestorePanel panel = new DesktopRestorePanel(this, name, modifiedMillis,
                this::reviewRestore, this::applyRestore, this::leaveRestore);
        restorePanel = panel;
        restorePrivateNotes = privateNotes;
        if (privateNotes && (getWindow().getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) {
            getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            restoreNotesSecure = true;
        }
        panel.content.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) {}
            @Override public void onViewDetachedFromWindow(View view) {
                panel.state.retire();
                panel.read.cancel();
                view.removeOnAttachStateChangeListener(this);
            }
        });
        // Retain the shelf's base color without sharing its view-owned drawable.
        if (body.getBackground() instanceof ColorDrawable) {
            panel.content.setBackgroundColor(((ColorDrawable) body.getBackground()).getColor());
        }
        settingsViewport.addView(panel.content, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        restoreHeading(R.string.snapshot_restore_title);
        ForkJoinPool.commonPool().execute(() -> {
            ManagedBackupCopy checked;
            try {
                checked = panel.read.loadOnce(source);
            } catch (IOException | RuntimeException unavailable) {
                checked = null;
            }
            ManagedBackupCopy result = checked;
            runOnUiThread(() -> {
                if (!ownsRestore(panel) || panel.read.isCancelled()) return;
                boolean unavailable = result == null || (privateNotes != (result.notes != null))
                        || (name == null && (result.sections & (WALLPAPER | DesktopSnapshot.NOTES)) != 0);
                boolean changed = unavailable ? panel.state.unreadable() : panel.state.loaded(result.desktop,
                        result.notes == null ? null : notesSource(result.notes));
                if (changed) panel.render();
            });
        });
    }

    private DesktopRestoreSession.NotesSource notesSource(ManagedNotesArchive archive) {
        Context app = getApplicationContext();
        String label = getString(R.string.notes_backup_folder);
        return () -> new DesktopRestoreSession.NotesWork() {
            final ManagedNotesBackup.Lease lease = new ManagedNotesBackup.Lease();
            @Override public void retire() { lease.retire(); }
            @Override public DesktopRestoreSession.NotesReview review() throws IOException {
                ManagedNotesBackup.Preview result = ManagedNotesBackup.preview(app, archive, label, lease);
                return new DesktopRestoreSession.NotesReview() {
                    @Override public int folders() { return result.folders(); }
                    @Override public int memos() { return result.memos(); }
                    @Override public int checklists() { return result.checklists(); }
                    @Override public String memoFolder() { return result.memoFolder(); }
                    @Override public String checklistFolder() { return result.checklistFolder(); }
                    @Override public void restore() throws IOException { result.restore(); }
                };
            }
        };
    }

    private void interruptNotesRestore() {
        DesktopRestorePanel panel = restorePanel;
        if (panel == null) return;
        if (restorePrivateNotes && panel.state.step() == DesktopRestoreSession.Step.LOADING) {
            panel.read.cancel(); // No private inspection starts or continues for a covered owner.
            if (panel.state.unreadable()) panel.render();
            return;
        }
        if (panel.state.interruptNotes()) panel.render();
    }

    private void reviewRestore(DesktopRestoreSession.Plan plan) {
        DesktopRestorePanel panel = restorePanel;
        if (!ownsRestore(panel) || panel.state.plan() != plan
                || panel.state.step() != DesktopRestoreSession.Step.CHECKING) return;
        if (plan.notes != null) {
            if (!foreground || !hasWindowFocus() || !panel.content.isAttachedToWindow() || !panel.content.isShown()) {
                if (panel.state.checkFailed(plan)) panel.render();
                return;
            }
            ForkJoinPool.commonPool().execute(() -> {
                DesktopRestoreSession.NotesReview preview;
                try {
                    preview = plan.notes.review();
                } catch (IOException | RuntimeException unavailable) {
                    preview = null;
                }
                DesktopRestoreSession.NotesReview result = preview;
                runOnUiThread(() -> {
                    if (!ownsRestore(panel)) return;
                    boolean changed = result == null ? panel.state.checkFailed(plan)
                            : panel.state.reviewedNotes(plan, result);
                    if (changed) panel.render();
                });
            });
        }
        if (plan.includes(WALLPAPER)) {
            Context app = getApplicationContext();
            ForkJoinPool.commonPool().execute(() -> {
                Integer id;
                try {
                    id = DesktopWallpaperBackup.review(app, plan.desired);
                } catch (IOException | RuntimeException unavailable) {
                    id = null;
                }
                Integer result = id;
                runOnUiThread(() -> {
                    if (!ownsRestore(panel)) return;
                    boolean changed = result == null ? panel.state.checkFailed(plan)
                            : panel.state.reviewedWallpaper(plan, result);
                    if (changed) panel.render();
                });
            });
        }
        if (plan.desktop == null) return;
        if (!new Handler(LauncherModel.getWorkerLooper()).post(() -> {
            DesktopStore.Preview preview;
            try {
                preview = new DesktopStore(this).previewRestore(plan.desktop);
            } catch (IOException | RuntimeException unavailable) {
                preview = null;
            }
            DesktopStore.Preview result = preview;
            runOnUiThread(() -> {
                if (!ownsRestore(panel)) return;
                boolean available = result != null && (plan.desktop.gridId == 0
                        || LauncherAppState.getInstance(this).desktopGridChange()
                                .canReviewRestore(plan.desktop, result));
                boolean changed = !available ? panel.state.checkFailed(plan)
                        : panel.state.reviewed(plan, result);
                if (changed) panel.render();
            });
        })) {
            if (panel.state.checkFailed(plan)) panel.render();
        }
    }

    private void applyRestore(DesktopRestoreSession.Plan plan) {
        DesktopRestorePanel panel = restorePanel;
        if (!ownsRestore(panel) || !panel.state.beginApply(plan)) return;
        boolean picture = plan.includes(WALLPAPER);
        final long confirmedEpoch = wallpaperFocusEpoch;
        if ((plan.sections() & DesktopSnapshot.BOTH) == 0) {
            if (picture) applyWallpaperRestore(panel, plan, confirmedEpoch);
            else applyNotesRestore(panel, plan);
            return;
        }
        if (plan.desktop.gridId != 0) {
            LauncherAppState.getInstance(this).desktopGridChange().restore(plan.desktop, plan.prior(),
                    receipt -> desktopRestoreCommitted(panel, plan, picture, confirmedEpoch, receipt, true));
            return;
        }
        if (!new Handler(LauncherModel.getWorkerLooper()).post(() -> {
            DesktopStore.RestoreChange changed;
            try {
                changed = new DesktopStore(this).apply(plan.desktop, plan.prior());
            } catch (IOException | RuntimeException unavailable) {
                changed = null;
            }
            DesktopStore.RestoreChange receipt = changed;
            runOnUiThread(() -> desktopRestoreCommitted(panel, plan, picture, confirmedEpoch, receipt, false));
        })) {
            if (panel.state.applied(plan, false)) panel.render();
        }
    }

    private void desktopRestoreCommitted(DesktopRestorePanel panel, DesktopRestoreSession.Plan plan,
            boolean picture, long confirmedEpoch, DesktopStore.RestoreChange receipt, boolean reloadHandled) {
        boolean result = receipt != null;
        if (!reloadHandled && result && receipt != DesktopStore.RestoreChange.NO_CHANGE) {
            LauncherAppState.getInstance(this).getModel().reloadAfterDesktopRestore(
                    receipt == DesktopStore.RestoreChange.REINFLATE);
        }
        if (!ownsRestore(panel)) return;
        if (result) {
            applyBackground();
            if (!panel.state.desktopCommitted(plan)) return;
            if (picture) {
                applyWallpaperRestore(panel, plan, confirmedEpoch);
                return;
            }
            if (plan.notes != null) {
                applyNotesRestore(panel, plan);
                return;
            }
        }
        if (!panel.state.applied(plan, result)) return;
        panel.render();
    }

    private void applyWallpaperRestore(DesktopRestorePanel panel, DesktopRestoreSession.Plan plan,
            long confirmedEpoch) {
        if (confirmedEpoch != wallpaperFocusEpoch || !foreground || !hasWindowFocus() || !panel.content.isAttachedToWindow()
                || !panel.content.isShown()) {
            if (panel.state.applied(plan, false)) panel.render();
            return;
        }
        revokeWallpaperRestore();
        AtomicBoolean lease = new AtomicBoolean(true);
        wallpaperRestoreLease = lease;
        View.OnAttachStateChangeListener attachment = new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) {}
            @Override public void onViewDetachedFromWindow(View view) {
                lease.set(false);
                view.removeOnAttachStateChangeListener(this);
            }
        };
        panel.content.addOnAttachStateChangeListener(attachment);
        Context app = getApplicationContext();
        ForkJoinPool.commonPool().execute(() -> {
            boolean applied;
            try {
                DesktopWallpaperBackup.apply(app, plan.desired, plan.wallpaperId(), () -> {
                    if (!lease.get()) throw new WallpaperSlotStore.Interrupted();
                });
                applied = true;
            } catch (IOException | RuntimeException unavailable) {
                applied = false;
            }
            boolean result = applied;
            runOnUiThread(() -> {
                panel.content.removeOnAttachStateChangeListener(attachment);
                if (wallpaperRestoreLease == lease) wallpaperRestoreLease = null;
                if (!ownsRestore(panel)) return;
                if (result) {
                    if (!panel.state.wallpaperCommitted(plan)) return;
                    if (plan.notes != null) {
                        applyNotesRestore(panel, plan);
                        return;
                    }
                }
                if (panel.state.applied(plan, result)) panel.render();
            });
        });
    }

    private void applyNotesRestore(DesktopRestorePanel panel, DesktopRestoreSession.Plan plan) {
        if (!ownsRestore(panel) || !foreground || !hasWindowFocus() || !panel.content.isAttachedToWindow()
                || !panel.content.isShown() || plan.notesPreview() == null) {
            if (ownsRestore(panel) && panel.state.applied(plan, false)) panel.render();
            return;
        }
        ForkJoinPool.commonPool().execute(() -> {
            boolean restored;
            try {
                plan.notesPreview().restore();
                restored = true;
            } catch (IOException | RuntimeException unavailable) {
                restored = false;
            }
            boolean result = restored;
            runOnUiThread(() -> {
                if (!ownsRestore(panel)) return;
                if (result && !panel.state.notesCommitted(plan)) return;
                if (panel.state.applied(plan, result)) panel.render();
            });
        });
    }

    private boolean ownsRestore(DesktopRestorePanel panel) {
        return panel != null && restorePanel == panel && !isFinishing() && !isDestroyed();
    }

    private void retireRestore() {
        revokeWallpaperRestore();
        DesktopRestorePanel panel = restorePanel;
        restorePanel = null;
        if (panel != null) {
            panel.state.retire();
            panel.read.cancel();
        }
        if (restoreNotesSecure && getWindow() != null) getWindow().clearFlags(WindowManager.LayoutParams.FLAG_SECURE);
        restoreNotesSecure = false;
        restorePrivateNotes = false;
    }

    private void leaveRestore() {
        DesktopRestorePanel panel = restorePanel;
        if (!ownsRestore(panel)) return;
        retireRestore();
        settingsViewport.removeView(panel.content);
        settingsScroll.setVisibility(View.VISIBLE);
        restoreHeading(R.string.launcher_settings_backups);
        if (foreground) backupShelf.resume();
        int oldScroll = backupScroll;
        settingsScroll.post(() -> {
            if (restorePanel == null && !isFinishing() && !isDestroyed()) settingsScroll.scrollTo(0, oldScroll);
        });
    }

    private void restoreHeading(int resource) {
        TextView heading = findViewById(R.id.launcher_settings_heading);
        heading.setText(resource);
    }

    private void readDockIcons(Uri uri) {
        working = true;
        io(() -> {
            DockIcons images;
            try (InputStream input = getContentResolver().openInputStream(uri)) {
                if (input == null) throw new IOException();
                images = DockIcons.read(input);
            } catch (IOException | SecurityException failure) {
                runOnUiThread(() -> message(R.string.dock_icon_invalid));
                return;
            }
            runOnUiThread(() -> {
                working = false;
                dockChooser.show(images);
            });
        });
    }

    static boolean external(Uri uri) {
        return uri != null && "content".equals(uri.getScheme()) && uri.getAuthority() != null
                && !uri.getAuthority().contains("@") && !LauncherProvider.AUTHORITY.equals(uri.getAuthority())
                && !CameraProvider.AUTHORITY.equals(uri.getAuthority());
    }

    private interface Task { void run() throws Exception; }

    private void io(Task task) {
        ForkJoinPool.commonPool().execute(() -> attempt(task));
    }

    private void attempt(Task task) {
        try {
            task.run();
        } catch (Exception failure) {
            runOnUiThread(() -> message(R.string.tool_failed));
        }
    }

    private void reloadSettings() {
        LauncherAppState.getInstance(this).getModel().forceReload();
        if (isFinishing() || isDestroyed()) return;
        render();
        message(R.string.tool_saved);
    }

    private void message(int text) {
        working = false;
        Toast.makeText(getApplicationContext(), text, Toast.LENGTH_LONG).show();
    }
}
