package com.android.launcher3;

import static com.android.launcher3.DesktopSnapshot.*;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.provider.Settings;
import android.view.View;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.allapps.DrawerLayoutSettings;

import org.mimikko.launcher.LauncherInfoEditor;
import org.mimikko.launcher.planner.PlannerActivity;

import java.io.IOException;
import java.io.InputStream;
import java.util.concurrent.ForkJoinPool;

/** Private launcher settings and maintained local tools. */
public final class DesktopTools extends Activity {
    private static final String LOCAL_TOOLS = "local_tools";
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
    private final IconPackSettings iconPacks = new IconPackSettings(this);
    private static final int[] LABELS = {R.string.style_classic, R.string.style_dock,
            R.string.menu_reverse, R.string.style_fast, R.string.style_first,
            R.string.style_hide, R.string.style_warm, R.string.style_float};

    private LinearLayout body;
    private BackupShelfView backupShelf;
    private SettingsThemeSurface themeSurface;
    private DefaultHomeNotice homeNotice;
    private HomeTintSettings tintPanel;
    private SettingsThemePanel themePanel;
    private DesktopSizingSettings desktopSizing;
    private NewBackupForm newBackup;
    private boolean working;
    private HomeMenuSettings quickMenu;
    private LauncherInfoEditor profile;

    public static void open(Context context) {
        Intent intent = new Intent(context, DesktopTools.class);
        WorkspaceMenu.attachPreview(context, intent);
        context.startActivity(intent);
    }

    /** P9 Custom skin opens the selector directly. Back returns to this same Home task. */
    public static boolean openSettingsTheme(Launcher home) {
        try {
            home.startActivity(new Intent(home, DesktopTools.class).putExtra(SETTINGS_THEME, true));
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
            if (themePanel != null) onBackPressed();
            else finish();
        });
        body = findViewById(R.id.launcher_settings_content);
        themeSurface = new SettingsThemeSurface(this, findViewById(R.id.launcher_settings_scroll_area),
                (View) findViewById(R.id.launcher_settings_heading).getParent());
        render();
        if (saved != null && getIntent().getBooleanExtra(LOCAL_TOOLS, false)) {
            Bundle draft = saved.getBundle(PROFILE_DRAFT);
            if (draft != null) editProfile(draft);
        }
    }

    @Override protected void onDestroy() {
        if (tintPanel != null) tintPanel.close();
        if (themePanel != null) themePanel.close();
        if (themeSurface != null) themeSurface.invalidate();
        if (profile != null) profile.dismiss();
        if (dockChooser != null) dockChooser.close();
        super.onDestroy();
    }

    @Override protected void onStart() {
        super.onStart();
        if (getIntent().getBooleanExtra(QUICK_MENU, false) && body != null) bindQuickMenu();
        if (newBackup != null) newBackup.start();
        if (backupShelf != null) backupShelf.refresh();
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
        quickMenu.stop();
        body.removeAllViews();
        bindQuickMenu();
    }

    private void bindQuickMenu() {
        quickMenu = WorkspaceMenu.settingsFor(this);
        body.addView(quickMenu.controls(true));
    }

    @Override public Object onRetainNonConfigurationInstance() {
        return newBackup == null ? super.onRetainNonConfigurationInstance() : newBackup.retain();
    }

    @Override public void onBackPressed() {
        if (themePanel != null && themePanel.back()) return;
        if (newBackup == null || !newBackup.busy()) super.onBackPressed();
    }

    @Override protected void onResume() {
        super.onResume();
        if (backupShelf != null) backupShelf.resume();
        if (themeSurface != null) themeSurface.refresh();
        if (homeNotice != null) homeNotice.refresh();
        if (tintPanel != null) tintPanel.resume();
    }

    @Override protected void onPause() {
        if (themeSurface != null) themeSurface.invalidate();
        if (backupShelf != null) backupShelf.pause();
        if (desktopSizing != null) desktopSizing.saveChanges();
        super.onPause();
    }

    private void applyBackground() {
        boolean rose = (DesktopStore.flags(this) & CLASSIC) != 0;
        body.setBackgroundColor(rose ? 0xffffedf1 : 0xfffff8ec);
    }

    private void render() {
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
            DrawerLayoutSettings.addRow(this, body);
            return;
        }

        if (wallpaper) {
            WallpaperBehaviorSettings.bind(this, body);
            return;
        }

        if (effects) {
            WorkspaceScrollSettings.bind(this, body);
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
            homeNotice = new DefaultHomeNotice(this,
                    () -> openSetting(LauncherSettingsMenu.Action.DEFAULT_HOME));
            return;
        }

        if (snapshotPanel) {
            applyBackground();
            button(R.string.desktop_save, () -> openPanel(NEW_BACKUP));
            button(R.string.desktop_load, () -> pickLocalDocument(LOAD));
            button(R.string.notes_backup_title, () -> PlannerActivity.openNotesBackup(this));
            backupShelf = new BackupShelfView(this, body, this::openDeviceBackup);
            button(android.R.string.cancel, this::finish);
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

    private void openSetting(LauncherSettingsMenu.Action action) {
        if (working || pending != 0 || isFinishing() || isDestroyed()) return;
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

    private void button(int title, Runnable action) {
        Button view = new Button(this);
        view.setText(title);
        view.setOnClickListener(v -> { if (!working && pending == 0) action.run(); });
        body.addView(view);
    }

    private void settings() {
        int flags = DesktopStore.flags(this);
        boolean[] choice = new boolean[LABELS.length];
        String[] labels = new String[LABELS.length];
        for (int i = 0; i < choice.length; i++) {
            labels[i] = getString(LABELS[i]);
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
                    reload(false);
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

    private void choose(DesktopSnapshot source) {
        working = false;
        if (isFinishing() || isDestroyed()) return;
        LinearLayout choices = new LinearLayout(this);
        choices.setOrientation(LinearLayout.VERTICAL);
        CheckBox home = category(choices, R.string.snapshot_home, source.includes(HOME));
        CheckBox settings = category(choices, R.string.snapshot_settings, source.includes(SETTINGS));
        category(choices, R.string.snapshot_wallpaper, false);
        category(choices, R.string.snapshot_notes, false);
        ScrollView scroll = new ScrollView(this);
        scroll.addView(choices);
        AlertDialog dialog = new AlertDialog.Builder(this)
                .setTitle(R.string.desktop_load)
                .setMessage(R.string.snapshot_choose)
                .setView(scroll)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, which) -> {
                    if (isFinishing() || isDestroyed() || working || pending != 0) return;
                    int sections = (home.isChecked() ? HOME : 0) | (settings.isChecked() ? SETTINGS : 0);
                    if (sections == 0) return;
                    working = true;
                    model(() -> {
                        DesktopSnapshot desired = source.select(sections);
                        DesktopStore.Preview prior = new DesktopStore(this).scan(sections);
                        runOnUiThread(() -> preview(desired, prior));
                    });
                }).show();
        Button next = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
        home.setOnCheckedChangeListener((button, checked) -> next.setEnabled(checked || settings.isChecked()));
        settings.setOnCheckedChangeListener((button, checked) -> next.setEnabled(checked || home.isChecked()));
    }

    private CheckBox category(LinearLayout parent, int label, boolean available) {
        CheckBox option = new CheckBox(this);
        option.setText(label);
        option.setEnabled(available);
        option.setChecked(available);
        parent.addView(option);
        return option;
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
        inspectBackup(() -> read(uri));
    }

    private void openDeviceBackup(String title) {
        if (working || pending != 0 || isFinishing() || isDestroyed()) return;
        inspectBackup(() -> new LocalBackupShelf(getFilesDir()).read(title));
    }

    private void inspectBackup(LocalBackupRequest.Stream<DesktopSnapshot> source) {
        working = true;
        io(() -> {
            DesktopSnapshot desired = source.open();
            runOnUiThread(() -> choose(desired));
        });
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

    private DesktopSnapshot read(Uri uri) throws IOException {
        try (InputStream input = getContentResolver().openInputStream(uri)) {
            if (input == null) throw new IOException();
            return DesktopSnapshot.read(input);
        }
    }

    static boolean external(Uri uri) {
        return uri != null && "content".equals(uri.getScheme()) && uri.getAuthority() != null
                && !uri.getAuthority().contains("@") && !LauncherProvider.AUTHORITY.equals(uri.getAuthority())
                && !CameraProvider.AUTHORITY.equals(uri.getAuthority());
    }

    private interface Task { void run() throws Exception; }

    private void model(Task task) {
        new Handler(LauncherModel.getWorkerLooper()).post(() -> attempt(task));
    }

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

    private void preview(DesktopSnapshot desired, DesktopStore.Preview prior) {
        working = false;
        if (isFinishing() || isDestroyed()) return;
        int sections = desired.restorableSections(prior.matches.keySet());
        StringBuilder details = new StringBuilder();
        if (sections != 0) details.append(getString(R.string.snapshot_confirm));
        if (desired.includes(HOME)) {
            if (sections != 0) details.append("\n\n");
            details.append((sections & HOME) == 0 ? getString(R.string.snapshot_nomatch)
                    : getString(R.string.desktop_preview, prior.count(desired), desired.spots.size()));
            if (desired.needsWidgets) details.append("\n").append(getString(R.string.widget_rebind));
        }
        if (sections == 0) {
            new AlertDialog.Builder(this).setTitle(R.string.desktop_load).setMessage(details)
                    .setPositiveButton(android.R.string.ok, null).show();
            return;
        }
        if (desired.includes(SETTINGS)) {
            details.append("\n\n").append(getString(R.string.snapshot_replace));
            for (int i = 0; i < LABELS.length; i++) {
                details.append((desired.flags & (1 << i)) == 0 ? "\n○ " : "\n● ").append(getString(LABELS[i]));
            }
        }
        new AlertDialog.Builder(this).setTitle(R.string.desktop_load).setMessage(details)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, which) -> {
                    if (isFinishing() || isDestroyed() || working || pending != 0) return;
                    working = true;
                    model(() -> {
                        new DesktopStore(this).apply(desired, prior);
                        runOnUiThread(() -> reload(desired.needsWidgets));
                    });
                }).show();
    }

    private void reload(boolean widgets) {
        LauncherAppState.getInstance(this).getModel().forceReload();
        if (isFinishing() || isDestroyed()) return;
        // Restore changes Home/settings, not the saved backup records. Keep the mounted
        // list and its scroll state in this Activity; its normal onStart refresh remains.
        if (backupShelf == null) render();
        else applyBackground();
        message(widgets ? R.string.widget_rebind : R.string.tool_saved);
    }

    private void message(int text) {
        working = false;
        Toast.makeText(getApplicationContext(), text, Toast.LENGTH_LONG).show();
    }
}
