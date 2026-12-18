package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.FutureTask;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.function.Consumer;

/** The original album's folder selector, three-column grid and ordered Finish boundary. */
final class PhotoAlbumDialog {
    private static final ThreadPoolExecutor READ = new ThreadPoolExecutor(2, 2, 5,
            TimeUnit.SECONDS, new ArrayBlockingQueue<>(2));
    static { READ.allowCoreThreadTimeOut(true); }

    private static final String OTHER = "";
    private final Activity owner;
    private final PhotoAlbumSelection<Uri> selection;
    private final Consumer<List<Uri>> review;
    private final Consumer<PhotoAlbumDialog> dismissed;
    private final Map<Uri, Card> cards = new LinkedHashMap<>();
    private final AlertDialog dialog;
    private final Button folder;
    private final TextView status;
    private final ScrollView scroll;
    private final LinearLayout grid;
    private AlertDialog folders;
    private FutureTask<Void> load;
    private volatile PhotoReviewLoad activeRead;
    private String filter;
    private boolean loaded, lost;
    private volatile boolean closed;

    PhotoAlbumDialog(Activity owner, List<Uri> items, Consumer<List<Uri>> review,
            Consumer<PhotoAlbumDialog> dismissed) {
        this.owner = owner;
        this.selection = new PhotoAlbumSelection<>(items);
        this.review = review;
        this.dismissed = dismissed;
        AlertDialog.Builder builder = new AlertDialog.Builder(owner);
        Context context = builder.getContext();
        LinearLayout body = new LinearLayout(context);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(dp(12), 0, dp(12), 0);
        folder = new Button(context);
        folder.setOnClickListener(view -> chooseFolder());
        body.addView(folder);
        status = new TextView(context);
        status.setAccessibilityLiveRegion(android.view.View.ACCESSIBILITY_LIVE_REGION_POLITE);
        body.addView(status);
        scroll = new ScrollView(context);
        grid = new LinearLayout(context);
        grid.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(grid);
        body.addView(scroll, LinearLayout.LayoutParams.MATCH_PARENT, dp(292));
        dialog = builder.setTitle(R.string.photo_album_title).setView(body)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(owner.getString(R.string.photo_album_finish, 0), null)
                .setOnDismissListener(ignored -> close()).create();
        dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
    }

    void show() {
        dialog.show();
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> finish());
        render();
        load = new FutureTask<>(() -> {
            for (Uri item : selection.sources()) {
                if (closed) return null;
                Card card = read(item);
                owner.runOnUiThread(() -> {
                    if (!owns()) return;
                    cards.put(item, card);
                    if (dialog.isShowing()) render();
                });
            }
            owner.runOnUiThread(() -> {
                if (!owns()) return;
                loaded = true;
                if (dialog.isShowing()) render();
            });
            return null;
        });
        try {
            READ.execute(load);
        } catch (RejectedExecutionException busy) {
            loaded = true;
            render();
        }
    }

    private Card read(Uri item) {
        Bitmap thumb = null;
        PhotoAlbumInfo info = null;
        PhotoReviewLoad reader = new PhotoReviewLoad();
        activeRead = reader;
        try {
            if (closed || !PhotoAlbumInfo.granted(owner, item)) return new Card(null, null);
            Bitmap decoded = reader.read(owner.getContentResolver(), item);
            if (decoded != null && !closed && PhotoAlbumInfo.granted(owner, item)) {
                int width = decoded.getWidth(), height = decoded.getHeight();
                float scale = Math.min(1f, 240f / Math.max(width, height));
                thumb = Bitmap.createScaledBitmap(decoded, Math.max(1, Math.round(width * scale)),
                        Math.max(1, Math.round(height * scale)), true);
                if (thumb != decoded) decoded.recycle();
                info = PhotoAlbumInfo.read(owner, item);
                if (!PhotoAlbumInfo.granted(owner, item)) return new Card(null, null);
            }
        } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
            return new Card(null, null);
        } finally {
            activeRead = null;
        }
        return new Card(info, thumb);
    }

    private Map<String, String> availableFolders() {
        Map<String, String> result = new LinkedHashMap<>();
        for (Uri item : selection.sources()) {
            Card card = cards.get(item);
            if (card == null || card.thumb == null) continue;
            result.putIfAbsent(card.bucket(), card.info != null && card.info.folderName != null
                    ? card.info.folderName : owner.getString(R.string.photo_album_other));
        }
        return result;
    }

    private void chooseFolder() {
        if (!owns() || !dialog.isShowing()) return;
        Map<String, String> known = availableFolders();
        List<String> keys = new ArrayList<>(known.keySet());
        keys.add(0, null);
        List<String> labels = new ArrayList<>(known.values());
        labels.add(0, owner.getString(R.string.photo_album_all));
        folders = new AlertDialog.Builder(owner).setTitle(R.string.photo_album_title)
                .setSingleChoiceItems(labels.toArray(new String[0]), keys.indexOf(filter), (which, index) -> {
                    filter = keys.get(index);
                    which.dismiss();
                    scroll.scrollTo(0, 0);
                    render();
                }).setNegativeButton(android.R.string.cancel, null)
                .setOnDismissListener(ignored -> folders = null).create();
        folders.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        folders.show();
    }

    private void render() {
        if (!owns() || !dialog.isShowing()) return;
        int offset = scroll.getScrollY();
        Map<String, String> known = availableFolders();
        if (filter != null && !known.containsKey(filter)) filter = null;
        folder.setText(filter == null ? owner.getString(R.string.photo_album_all) : known.get(filter));
        folder.setEnabled(!known.isEmpty());
        Button finish = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
        finish.setText(owner.getString(R.string.photo_album_finish, selection.count()));
        finish.setEnabled(selection.count() > 0);
        int announcement = lost ? R.string.photo_album_revoked : !loaded ? R.string.photo_album_loading
                : known.isEmpty() ? R.string.photo_album_empty : 0;
        status.setText(announcement == 0 ? "" : owner.getText(announcement));
        grid.removeAllViews();
        LinearLayout row = null;
        int columns = 0;
        int index = 0;
        for (Uri item : selection.sources()) {
            index++;
            Card card = cards.get(item);
            if (filter != null && (card == null || !filter.equals(card.bucket()))) continue;
            if (columns == 0) {
                row = new LinearLayout(grid.getContext());
                grid.addView(row);
            }
            renderCard(row, item, card, index);
            columns = (columns + 1) % 3;
        }
        if (row != null && columns != 0) {
            for (; columns < 3; columns++) {
                row.addView(new FrameLayout(row.getContext()), new LinearLayout.LayoutParams(0, dp(86), 1));
            }
        }
        scroll.post(() -> {
            if (owns() && dialog.isShowing()) scroll.scrollTo(0, offset);
        });
    }

    private void renderCard(LinearLayout row, Uri item, Card card, int index) {
        final int order = selection.order(item);
        LinearLayout cell = new LinearLayout(row.getContext());
        cell.setOrientation(LinearLayout.VERTICAL);
        cell.setGravity(Gravity.CENTER);
        cell.setPadding(dp(2), dp(2), dp(2), dp(4));
        LinearLayout.LayoutParams layout = new LinearLayout.LayoutParams(0, dp(94), 1);
        row.addView(cell, layout);
        FrameLayout preview = new FrameLayout(cell.getContext());
        cell.addView(preview, LinearLayout.LayoutParams.MATCH_PARENT, dp(68));
        ImageView thumb = new ImageView(preview.getContext());
        thumb.setScaleType(ImageView.ScaleType.CENTER_CROP);
        preview.addView(thumb, new FrameLayout.LayoutParams(-1, -1));
        boolean readable = card != null && card.thumb != null;
        if (readable) thumb.setImageBitmap(card.thumb);
        if (order != 0) {
            TextView number = new TextView(preview.getContext());
            number.setText(Integer.toString(order));
            number.setGravity(Gravity.CENTER);
            number.setTextColor(0xffffffff);
            number.setBackgroundColor(0xff424451);
            preview.addView(number, new FrameLayout.LayoutParams(dp(22), dp(22), Gravity.TOP | Gravity.END));
        }
        TextView name = new TextView(cell.getContext());
        String title = readable && card.info != null && card.info.name != null ? card.info.name
                : owner.getString(R.string.photo_album_item, index);
        name.setText(title);
        name.setSingleLine(true);
        name.setEllipsize(TextUtils.TruncateAt.END);
        cell.addView(name);
        preview.setImportantForAccessibility(android.view.View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        name.setImportantForAccessibility(android.view.View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        cell.setContentDescription(!readable ? owner.getString(R.string.photo_album_unavailable, title)
                : order == 0 ? title : owner.getString(R.string.photo_album_checked, title, order));
        cell.setSelected(order > 0);
        cell.setEnabled(readable);
        if (readable) {
            cell.setFocusable(true);
            cell.setOnClickListener(view -> {
                if (!owns() || !dialog.isShowing() || cards.get(item) != card
                        || (filter != null && !filter.equals(card.bucket()))) return;
                if (PhotoAlbumInfo.granted(owner, item)) {
                    lost = false;
                    selection.toggle(item);
                } else {
                    lost = true;
                    cards.put(item, new Card(null, null));
                    selection.drop(item);
                }
                render();
            });
        }
    }

    private void finish() {
        if (!owns() || !dialog.isShowing()) return;
        List<Uri> chosen = selection.finish(item -> PhotoAlbumInfo.granted(owner, item));
        if (chosen.isEmpty()) {
            lost = true;
            refreshGrants();
            render();
            return;
        }
        dialog.hide();
        review.accept(chosen);
    }

    void resume() {
        if (!owns()) return;
        refreshGrants();
        dialog.show();
        render();
    }

    private void refreshGrants() {
        for (Uri item : selection.sources()) {
            if (!PhotoAlbumInfo.granted(owner, item)) {
                selection.drop(item);
                cards.put(item, new Card(null, null));
            }
        }
    }

    void close() {
        if (closed) return;
        closed = true;
        selection.cancel();
        PhotoReviewLoad reader = activeRead;
        if (reader != null) reader.cancel();
        if (load != null) {
            load.cancel(true);
            READ.remove(load);
        }
        if (folders != null) folders.dismiss();
        cards.clear();
        grid.removeAllViews();
        dialog.dismiss();
        dismissed.accept(this);
    }

    private boolean owns() { return !closed && !owner.isFinishing() && !owner.isDestroyed(); }

    private int dp(int value) { return Math.round(value * owner.getResources().getDisplayMetrics().density); }

    private static final class Card {
        final PhotoAlbumInfo info;
        final Bitmap thumb;

        Card(PhotoAlbumInfo info, Bitmap thumb) {
            this.info = info;
            this.thumb = thumb;
        }

        String bucket() { return info == null || info.folderKey == null ? OTHER : info.folderKey; }
    }
}
