package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.CancellationSignal;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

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
    private final boolean single;
    private final PhotoAlbumSelection<Uri> selection;
    private final Consumer<List<Uri>> review;
    private final Consumer<PhotoAlbumDialog> dismissed;
    private final PhotoAlbumCardCache<Uri, Card> cards = new PhotoAlbumCardCache<>();
    private final AlertDialog dialog;
    private final Button folder;
    private final TextView status;
    private final ScrollView scroll;
    private final LinearLayout grid;
    private AlertDialog folders;
    private PhotoReviewDialog selectionPreview;
    private Map<String, String> shownFolders;
    private FutureTask<Void> load;
    private volatile PhotoReviewLoad activeRead;
    private volatile CancellationSignal activeMetadata;
    private boolean ownerForeground = true, resumeAfterPreviewPause;
    private String filter;
    private boolean loaded, lost;
    private volatile boolean closed;

    PhotoAlbumDialog(Activity owner, List<Uri> items, Consumer<List<Uri>> review,
            Consumer<PhotoAlbumDialog> dismissed) {
        this(owner, items, false, review, dismissed);
    }

    // M202's GalleryPickerUtils uses AlbumSingleWrapper (max 1 / immediate grid selection).
    PhotoAlbumDialog(Activity owner, List<Uri> items, boolean single, Consumer<List<Uri>> review,
            Consumer<PhotoAlbumDialog> dismissed) {
        this.owner = owner;
        this.single = single;
        this.selection = new PhotoAlbumSelection<>(items, single);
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
                .setNeutralButton(owner.getString(R.string.photo_album_preview, 0), null)
                .setPositiveButton(owner.getString(R.string.photo_album_finish, 0), null)
                .setOnDismissListener(ignored -> close()).create();
        dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
    }

    void show() { show(true); }

    void show(boolean foreground) {
        ownerForeground = foreground;
        dialog.show();
        dialog.getWindow().getDecorView().getViewTreeObserver()
                .addOnWindowFocusChangeListener(focused -> {
                    if (!owns()) return;
                    if (!focused) clearPresentation();
                    else {
                        refreshGrants();
                        render();
                    }
                });
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> finish());
        dialog.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(view -> openSelectionPreview());
        render();
        load = new FutureTask<>(() -> {
            for (Uri item : selection.sources()) {
                if (closed) return null;
                Card card = read(item);
                owner.runOnUiThread(() -> publishLoadedCard(item, card));
            }
            owner.runOnUiThread(() -> {
                if (!owns()) return;
                loaded = true;
                if (canPresent()) render();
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

    private void publishLoadedCard(Uri item, Card card) {
        if (!owns()) return;
        // A settled decode can lose permission while its result waits on the UI queue.
        if (!cards.publish(item, card, this::granted)) {
            lost |= card.thumb != null || selection.order(item) != 0;
            selection.drop(item);
        }
        refreshGrants();
        if (canPresent()) render();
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
                CancellationSignal metadata = new CancellationSignal();
                activeMetadata = metadata;
                try {
                    if (!closed) info = PhotoAlbumInfo.read(owner, item, metadata);
                } finally {
                    activeMetadata = null;
                }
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
        if (!canPresent()) return;
        refreshGrants();
        Map<String, String> known = availableFolders();
        if (known.isEmpty()) {
            render();
            return;
        }
        List<String> keys = new ArrayList<>(known.keySet());
        keys.add(0, null);
        List<String> labels = new ArrayList<>(known.values());
        labels.add(0, owner.getString(R.string.photo_album_all));
        folders = new AlertDialog.Builder(owner).setTitle(R.string.photo_album_title)
                .setSingleChoiceItems(labels.toArray(new String[0]), keys.indexOf(filter), (which, index) -> {
                    refreshGrants();
                    String chosen = keys.get(index);
                    if (ownerForeground && (chosen == null || availableFolders().containsKey(chosen))) {
                        filter = chosen;
                        scroll.scrollTo(0, 0);
                    }
                    which.dismiss();
                    render();
                }).setNegativeButton(android.R.string.cancel, null)
                .setOnDismissListener(closedMenu -> {
                    if (folders == closedMenu) {
                        folders = null;
                        shownFolders = null;
                    }
                }).create();
        shownFolders = known;
        AlertDialog menu = folders;
        menu.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        menu.show();
        menu.getWindow().getDecorView().getViewTreeObserver().addOnWindowFocusChangeListener(focused -> {
            if (folders != menu) return;
            refreshGrants();
            // A stale label must not be retained when focus returns from system UI.
            if (!focused || !ownerForeground) closeFolders();
        });
    }

    private void render() {
        if (!canPresent()) return;
        refreshGrants();
        int offset = scroll.getScrollY();
        Map<String, String> known = availableFolders();
        if (filter != null && !known.containsKey(filter)) filter = null;
        folder.setText(filter == null ? owner.getString(R.string.photo_album_all) : known.get(filter));
        folder.setEnabled(!known.isEmpty());
        Button finish = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
        finish.setText(owner.getString(R.string.photo_album_finish, selection.count()));
        finish.setEnabled(selection.count() > 0);
        Button preview = dialog.getButton(AlertDialog.BUTTON_NEUTRAL);
        preview.setText(owner.getString(R.string.photo_album_preview, selection.count()));
        preview.setEnabled(selection.count() > 0);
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
            if (!inFolder(card)) continue;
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
            if (canPresent()) scroll.scrollTo(0, offset);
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
        TextView name = new TextView(cell.getContext());
        String title = readable && card.info != null && card.info.name != null ? card.info.name
                : owner.getString(R.string.photo_album_item, index);
        name.setText(title);
        name.setSingleLine(true);
        name.setEllipsize(TextUtils.TruncateAt.END);
        cell.addView(name);
        preview.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        thumb.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        name.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        cell.setContentDescription(owner.getString(readable ? R.string.photo_album_open_photo
                : R.string.photo_album_unavailable, title));
        cell.setEnabled(readable);
        if (readable) {
            cell.setFocusable(true);
            cell.setOnClickListener(view -> openFolderPreview(view, item, card));
            Button mark = new Button(preview.getContext());
            mark.setText(order == 0 ? "+" : Integer.toString(order));
            mark.setTextSize(13);
            mark.setTextColor(0xffffffff);
            mark.setBackgroundResource(R.drawable.photo_album_selection_feedback);
            mark.setPadding(0, 0, 0, 0);
            mark.setSelected(order > 0);
            mark.setContentDescription(order == 0
                    ? owner.getString(R.string.photo_album_select_photo, title)
                    : owner.getString(R.string.photo_album_deselect_photo, title, order));
            preview.addView(mark, new FrameLayout.LayoutParams(dp(48), dp(48), Gravity.TOP | Gravity.END));
            mark.setOnClickListener(view -> toggleCard(view, item, card));
        }
    }

    private boolean presentedCard(View view, Uri item, Card card) {
        return canPresent() && selectionPreview == null && view.isAttachedToWindow()
                && cards.get(item) == card && inFolder(card);
    }

    private boolean inFolder(Card card) {
        return filter == null || (card != null && filter.equals(card.bucket()));
    }

    private void toggleCard(View view, Uri item, Card card) {
        if (!presentedCard(view, item, card)) return;
        if (granted(item)) {
            lost = false;
            if (selection.toggle(item) && single && selection.count() == 1 && publishSelection()) return;
        } else {
            lost = true;
            cards.remove(item);
            selection.drop(item);
        }
        render();
    }

    private void openFolderPreview(View view, Uri item, Card card) {
        if (!presentedCard(view, item, card)) return;
        int priorCount = selection.count();
        refreshGrants();
        if (priorCount != selection.count() || !presentedCard(view, item, card)) {
            render();
            return;
        }
        List<Uri> visible = new ArrayList<>();
        for (Uri source : selection.sources()) {
            Card available = cards.get(source);
            if (available != null && available.thumb != null && inFolder(available)) visible.add(source);
        }
        showAlbumPreview(selection.previewFolder(visible, item, this::granted));
    }

    private void openSelectionPreview() {
        if (!canPresent() || selectionPreview != null) return;
        int priorCount = selection.count();
        refreshGrants();
        if (priorCount != selection.count()) {
            render();
            return;
        }
        showAlbumPreview(selection.preview(this::granted));
    }

    private void showAlbumPreview(PhotoAlbumSelection.Preview<Uri> edit) {
        if (edit == null) {
            refreshGrants();
            render();
            return;
        }
        try {
            selectionPreview = new PhotoReviewDialog(owner, edit, closed -> {
                if (selectionPreview != closed) return;
                selectionPreview = null;
                if (!owns() || !ownerForeground) return;
                // A confirmed preview Finish has the same meaning as album Finish.
                if (!closed.accepted() || !publishSelection()) resume();
                if (closed.emptySelection()) {
                    Toast.makeText(owner, R.string.photo_album_choose_one, Toast.LENGTH_SHORT).show();
                }
            });
            dialog.hide();
            selectionPreview.show();
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            PhotoReviewDialog preview = selectionPreview;
            selectionPreview = null;
            if (preview != null) preview.close(); else edit.close();
            resume();
        }
    }

    private void finish() {
        if (canPresent() && selectionPreview == null && !publishSelection()) render();
    }

    private boolean publishSelection() {
        int priorCount = selection.count();
        refreshGrants();
        if (selection.count() != priorCount) return false;
        List<Uri> chosen = selection.finish(this::granted);
        if (chosen.isEmpty()) {
            lost = true;
            refreshGrants();
            return false;
        }
        dialog.hide();
        review.accept(chosen);
        return true;
    }

    void resume() {
        if (!owns()) return;
        refreshGrants();
        dialog.show();
        render();
    }

    void setOwnerForeground(boolean foreground) {
        ownerForeground = foreground;
        refreshGrants();
        if (!foreground) {
            PhotoReviewDialog preview = selectionPreview;
            if (preview != null) {
                resumeAfterPreviewPause = true;
                preview.close();
            }
            closeFolders();
            clearPresentation();
        } else if (!dialog.isShowing() && selectionPreview == null && resumeAfterPreviewPause) {
            resumeAfterPreviewPause = false;
            resume();
        } else {
            render();
        }
    }

    private void refreshGrants() {
        // Check once per item for this refresh and retire the private card before the next view.
        for (Uri item : selection.sources()) {
            if (!granted(item)) {
                Card revoked = cards.remove(item);
                lost |= (revoked != null && revoked.thumb != null) || selection.order(item) != 0;
                selection.drop(item);
            }
        }
        if (shownFolders != null) {
            Map<String, String> current = availableFolders();
            for (Map.Entry<String, String> entry : shownFolders.entrySet()) {
                if (!entry.getValue().equals(current.get(entry.getKey()))) {
                    closeFolders();
                    break;
                }
            }
        }
    }

    private void closeFolders() {
        AlertDialog menu = folders;
        folders = null;
        shownFolders = null;
        if (menu != null) menu.dismiss();
    }

    private void clearPresentation() {
        grid.removeAllViews();
        folder.setText(R.string.photo_album_all);
        folder.setEnabled(false);
        Button finish = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
        finish.setText(owner.getString(R.string.photo_album_finish, 0));
        finish.setEnabled(false);
        Button preview = dialog.getButton(AlertDialog.BUTTON_NEUTRAL);
        preview.setText(owner.getString(R.string.photo_album_preview, 0));
        preview.setEnabled(false);
    }

    private boolean granted(Uri item) {
        return PhotoAlbumInfo.granted(owner, item);
    }

    private boolean canPresent() {
        return owns() && ownerForeground && dialog.isShowing()
                && dialog.getWindow().getDecorView().hasWindowFocus();
    }

    void close() {
        if (closed) return;
        closed = true;
        selection.cancel();
        PhotoReviewDialog preview = selectionPreview;
        selectionPreview = null;
        if (preview != null) preview.close();
        PhotoReviewLoad reader = activeRead;
        if (reader != null) reader.cancel();
        CancellationSignal metadata = activeMetadata;
        if (metadata != null) PhotoReviewLoad.abort(metadata::cancel);
        if (load != null) {
            load.cancel(true);
            READ.remove(load);
        }
        closeFolders();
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
