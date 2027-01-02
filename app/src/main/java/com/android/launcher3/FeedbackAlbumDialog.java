package com.android.launcher3;

import android.app.Dialog;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.net.Uri;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;

/** The granted-only mixed album grid; each separate window is an expendable presentation. */
final class FeedbackAlbumDialog {
    final Dialog window;
    final FeedbackAlbumVisit visit;
    private final FeedbackDraftActivity owner;
    private final LinearLayout grid;
    private final Button documents, preview, finish, back;
    private final TextView inventoryNotice;
    private final List<ImageView> thumbs = new ArrayList<>();
    private PopupMenu choices;
    private boolean retired;
    private int generation;

    FeedbackAlbumDialog(FeedbackDraftActivity owner, FeedbackAlbumVisit visit) {
        this.owner = owner;
        this.visit = visit;
        window = new Dialog(owner, R.style.PhotoAlbumReviewPage);
        window.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        LinearLayout body = new LinearLayout(window.getContext());
        body.setOrientation(LinearLayout.VERTICAL);
        body.setFitsSystemWindows(true);
        LinearLayout toolbar = new LinearLayout(body.getContext());
        back = button(toolbar, R.string.photo_album_review_back);
        TextView title = new TextView(body.getContext());
        title.setText(R.string.photo_album_title);
        title.setGravity(Gravity.CENTER);
        toolbar.addView(title, new LinearLayout.LayoutParams(0, -1, 1));
        finish = button(toolbar, R.string.photo_album_finish);
        body.addView(toolbar);
        documents = button(body, R.string.feedback_add);
        inventoryNotice = new TextView(body.getContext());
        inventoryNotice.setText(R.string.feedback_album_inventory_full);
        body.addView(inventoryNotice);
        preview = button(body, R.string.photo_album_preview);
        ScrollView scroll = new ScrollView(body.getContext());
        grid = new LinearLayout(body.getContext()) {
            @Override protected void dispatchDraw(Canvas canvas) {
                if (!canPresent()) return;
                if (!owner.albumGrants(visit)) {
                    clearPresentation();
                    post(() -> owner.albumDenied(FeedbackAlbumDialog.this));
                    return;
                }
                super.dispatchDraw(canvas);
            }
        };
        grid.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(grid);
        body.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        int match = ViewGroup.LayoutParams.MATCH_PARENT;
        window.setContentView(body, new ViewGroup.LayoutParams(match, match));
        window.getWindow().setLayout(match, match);
        window.setCanceledOnTouchOutside(false);
        clearPresentation();
        window.getWindow().getDecorView().getViewTreeObserver().addOnWindowFocusChangeListener(focused -> {
            if (focused) render();
            else if (choices == null) clearPresentation();
            else clearFrames();
        });
    }

    private Button button(LinearLayout row, int text) {
        Button button = new Button(row.getContext());
        button.setText(text);
        button.setAllCaps(false);
        row.addView(button, new LinearLayout.LayoutParams(-2, -2));
        return button;
    }

    private int dp(int size) { return Math.round(size * owner.getResources().getDisplayMetrics().density); }

    private boolean canPresent() {
        return !retired && owner.ownsAlbum(this) && window.getWindow().getDecorView().hasWindowFocus();
    }

    private boolean control(View control, int token) {
        return canPresent() && generation == token && control.isEnabled()
                && control.isAttachedToWindow() && control.hasWindowFocus();
    }

    private void clearPresentation() {
        clearFrames();
        thumbs.clear();
        grid.removeAllViews();
        for (Button button : new Button[]{documents, preview, finish, back}) {
            button.cancelPendingInputEvents();
            button.setEnabled(false);
        }
        inventoryNotice.setVisibility(View.GONE);
        preview.setText("");
        finish.setText("");
    }

    private void clearFrames() {
        ++generation;
        for (ImageView image : thumbs) image.setImageBitmap(null);
    }

    private void render() {
        if (!canPresent()) return;
        clearPresentation();
        if (!owner.albumGrants(visit)) { owner.albumDenied(this); return; }
        int token = generation;
        inventoryNotice.setVisibility(visit.inventoryFull() ? View.VISIBLE : View.GONE);
        documents.setEnabled(visit.remaining() > 0);
        documents.setText(owner.getString(R.string.feedback_add_count, visit.count(), visit.capacity()));
        documents.setOnClickListener(v -> {
            if (control(v, token)) owner.albumSource(this, FeedbackAlbumVisit.Source.DOCUMENTS);
        });
        back.setEnabled(true);
        back.setOnClickListener(v -> { if (control(v, token)) owner.albumCancel(this); });
        preview.setText(owner.getString(R.string.photo_album_preview, visit.count()));
        preview.setEnabled(visit.count() > 0);
        preview.setOnClickListener(v -> { if (control(v, token)) owner.albumPreview(this, null); });
        finish.setText(owner.getString(R.string.photo_album_finish, visit.count()));
        finish.setEnabled(visit.count() > 0);
        finish.setOnClickListener(v -> { if (control(v, token)) owner.albumFinish(this); });
        LinearLayout row = new LinearLayout(grid.getContext());
        grid.addView(row);
        Button camera = new Button(row.getContext());
        camera.setText(R.string.feedback_album_camera);
        camera.setEnabled(visit.remaining() > 0);
        row.addView(camera, new LinearLayout.LayoutParams(0, dp(130), 1));
        camera.setOnClickListener(v -> { if (control(v, token)) cameraChoices(v); });
        int index = 1;
        for (Uri item : visit.order()) {
            if (index % 3 == 0) {
                row = new LinearLayout(grid.getContext());
                grid.addView(row);
            }
            Bitmap frame = visit.frame(item);
            LinearLayout cell = new LinearLayout(row.getContext());
            cell.setOrientation(LinearLayout.VERTICAL);
            row.addView(cell, new LinearLayout.LayoutParams(0, dp(130), 1));
            FrameLayout stage = new FrameLayout(cell.getContext());
            cell.addView(stage, new LinearLayout.LayoutParams(-1, 0, 1));
            ImageView image = new ImageView(cell.getContext());
            image.setScaleType(ImageView.ScaleType.CENTER_CROP);
            image.setImageBitmap(frame);
            image.setContentDescription(owner.getString(R.string.feedback_photo, index));
            image.setFocusable(true);
            thumbs.add(image);
            stage.addView(image, new FrameLayout.LayoutParams(-1, -1));
            image.setOnClickListener(v -> {
                if (control(v, token) && visit.frame(item) == frame) owner.albumPreview(this, item);
            });
            Long video = visit.duration(item);
            if (video != null) {
                TextView badge = new TextView(cell.getContext());
                badge.setText(FeedbackVideoPoster.time(video));
                badge.setTextColor(0xffffffff);
                badge.setBackgroundColor(0xb3000000);
                stage.addView(badge, new FrameLayout.LayoutParams(-2, -2, Gravity.BOTTOM | Gravity.END));
            }
            LinearLayout controls = new LinearLayout(cell.getContext());
            cell.addView(controls);
            CheckBox checked = new CheckBox(cell.getContext());
            checked.setChecked(visit.checkedOrder(item) != 0);
            checked.setContentDescription(owner.getString(R.string.feedback_include));
            controls.addView(checked, new LinearLayout.LayoutParams(0, dp(48), 1));
            checked.setOnClickListener(v -> {
                if (control(v, token) && visit.frame(item) == frame && owner.albumGrants(visit)) {
                    if (!visit.toggle(item)) {
                        Toast.makeText(owner, R.string.feedback_pick_limit, Toast.LENGTH_SHORT).show();
                    }
                    render();
                } else if (canPresent()) render();
            });
            Button remove = button(controls, R.string.feedback_album_remove);
            remove.setContentDescription(owner.getString(R.string.feedback_remove_number, index));
            remove.setOnClickListener(v -> {
                if (control(v, token) && visit.frame(item) == frame && owner.albumGrants(visit)) {
                    visit.remove(item);
                    render();
                } else if (canPresent()) render();
            });
            ++index;
        }
        for (; index % 3 != 0; index++) row.addView(new View(row.getContext()), new LinearLayout.LayoutParams(0, dp(130), 1));
    }

    private void cameraChoices(View anchor) {
        if (choices != null) return;
        PopupMenu popup = new PopupMenu(window.getContext(), anchor);
        choices = popup;
        popup.getMenu().add(0, 1, 0, R.string.photo_capture);
        popup.getMenu().add(0, 2, 1, R.string.feedback_capture_video);
        popup.setOnDismissListener(menu -> {
            if (choices == popup) { choices = null; render(); }
        });
        popup.setOnMenuItemClickListener(item -> {
            if (choices != popup || retired || !owner.ownsAlbum(this) || visit.remaining() == 0) return false;
            int id = item.getItemId();
            if (id != 1 && id != 2) return false;
            choices = null;
            owner.albumSource(this, id == 1 ? FeedbackAlbumVisit.Source.STILL : FeedbackAlbumVisit.Source.VIDEO);
            return true;
        });
        popup.show();
    }

    void show() {
        window.show();
        render();
    }

    void release() {
        if (retired) return;
        retired = true;
        PopupMenu old = choices;
        choices = null;
        if (old != null) old.dismiss();
        clearPresentation();
    }
}
