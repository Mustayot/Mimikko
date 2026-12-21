package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.os.SystemClock;
import android.util.DisplayMetrics;
import android.text.TextUtils;
import android.view.GestureDetector;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.util.function.Consumer;

/** Local preview only. Never takes a URI, reads an account or writes the selected source. */
final class SquareCropView extends View {
    private final Bitmap image;
    private final Paint photo = new Paint(Paint.FILTER_BITMAP_FLAG);
    private final Paint overlay = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Matrix matrix = new Matrix();
    private final GestureDetector taps;
    private final int inset;
    private SquareCrop crop;
    private final boolean releaseBounds;
    private final int touchSlop;
    private ValueAnimator correction;
    private boolean tapCorrection;
    private float downX, downY;
    private AlertDialog adjustments;
    private final SquareCrop.Drag drag = new SquareCrop.Drag();
    private boolean trackingInput;

    static AlertDialog open(Activity owner, Bitmap image, Consumer<Bitmap> apply,
            Consumer<AlertDialog> dismissed) {
        SquareCrop start = new SquareCrop(image.getWidth(), image.getHeight());
        return show(owner, image, start, R.string.photo_square, crop -> {
            Bitmap result;
            try {
                result = copy(image, crop, crop.outputSize());
            } catch (RuntimeException | OutOfMemoryError failed) {
                Toast.makeText(owner, R.string.tool_failed, Toast.LENGTH_LONG).show();
                return false;
            }
            apply.accept(result);
            return true;
        }, dismissed);
    }

    @SuppressWarnings("deprecation") // L3 bhk.gj uses real display pixels, not the dialog bounds.
    static AlertDialog openScreen(Activity owner, Bitmap image, Consumer<SquareCrop> accept,
            Consumer<AlertDialog> dismissed) {
        DisplayMetrics metrics = new DisplayMetrics();
        owner.getWindowManager().getDefaultDisplay().getRealMetrics(metrics);
        SquareCrop start = SquareCrop.screen(image.getWidth(), image.getHeight(),
                metrics.widthPixels, metrics.heightPixels);
        return show(owner, image, start, R.string.settings_theme_crop, crop -> {
            accept.accept(crop); // Immutable geometry; the editor renders it off the UI thread.
            return true;
        }, dismissed);
    }

    private interface Confirm { boolean use(SquareCrop crop); }

    private static AlertDialog show(Activity owner, Bitmap image, SquareCrop start, int title,
            Confirm confirm, Consumer<AlertDialog> dismissed) {
        SquareCropView view = new SquareCropView(owner, image, start, title == R.string.photo_square);
        final AlertDialog editor;
        final Button accept;
        if (title == R.string.photo_square) {
            // M304 ei.xml: an album toolbar above the crop view. M213 disables the
            // optional Durban controller, so don't show a permanent adjustment row.
            int toolbarColor = owner.getColor(R.color.photo_crop_toolbar);
            int stageColor = owner.getColor(R.color.photo_crop_stage);
            LinearLayout content = new LinearLayout(owner);
            content.setOrientation(LinearLayout.VERTICAL);
            content.setFitsSystemWindows(true);
            content.setBackgroundColor(stageColor);
            LinearLayout bar = new LinearLayout(owner);
            bar.setGravity(Gravity.CENTER_VERTICAL);
            bar.setBackgroundColor(toolbarColor);
            bar.setMinimumHeight(Math.round(48 * owner.getResources().getDisplayMetrics().density));
            Button back = toolbarAction(owner, R.string.photo_crop_back);
            bar.addView(back);
            TextView heading = new TextView(owner);
            heading.setText(R.string.photo_crop_title);
            heading.setTextColor(0xffffffff);
            heading.setTextSize(18);
            heading.setGravity(Gravity.CENTER);
            heading.setSingleLine(true);
            heading.setEllipsize(TextUtils.TruncateAt.END);
            LauncherSettingsMenu.markHeading(heading);
            bar.addView(heading, new LinearLayout.LayoutParams(0, -1, 1));
            accept = toolbarAction(owner, R.string.photo_crop_done);
            bar.addView(accept);
            content.addView(bar, -1, -2);
            content.addView(view, new LinearLayout.LayoutParams(-1, 0, 1));
            editor = new AlertDialog.Builder(owner).setView(content).create();
            back.setOnClickListener(v -> editor.dismiss());
            showSecurely(editor);
            editor.getWindow().setBackgroundDrawable(new ColorDrawable(stageColor));
            editor.getWindow().setLayout(-1, -1);
        } else {
            // The settings-theme crop retains its existing separate dialog and geometry.
            editor = new AlertDialog.Builder(owner).setTitle(title).setView(view)
                    .setNegativeButton(android.R.string.cancel, null)
                    .setNeutralButton(R.string.photo_adjust, null)
                    .setPositiveButton(android.R.string.ok, null).create();
            showSecurely(editor);
            editor.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(v -> view.performClick());
            accept = editor.getButton(AlertDialog.BUTTON_POSITIVE);
        }
        editor.setOnDismissListener(d -> {
            if (view.adjustments != null) view.adjustments.dismiss();
            dismissed.accept(editor);
        });
        // Keep a labeled alternative to gestures; this is not the original controller row.
        view.setOnClickListener(v -> {
            if (!editor.isShowing() || (view.adjustments != null && view.adjustments.isShowing())
                    || owner.isFinishing() || owner.isDestroyed()) return;
            view.adjustments = new AlertDialog.Builder(owner)
                    .setTitle(R.string.photo_adjust)
                    .setItems(R.array.photo_adjustments, (d, which) -> {
                        if (editor.isShowing() && !owner.isFinishing() && !owner.isDestroyed()) view.adjust(which);
                    }).setNegativeButton(android.R.string.cancel, null).create();
            showSecurely(view.adjustments);
        });
        accept.setOnClickListener(v -> {
            if (!editor.isShowing() || owner.isFinishing() || owner.isDestroyed()) return;
            if (view.releaseBounds && (!v.isAttachedToWindow() || !v.hasWindowFocus())) return;
            if (confirm.use(view.coveredCrop())) editor.dismiss();
        });
        return editor;
    }

    private static Button toolbarAction(Activity owner, int label) {
        Button action = new Button(owner, null, android.R.attr.borderlessButtonStyle);
        action.setText(label);
        action.setTextColor(0xffffffff);
        action.setAllCaps(false);
        return action;
    }

    private static void showSecurely(AlertDialog dialog) {
        dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        dialog.show();
    }

    private SquareCropView(Activity activity, Bitmap image, SquareCrop start, boolean releaseBounds) {
        super(activity);
        this.image = image;
        this.releaseBounds = releaseBounds;
        touchSlop = ViewConfiguration.get(activity).getScaledTouchSlop();
        crop = start;
        setFocusable(true);
        setContentDescription(activity.getString(R.string.photo_gestures));
        float density = getResources().getDisplayMetrics().density;
        inset = Math.round(16 * density);
        overlay.setStrokeWidth(Math.max(1, Math.round(density)));
        taps = new GestureDetector(activity, new GestureDetector.SimpleOnGestureListener() {
            @Override public boolean onDown(MotionEvent e) { return true; }

            @Override public boolean onSingleTapConfirmed(MotionEvent e) {
                return performClick();
            }

            @Override public boolean onDoubleTap(MotionEvent e) {
                return zoomAt(e);
            }
        });
    }

    private float side() {
        return (float) Math.max(1, Math.min((getWidth() - 2 * inset) / crop.frameX,
                (getHeight() - 2 * inset) / crop.frameY));
    }

    static Bitmap copy(Bitmap image, SquareCrop selection, int limit) {
        selection = selection.covered();
        Bitmap result = Bitmap.createBitmap(selection.outputWidth(limit),
                selection.outputHeight(limit), Bitmap.Config.ARGB_8888);
        Matrix transform = new Matrix();
        transform.setValues(selection.outputProjection(limit));
        new Canvas(result).drawBitmap(image, transform, new Paint(Paint.FILTER_BITMAP_FLAG));
        return result;
    }

    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        int size = inset * 24;
        setMeasuredDimension(resolveSize(size, widthSpec), resolveSize(size, heightSpec));
    }

    @Override protected void onDraw(Canvas canvas) {
        float cx = getWidth() / 2f, cy = getHeight() / 2f;
        float size = side(), w = (float) (size * crop.frameX), h = (float) (size * crop.frameY);
        float l = cx - w / 2, t = cy - h / 2;
        matrix.setValues(crop.projection(size, cx, cy));
        canvas.drawBitmap(image, matrix, photo);
        canvas.save();
        canvas.clipOutRect(l, t, l + w, t + h);
        canvas.drawColor(0x8c000000);
        canvas.restore();
        overlay.setStyle(Paint.Style.STROKE);
        overlay.setColor(0x80ffffff);
        for (int i = 1; i <= 2; i++) {
            float dx = w * i / 3, dy = h * i / 3;
            canvas.drawLine(l, t + dy, l + w, t + dy, overlay);
            canvas.drawLine(l + dx, t, l + dx, t + h, overlay);
        }
        overlay.setColor(0xffffffff);
        canvas.drawRect(l, t, l + w, t + h, overlay);
    }

    @Override protected void onSizeChanged(int width, int height, int oldWidth, int oldHeight) {
        super.onSizeChanged(width, height, oldWidth, oldHeight);
        if (oldWidth > 0 && oldHeight > 0) cancelInput();
    }

    @Override protected void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        cancelInput();
    }

    @Override protected void onDetachedFromWindow() {
        cancelInput();
        super.onDetachedFromWindow();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (releaseBounds && !focused) cancelInput();
    }

    private void stopCorrection() {
        ValueAnimator old = correction;
        correction = null;
        tapCorrection = false;
        if (old != null) old.cancel();
    }

    private SquareCrop coveredCrop() {
        stopCorrection();
        if (releaseBounds) crop = crop.covered();
        invalidate();
        return crop;
    }

    private boolean zoomAt(MotionEvent tap) {
        double x = (tap.getX() - getWidth() / 2f) / side();
        double y = (tap.getY() - getHeight() / 2f) / side();
        if (!releaseBounds) {
            crop = crop.doubleTap(x, y);
            invalidate();
            return true;
        }
        if (!trackingInput) return true;
        stopCorrection();
        SquareCrop start = crop, target = start.zoomTap(x, y, 1);
        if (!ValueAnimator.areAnimatorsEnabled()) {
            crop = target.covered();
            invalidate();
        } else if (start != target) {
            animateCrop(200, true, target, time -> start.zoomTap(x, y, (float) time),
                    () -> settle(true));
        } else {
            settle(true);
        }
        return true;
    }

    private void settle(boolean fromTap) {
        if (!releaseBounds || tapCorrection) return;
        stopCorrection();
        SquareCrop start = crop, fit = start.covered();
        if (start == fit) return;
        if (!ValueAnimator.areAnimatorsEnabled()) {
            crop = fit;
            invalidate();
            return;
        }
        animateCrop(500, fromTap, fit, time -> start.returningTo(fit, (float) time), null);
    }

    private void animateCrop(int duration, boolean fromTap, SquareCrop target,
            java.util.function.DoubleFunction<SquareCrop> frames, Runnable completed) {
        ValueAnimator moving = ValueAnimator.ofFloat(0f, 1f);
        correction = moving;
        tapCorrection = fromTap;
        moving.setDuration(duration);
        moving.setInterpolator(time -> time); // SquareCrop applies the original cubic curves.
        moving.addUpdateListener(frame -> {
            if (correction != frame) return;
            crop = frames.apply((float) frame.getAnimatedValue());
            invalidate();
        });
        moving.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator ended) {
                if (correction != ended) return;
                correction = null;
                tapCorrection = false;
                crop = target;
                invalidate();
                if (completed != null) completed.run();
            }
        });
        moving.start();
    }

    private void cancelInput() {
        if (releaseBounds) coveredCrop();
        // The crop lives in source coordinates; only the old viewport's gesture is invalid.
        trackingInput = false;
        drag.reset();
        long now = SystemClock.uptimeMillis();
        MotionEvent cancel = MotionEvent.obtain(now, now, MotionEvent.ACTION_CANCEL, 0, 0, 0);
        try {
            taps.onTouchEvent(cancel);
        } finally {
            cancel.recycle();
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            stopCorrection();
            trackingInput = true;
            downX = event.getX();
            downY = event.getY();
        }
        if (!trackingInput) return true;
        taps.onTouchEvent(event);
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) trackingInput = false;
        int count = event.getPointerCount();
        if (tapCorrection) {
            // The second tap owns both zoom and edge correction until a real drag or pinch.
            if (count > 1) stopCorrection();
            else if (action == MotionEvent.ACTION_MOVE && count == 1) {
                if (Math.hypot(event.getX() - downX, event.getY() - downY) <= touchSlop) return true;
                stopCorrection();
            }
        }
        if (action != MotionEvent.ACTION_MOVE) drag.reset();
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL
                || action == MotionEvent.ACTION_POINTER_UP || count < 1 || count > 2) {
            drag.reset();
            if (action == MotionEvent.ACTION_UP) settle(false);
            if (releaseBounds && action == MotionEvent.ACTION_CANCEL) coveredCrop();
            return true;
        }
        float cx = getWidth() / 2f, cy = getHeight() / 2f, size = side();
        double x = (event.getX(0) - cx) / size, y = (event.getY(0) - cy) / size;
        int id = event.getPointerId(0);
        crop = count == 1 ? drag.move(crop, id, x, y, !releaseBounds)
                : drag.move(crop, id, x, y, event.getPointerId(1),
                        (event.getX(1) - cx) / size, (event.getY(1) - cy) / size, !releaseBounds);
        invalidate();
        return true;
    }

    @Override public boolean performClick() {
        return super.performClick();
    }

    // Explicit alternative to touch gestures, not the hidden M213 controller row.
    private void adjust(int action) {
        if (releaseBounds) coveredCrop();
        switch (action) {
            case 0: crop = crop.zoom(1); break;
            case 1: crop = crop.zoom(-1); break;
            case 2: crop = crop.turn(-90); break;
            case 3: crop = crop.turn(90); break;
            case 4: crop = crop.change(0, 0, -.1, 0, 1, 0); break;
            case 5: crop = crop.change(0, 0, .1, 0, 1, 0); break;
            case 6: crop = crop.change(0, 0, 0, -.1, 1, 0); break;
            case 7: crop = crop.change(0, 0, 0, .1, 1, 0); break;
            default: return;
        }
        invalidate();
    }
}
