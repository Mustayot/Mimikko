package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.IOException;
import java.io.InputStream;
import java.util.Locale;
import java.util.concurrent.ForkJoinPool;

/** Source M203 mode selector and M202 editor, sharing one private Settings panel. */
final class SettingsThemePanel {
    static final int PHOTO = 12;
    private enum Phase { READING, READY, FIRST_PICK, PICKING, FRAMING, IMPORTING, APPLYING, UNAVAILABLE }

    private final Activity owner;
    private final LinearLayout content;
    private final SettingsTheme store;
    private final Runnable repaintShell;
    private final Handler main = new Handler(Looper.getMainLooper());
    private Phase phase = Phase.READING;
    private SettingsTheme.Snapshot saved;
    private Bitmap savedPhoto;
    private byte[] photo;
    private Bitmap original, rendered;
    private int color, opacity, blur;
    private boolean editing;
    private int action, previewVersion, previewedRadius;
    private FrameLayout preview;
    private View accent;
    private Button apply;
    private AlertDialog frame;
    private final Button[] colors = new Button[SettingsTheme.paletteSize()];
    private final Runnable drawBlur = this::requestBlur;

    SettingsThemePanel(Activity owner, LinearLayout content, Runnable repaintShell) {
        this.owner = owner;
        this.content = content;
        this.repaintShell = repaintShell;
        store = new SettingsTheme(owner.getFilesDir());
        load();
    }

    private void load() {
        phase = Phase.READING;
        render();
        int ticket = ++action;
        work(ticket, () -> {
            SettingsTheme.Snapshot loaded = store.read();
            Bitmap image = loaded.custom() ? SettingsThemeImage.open(loaded.photo()) : null;
            return () -> {
                saved = loaded;
                savedPhoto = image;
                phase = Phase.READY;
                render();
            };
        }, R.string.settings_theme_load_failed);
    }

    private boolean owns(int ticket) {
        return action == ticket && !owner.isFinishing() && !owner.isDestroyed();
    }

    boolean back() {
        if (phase == Phase.APPLYING) return true;
        if (!editing) return false;
        if (frame != null) {
            frame.dismiss();
            return true;
        }
        action++;
        previewVersion++;
        main.removeCallbacks(drawBlur);
        editing = false;
        photo = null;
        original = rendered = null;
        phase = Phase.READY;
        render();
        return true;
    }

    void close() {
        action++;
        if (frame != null) {
            frame.dismiss();
            frame = null;
        }
        previewVersion++;
        main.removeCallbacks(drawBlur);
    }

    private void render() {
        content.removeAllViews();
        preview = null;
        if (!editing) {
            if (saved == null) {
                text(phase == Phase.UNAVAILABLE ? R.string.settings_theme_load_failed
                        : R.string.settings_theme_loading);
                if (phase == Phase.UNAVAILABLE) labelButton(R.string.settings_theme_retry, this::load, true);
                return;
            }
            text(saved.custom() ? R.string.settings_theme_custom_active : R.string.settings_theme_default_active);
            labelButton(R.string.settings_theme_default, this::selectDefault, phase == Phase.READY);
            labelButton(R.string.settings_theme_custom, this::edit, phase == Phase.READY);
            if (phase == Phase.APPLYING) text(R.string.settings_theme_saving);
            return;
        }

        FrameLayout sample = new FrameLayout(owner);
        sample.setContentDescription(owner.getText(R.string.settings_theme_preview));
        content.addView(sample, new LinearLayout.LayoutParams(-1, dp(256)));
        preview = sample;
        accent = new View(owner);
        sample.addView(accent, new FrameLayout.LayoutParams(-1, dp(12)));
        if (original == null) {
            TextView empty = new TextView(owner);
            empty.setText(R.string.settings_theme_empty);
            empty.setGravity(android.view.Gravity.CENTER);
            sample.addView(empty, new FrameLayout.LayoutParams(-1, -1));
        }

        labelButton(R.string.settings_theme_image, this::pick, phase == Phase.READY);
        text(R.string.settings_theme_color);
        final HorizontalScrollView palette = new HorizontalScrollView(owner);
        LinearLayout swatches = new LinearLayout(owner);
        palette.addView(swatches);
        content.addView(palette);
        for (int i = 0; i < colors.length; i++) {
            int selected = i, hue = SettingsTheme.color(i);
            Button chip = new Button(owner);
            chip.setBackgroundTintList(ColorStateList.valueOf(hue));
            chip.setContentDescription(owner.getString(R.string.settings_theme_color_name,
                    String.format(Locale.ROOT, "#%06X", hue & 0xffffff)));
            chip.setTextColor(hue == 0xff313737 || hue == 0xffd33931 ? 0xffffffff : 0xff141414);
            chip.setEnabled(phase == Phase.READY);
            chip.setOnClickListener(v -> {
                if (phase != Phase.READY) return;
                color = selected;
                showColor();
                drawPreview();
            });
            swatches.addView(chip, new LinearLayout.LayoutParams(dp(48), dp(48)));
            colors[i] = chip;
        }
        slider(R.string.settings_theme_opacity, SettingsTheme.MAX_OPACITY, opacity, false);
        slider(R.string.settings_theme_blur, SettingsTheme.MAX_BLUR, blur, true);
        apply = labelButton(R.string.settings_theme_apply, this::applyCustom, false);
        if (phase == Phase.IMPORTING) text(R.string.settings_theme_loading);
        if (phase == Phase.APPLYING) text(R.string.settings_theme_saving);
        showColor();
        drawPreview();
    }

    private void edit() {
        if (phase != Phase.READY || saved == null) return;
        editing = true;
        color = saved.color;
        opacity = saved.custom() ? saved.opacity : 151;
        blur = saved.blur;
        photo = saved.custom() ? saved.photo() : null;
        original = rendered = savedPhoto;
        previewedRadius = 0;
        render();
        if (photo == null) choosePhoto(Phase.FIRST_PICK);
        else requestBlur();
    }

    private void selectDefault() {
        if (phase != Phase.READY || saved == null || !saved.custom() || !owns(action)) return;
        int question = ++action;
        new AlertDialog.Builder(owner).setMessage(R.string.settings_theme_default_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.settings_theme_apply, (dialog, which) -> {
                    if (owns(question)) commit(SettingsTheme.Snapshot.defaults(), null);
                })
                .show();
    }

    private void pick() {
        choosePhoto(Phase.PICKING);
    }

    private void choosePhoto(Phase request) {
        if (!editing || phase != Phase.READY || !owns(action)) return;
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE)
                .putExtra(Intent.EXTRA_LOCAL_ONLY, true).setType("image/*");
        phase = request;
        try {
            owner.startActivityForResult(intent, PHOTO);
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            phase = Phase.READY;
            toast(R.string.settings_theme_image_failed);
        }
    }

    void onPhotoResult(int result, Intent data) {
        boolean initial = phase == Phase.FIRST_PICK;
        if (!editing || (!initial && phase != Phase.PICKING) || !owns(action)) return;
        phase = Phase.READY;
        if (result != Activity.RESULT_OK) {
            if (initial) back(); // L3: leave a newly opened editor with no background.
            else requestBlur();
            return;
        }
        Uri uri = data == null ? null : data.getData();
        if (!DesktopTools.external(uri) || (owner.getPackageName() + ".backup_share").equals(uri.getAuthority())) {
            toast(R.string.settings_theme_image_failed);
            requestBlur();
            return;
        }
        phase = Phase.IMPORTING;
        int ticket = ++action;
        render();
        work(ticket, () -> {
            Bitmap source;
            try (InputStream input = owner.getContentResolver().openInputStream(uri)) {
                source = PhotoActivity.decode(input);
            }
            return () -> framePhoto(ticket, source);
        }, R.string.settings_theme_image_failed);
    }

    private void framePhoto(int ticket, Bitmap source) {
        phase = Phase.FRAMING;
        try {
            frame = SquareCropView.openScreen(owner, source,
                    selection -> acceptFrame(ticket, source, selection), dismissed -> {
                        if (!owns(ticket) || frame != dismissed) return;
                        frame = null;
                        phase = Phase.READY;
                        render();
                        requestBlur();
                    });
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            phase = Phase.READY;
            render();
            requestBlur();
            toast(R.string.settings_theme_image_failed);
        }
    }

    private void acceptFrame(int ticket, Bitmap source, SquareCrop selection) {
        if (!owns(ticket) || phase != Phase.FRAMING || frame == null || !frame.isShowing()) return;
        frame = null;
        phase = Phase.IMPORTING;
        int accepted = ++action;
        work(accepted, () -> {
            byte[] bytes = SettingsThemeImage.importPhoto(source, selection);
            Bitmap image = SettingsThemeImage.open(bytes);
            return () -> {
                photo = bytes;
                original = rendered = image;
                previewedRadius = 0;
                phase = Phase.READY;
                render();
                requestBlur();
            };
        }, R.string.settings_theme_image_failed);
    }

    private void applyCustom() {
        if (!canApply()) return;
        commit(SettingsTheme.Snapshot.custom(color, opacity, blur, photo), original);
    }

    private void commit(SettingsTheme.Snapshot desired, Bitmap pixels) {
        if (phase != Phase.READY || saved == null || !owns(action)) return;
        SettingsTheme.Snapshot expected = saved;
        phase = Phase.APPLYING;
        int ticket = ++action;
        render();
        work(ticket, () -> {
            store.apply(expected, desired);
            return () -> {
                saved = desired;
                savedPhoto = pixels;
                phase = Phase.READY;
                editing = false;
                photo = null;
                original = rendered = null;
                render();
                repaintShell.run();
            };
        }, R.string.settings_theme_apply_failed);
    }

    private void slider(int name, int max, int progress, boolean fuzzy) {
        TextView label = text(name);
        SeekBar range = new SeekBar(owner);
        range.setContentDescription(owner.getText(name));
        range.setMax(max);
        range.setProgress(progress);
        range.setEnabled(phase == Phase.READY);
        range.setMinimumHeight(dp(48));
        content.addView(range, new LinearLayout.LayoutParams(-1, -2));
        label.setText(owner.getString(R.string.settings_theme_percent, owner.getText(name), progress * 100 / max));
        range.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar bar, int value, boolean fromUser) {
                if (!fromUser || phase != Phase.READY) return;
                label.setText(owner.getString(R.string.settings_theme_percent, owner.getText(name), value * 100 / max));
                if (fuzzy) {
                    blur = value;
                    previewVersion++;
                    updateApply();
                    main.removeCallbacks(drawBlur);
                    main.postDelayed(drawBlur, 100);
                } else {
                    opacity = value;
                    drawPreview();
                }
            }
            @Override public void onStartTrackingTouch(SeekBar bar) {}
            @Override public void onStopTrackingTouch(SeekBar bar) {}
        });
    }

    private void requestBlur() {
        if (!editing || original == null || phase != Phase.READY) return;
        Bitmap input = original;
        int radius = blur / 10, ticket = action, revision = ++previewVersion;
        if (radius == previewedRadius) return;
        ForkJoinPool.commonPool().execute(() -> {
            try {
                Bitmap result = SettingsThemeImage.blur(input, radius);
                main.post(() -> {
                    if (owns(ticket) && editing && revision == previewVersion) {
                        rendered = result;
                        previewedRadius = radius;
                        drawPreview();
                        updateApply();
                    }
                });
            } catch (RuntimeException | OutOfMemoryError unavailable) {
                main.post(() -> {
                    if (owns(ticket) && editing && revision == previewVersion) {
                        // Keep the last effective preview, including its matching draft value.
                        blur = previewedRadius * 10;
                        render();
                        toast(R.string.settings_theme_preview_failed);
                    }
                });
            }
        });
    }

    private void showColor() {
        for (int i = 0; i < colors.length; i++) {
            colors[i].setSelected(i == color);
            colors[i].setText(i == color ? "✓" : "");
        }
        updateApply();
    }

    private boolean canApply() {
        return editing && phase == Phase.READY && photo != null && color >= 0
                && previewedRadius == blur / 10;
    }

    private void updateApply() {
        if (apply != null) apply.setEnabled(canApply());
    }

    private void drawPreview() {
        if (preview == null) return;
        preview.setBackground(SettingsThemeImage.paper(rendered, opacity, false));
        accent.setBackgroundColor(color < 0 ? 0xffeaeaea : SettingsTheme.color(color));
    }

    private interface Operation { Runnable run() throws IOException; }

    private void work(int ticket, Operation action, int error) {
        ForkJoinPool.commonPool().execute(() -> {
            try {
                Runnable next = action.run();
                main.post(() -> { if (owns(ticket)) next.run(); });
            } catch (IOException | RuntimeException | OutOfMemoryError failure) {
                main.post(() -> {
                    if (!owns(ticket)) return;
                    phase = saved == null ? Phase.UNAVAILABLE : Phase.READY;
                    render();
                    toast(error);
                    if (error == R.string.settings_theme_image_failed && previewedRadius != blur / 10) {
                        requestBlur();
                    }
                });
            }
        });
    }

    private int dp(int value) {
        return Math.round(value * owner.getResources().getDisplayMetrics().density);
    }

    private TextView text(int id) {
        TextView label = new TextView(owner);
        label.setText(id);
        label.setPadding(dp(12), dp(8), dp(12), dp(8));
        content.addView(label);
        return label;
    }

    private Button labelButton(int id, Runnable action, boolean enabled) {
        Button button = new Button(owner);
        button.setText(id);
        button.setEnabled(enabled);
        button.setOnClickListener(view -> action.run());
        content.addView(button);
        return button;
    }

    private void toast(int id) {
        Toast.makeText(owner, id, Toast.LENGTH_SHORT).show();
    }
}
