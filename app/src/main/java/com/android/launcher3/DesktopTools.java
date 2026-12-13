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
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.allapps.DrawerLayoutSettings;

import java.io.InputStream;
import java.io.OutputStream;
import java.util.concurrent.ForkJoinPool;

/** Private launcher settings and maintained local tools. */
public final class DesktopTools extends Activity {
    private static final String LOCAL_TOOLS = "local_tools";
    private static final String SNAPSHOT_PANEL = "snapshot_panel";
    private static final String DRAWER_LAYOUT = "drawer_layout";
    private static final String SCROLL_EFFECTS = "scroll_effects";
    private static final String DESKTOP_SIZING = "desktop_sizing";
    private static final int SAVE = 1;
    private static final int LOAD = 2;
    private static final int[] LABELS = {R.string.style_classic, R.string.style_dock,
            R.string.menu_reverse, R.string.style_fast, R.string.style_first,
            R.string.style_hide, R.string.style_warm, R.string.style_float};

    private LinearLayout body;
    private DesktopSizingSettings desktopSizing;
    private boolean working;

    public static void open(Context context) {
        context.startActivity(new Intent(context, DesktopTools.class));
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        ScrollView scroll = new ScrollView(this);
        scroll.setId(R.id.launcher_settings_scroll_area);
        scroll.setFitsSystemWindows(true);
        body = new LinearLayout(this);
        body.setOrientation(LinearLayout.VERTICAL);
        int gap = Math.round(24 * getResources().getDisplayMetrics().density);
        body.setPadding(gap, gap * 2, gap, gap * 2);
        scroll.addView(body);
        setContentView(scroll);
        render();
    }

    @Override protected void onPause() {
        if (desktopSizing != null) desktopSizing.saveChanges();
        super.onPause();
    }

    private void render() {
        body.removeAllViews();
        int flags = DesktopStore.flags(this);
        boolean rose = (flags & CLASSIC) != 0;
        body.setBackgroundColor(rose ? 0xffffedf1 : 0xfffff8ec);
        TextView heading = new TextView(this);
        boolean drawer = getIntent().getBooleanExtra(DRAWER_LAYOUT, false);
        boolean effects = getIntent().getBooleanExtra(SCROLL_EFFECTS, false);
        boolean sizing = getIntent().getBooleanExtra(DESKTOP_SIZING, false);
        boolean localTools = getIntent().getBooleanExtra(LOCAL_TOOLS, false);
        boolean snapshotPanel = getIntent().getBooleanExtra(SNAPSHOT_PANEL, false);
        heading.setText(drawer ? R.string.drawer_layout_title
                : effects ? R.string.scroll_settings
                : sizing ? R.string.desktop_sizing_title
                : snapshotPanel ? R.string.launcher_settings_backups
                : localTools ? R.string.desktop_tools : R.string.launcher_settings_title);
        LauncherSettingsMenu.markHeading(heading);
        heading.setTextSize(26);
        heading.setTextColor(0xff45243d);
        body.addView(heading);
        if (drawer) {
            Button drawerLayout = new Button(this);
            DrawerLayoutSettings.bind(drawerLayout);
            body.addView(drawerLayout);
            return;
        }

        if (effects) {
            WorkspaceScrollSettings.bind(this, body);
            return;
        }

        if (sizing) {
            desktopSizing = new DesktopSizingSettings(this, body);
            button(android.R.string.ok, this::finish);
            return;
        }

        if (!localTools && !snapshotPanel) {
            LauncherSettingsMenu.bind(this, body, this::openSetting);
            return;
        }

        if (snapshotPanel) {
            button(R.string.desktop_save, () -> new AlertDialog.Builder(this)
                    .setMessage(R.string.snapshot_notice)
                    .setPositiveButton(android.R.string.ok, (d, i) -> pick(SAVE))
                    .setNegativeButton(android.R.string.cancel, null).show());
            button(R.string.desktop_load, () -> pick(LOAD));
        } else {
            button(R.string.style_title, this::settings);
            button(R.string.plan_title, () -> org.mimikko.launcher.planner.PlannerActivity.open(this));
            button(R.string.photo_title, () -> startActivity(new Intent(this, PhotoActivity.class)));
            button(R.string.task_settings, () -> {
                try {
                    startActivity(new Intent(Settings.ACTION_MANAGE_APPLICATIONS_SETTINGS));
                } catch (RuntimeException unavailable) {
                    message(R.string.tool_unavailable);
                }
            });
        }
        button(android.R.string.cancel, this::finish);
    }

    private void openSetting(LauncherSettingsMenu.Action action) {
        if (working || isFinishing() || isDestroyed()) return;
        switch (action) {
            case ICONS:
                openPanel(DESKTOP_SIZING);
                break;
            case DRAWER:
                openPanel(DRAWER_LAYOUT);
                break;
            case SCROLL:
                openPanel(SCROLL_EFFECTS);
                break;
            case SHORTCUTS:
                HomeMenuSettings.open(this, () -> {});
                break;
            case DEFAULT_HOME:
                openSystem(new Intent(Settings.ACTION_HOME_SETTINGS));
                break;
            case BACKUPS:
                openPanel(SNAPSHOT_PANEL);
                break;
            case APP_INFO:
                openSystem(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                        .setData(Uri.fromParts("package", getPackageName(), null)));
                break;
            case TOOLS:
                openPanel(LOCAL_TOOLS);
                break;
        }
    }

    private void openPanel(String panel) {
        startActivity(new Intent(this, DesktopTools.class).putExtra(panel, true));
    }

    private void openSystem(Intent intent) {
        try {
            startActivity(intent);
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            message(R.string.tool_unavailable);
        }
    }

    private void button(int title, Runnable action) {
        Button view = new Button(this);
        view.setText(title);
        view.setOnClickListener(v -> { if (!working) action.run(); });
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

    private void pick(int request) {
        Intent intent = new Intent(request == SAVE ? Intent.ACTION_CREATE_DOCUMENT : Intent.ACTION_OPEN_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE).putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .setType(request == SAVE ? "application/octet-stream" : "*/*");
        if (request == SAVE) intent.putExtra(Intent.EXTRA_TITLE, "Mimikko.mmd");
        try {
            startActivityForResult(intent, request);
        } catch (RuntimeException unavailable) {
            message(R.string.tool_unavailable);
        }
    }

    @Override protected void onActivityResult(int code, int result, Intent intent) {
        super.onActivityResult(code, result, intent);
        if (result != RESULT_OK || (code != SAVE && code != LOAD)) return;
        Uri uri = intent == null ? null : intent.getData();
        if (!external(uri)) {
            message(R.string.tool_failed);
            return;
        }
        working = true;
        if (code == SAVE) {
            model(() -> {
                byte[] bytes = new DesktopStore(this).scan().local.encode();
                io(() -> {
                    try (OutputStream out = getContentResolver().openOutputStream(uri, "wt")) {
                        if (out == null) throw new java.io.IOException();
                        out.write(bytes);
                    }
                    runOnUiThread(() -> message(R.string.tool_saved));
                });
            });
        } else {
            io(() -> {
                DesktopSnapshot desired;
                try (InputStream in = getContentResolver().openInputStream(uri)) {
                    if (in == null) throw new java.io.IOException();
                    desired = DesktopSnapshot.read(in);
                }
                model(() -> {
                    DesktopStore.Preview prior = new DesktopStore(this).scan();
                    runOnUiThread(() -> preview(desired, prior));
                });
            });
        }
    }

    static boolean external(Uri uri) {
        return uri != null && "content".equals(uri.getScheme()) && uri.getAuthority() != null
                && !uri.getAuthority().contains("@") && !LauncherProvider.AUTHORITY.equals(uri.getAuthority());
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
        StringBuilder details = new StringBuilder(getString(R.string.desktop_preview,
                prior.count(desired), desired.spots.size()));
        for (int i = 0; i < LABELS.length; i++) {
            details.append((desired.flags & (1 << i)) == 0 ? "\n○ " : "\n● ").append(getString(LABELS[i]));
        }
        if (desired.needsWidgets) details.append("\n\n").append(getString(R.string.widget_rebind));
        new AlertDialog.Builder(this).setTitle(R.string.desktop_load).setMessage(details)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, which) -> {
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
        render();
        message(widgets ? R.string.widget_rebind : R.string.tool_saved);
    }

    private void message(int text) {
        working = false;
        Toast.makeText(getApplicationContext(), text, Toast.LENGTH_LONG).show();
    }
}
