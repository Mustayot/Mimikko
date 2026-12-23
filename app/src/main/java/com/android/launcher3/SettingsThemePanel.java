package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.IOException;
import java.util.List;
import java.util.concurrent.ForkJoinPool;

/** Source M203 mode selector and M202 editor, sharing one private Settings panel. */
final class SettingsThemePanel {
    static final int PHOTO = 12;
    private enum Phase { READING, READY, FIRST_PICK, PICKING, ALBUM, FRAMING, IMPORTING, APPLYING, UNAVAILABLE }

    private final Activity owner;
    private final LinearLayout content;
    private final SettingsTheme store;
    private final Runnable repaintShell;
    private final Handler main = new Handler(Looper.getMainLooper());
    private Phase phase = Phase.READING;
    private Phase renderedPhase;
    private SettingsTheme.Snapshot saved;
    private Bitmap savedPhoto;
    private byte[] photo;
    private Bitmap original, rendered;
    private int color, opacity, blur;
    private boolean editing, closed, foreground = true;
    private int action, previewVersion, previewedRadius;
    private FrameLayout preview;
    private View accent;
    private final Button apply;
    private SettingsThemePalette palette;
    private AlertDialog frame, defaultPrompt;
    private PhotoAlbumDialog album;
    private PhotoReviewLoad photoRead;
    private final Runnable drawBlur = this::requestBlur;

    SettingsThemePanel(Activity owner, LinearLayout content, Runnable repaintShell) {
        this.owner = owner;
        this.content = content;
        this.repaintShell = repaintShell;
        apply = owner.findViewById(R.id.settings_theme_toolbar_apply);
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
        return !closed && action == ticket && !owner.isFinishing() && !owner.isDestroyed();
    }

    boolean back() {
        if (defaultPrompt != null) {
            defaultPrompt.dismiss();
            return true;
        }
        if (phase == Phase.APPLYING) return true;
        if (!editing) return false;
        if (album != null) {
            album.close();
            return true;
        }
        if (frame != null) {
            frame.dismiss();
            return true;
        }
        retirePhotoRead();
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
        closed = true;
        retirePhotoRead();
        action++;
        closeAlbum();
        AlertDialog prompt = defaultPrompt;
        defaultPrompt = null;
        if (prompt != null) prompt.dismiss();
        if (frame != null) {
            frame.dismiss();
            frame = null;
        }
        previewVersion++;
        main.removeCallbacks(drawBlur);
    }

    private void render() {
        renderedPhase = phase;
        content.removeAllViews();
        preview = null;
        palette = null;
        apply.setVisibility(editing ? View.VISIBLE : View.GONE);
        apply.setOnClickListener(null);
        apply.setEnabled(false);
        TextView heading = owner.findViewById(R.id.launcher_settings_heading);
        heading.setText(editing ? R.string.settings_theme_custom : R.string.settings_theme_title);
        if (!editing) {
            if (saved == null) {
                text(phase == Phase.UNAVAILABLE ? R.string.settings_theme_load_failed
                        : R.string.settings_theme_loading);
                if (phase == Phase.UNAVAILABLE) labelButton(R.string.settings_theme_retry, this::load, true);
                return;
            }
            SettingsThemeChoices.bind(content, saved.custom(), phase == Phase.READY,
                    this::selectDefault, this::edit);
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
        int ticket = action;
        palette = new SettingsThemePalette(owner, color, phase == Phase.READY, selected -> {
            if (!editing || phase != Phase.READY || !owns(ticket)) return;
            color = selected;
            palette.select(color);
            drawPreview();
            updateApply();
        });
        content.addView(palette);
        slider(R.string.settings_theme_opacity, SettingsTheme.MAX_OPACITY, opacity, false);
        slider(R.string.settings_theme_blur, SettingsTheme.MAX_BLUR, blur, true);
        apply.setOnClickListener(view -> {
            if (view.isAttachedToWindow() && view.hasWindowFocus() && owns(ticket)) applyCustom();
        });
        if (phase == Phase.IMPORTING) text(R.string.settings_theme_loading);
        if (phase == Phase.APPLYING) text(R.string.settings_theme_saving);
        updateApply();
        drawPreview();
    }

    private void edit() {
        if (defaultPrompt != null || phase != Phase.READY || saved == null || !owns(action)) return;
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
        if (editing || defaultPrompt != null || phase != Phase.READY || saved == null
                || !saved.custom() || !owns(action)) return;
        int question = ++action;
        AlertDialog prompt = new AlertDialog.Builder(owner)
                .setMessage(R.string.settings_theme_default_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.settings_theme_apply, null).create();
        defaultPrompt = prompt;
        prompt.setOnDismissListener(dialog -> {
            if (defaultPrompt == dialog) {
                defaultPrompt = null;
                action++;
            }
        });
        try {
            prompt.show();
            if (defaultPrompt != prompt || !prompt.isShowing()) return;
            prompt.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> {
                if (!ownsDefaultAction(prompt, question, view)) return;
                defaultPrompt = null;
                prompt.dismiss();
                commit(SettingsTheme.Snapshot.defaults(), null);
            });
            prompt.getButton(AlertDialog.BUTTON_NEGATIVE).setOnClickListener(view -> {
                if (!ownsDefaultAction(prompt, question, view)) return;
                // AlertController's standard Cancel posts dismissal. Revoke this question now.
                defaultPrompt = null;
                action++;
                prompt.dismiss();
            });
        } catch (RuntimeException unavailable) {
            if (defaultPrompt == prompt) {
                defaultPrompt = null;
                action++;
                if (prompt.isShowing()) prompt.dismiss();
                toast(R.string.settings_theme_apply_failed);
            }
        }
    }

    private boolean ownsDefaultAction(AlertDialog prompt, int question, View view) {
        return defaultPrompt == prompt && prompt.isShowing() && owns(question)
                && view.isEnabled() && view.isAttachedToWindow()
                && view.isShown() && view.hasWindowFocus();
    }

    private void pick() {
        choosePhoto(Phase.PICKING);
    }

    private void choosePhoto(Phase request) {
        if (!editing || phase != Phase.READY || !owns(action)) return;
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE)
                .putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true).setType("image/*");
        phase = request;
        updateApply();
        try {
            owner.startActivityForResult(intent, PHOTO);
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            resumeAfterPicker();
            toast(R.string.settings_theme_image_failed);
        }
    }

    void onPhotoResult(int result, Intent data) {
        boolean initial = phase == Phase.FIRST_PICK;
        if (!editing || (!initial && phase != Phase.PICKING) || !owns(action)) return;
        if (result != Activity.RESULT_OK) {
            if (initial) back(); // L3: leave a newly opened editor with no background.
            else {
                resumeAfterPicker();
                requestBlur();
            }
            return;
        }
        try {
            List<Uri> sources = PhotoReviewSelection.read(data, owner.getPackageName());
            int ticket = ++action;
            phase = Phase.ALBUM;
            render();
            album = new PhotoAlbumDialog(owner, sources, true, chosen -> takeAlbumPhoto(ticket, chosen), dismissed -> {
                if (album != dismissed || !owns(ticket) || phase != Phase.ALBUM) return;
                album = null;
                if (initial) back(); // GalleryPickerUtils.onCancel on entry with no background.
                else {
                    resumeAfterPicker();
                    requestBlur();
                }
            });
            album.show(foreground);
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            closeAlbum();
            resumeAfterPicker();
            toast(R.string.settings_theme_image_failed);
            requestBlur();
        }
    }

    private void takeAlbumPhoto(int albumTicket, List<Uri> chosen) {
        if (album == null || !foreground || !owns(albumTicket) || phase != Phase.ALBUM) return;
        if (chosen.size() != 1 || !PhotoAlbumInfo.granted(owner, chosen.get(0))) {
            album.resume();
            return;
        }
        Uri uri = chosen.get(0);
        phase = Phase.IMPORTING;
        int ticket = ++action;
        closeAlbum();
        render();
        PhotoReviewLoad read = new PhotoReviewLoad();
        photoRead = read;
        ForkJoinPool.commonPool().execute(() -> readAlbumPhoto(ticket, read, uri));
    }

    private void readAlbumPhoto(int ticket, PhotoReviewLoad read, Uri uri) {
        Bitmap decoded = null;
        try {
            // A queued, retired reader cannot open the provider even if this worker runs.
            if (!owner.isFinishing() && !owner.isDestroyed() && PhotoAlbumInfo.granted(owner, uri)) {
                decoded = read.read(owner.getContentResolver(), uri);
            }
        } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
            // Treat provider refusal and cancellation as no image. Never log a private source.
        }
        Bitmap result = decoded;
        main.post(() -> {
            if (photoRead != read || !owns(ticket)) return;
            photoRead = null;
            if (result != null && foreground && PhotoAlbumInfo.granted(owner, uri)) framePhoto(ticket, result);
            else {
                resumeAfterPicker();
                toast(R.string.settings_theme_image_failed);
                requestBlur();
            }
        });
    }

    private void retirePhotoRead() {
        PhotoReviewLoad retired = photoRead;
        photoRead = null;
        if (retired != null) retired.cancel();
    }

    private void closeAlbum() {
        PhotoAlbumDialog retired = album;
        album = null;
        if (retired != null) retired.close();
    }

    void setForeground(boolean active) {
        foreground = active;
        if (album != null) album.setOwnerForeground(active);
        if (!active && photoRead != null) {
            retirePhotoRead();
            action++;
            // Keep the existing draft. An abandoned provider read is never resumed implicitly.
            resumeAfterPicker();
            requestBlur();
        }
    }

    private void resumeAfterPicker() {
        phase = Phase.READY;
        // A blur failure may have rebuilt disabled controls while the external picker was open.
        // Keep the mounted controls on ordinary cancellation, including their focus and scroll.
        if (renderedPhase == Phase.READY) updateApply();
        else render();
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
