package org.mimikko.launcher;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityManager;
import android.widget.DatePicker;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.Scroller;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.util.Calendar;
import java.util.GregorianCalendar;
import java.util.function.Supplier;

/** M143.3 inline and M188 modal wheels. A native editor can take over the current selection. */
final class BirthdayPicker extends HorizontalScrollView {
    // M188 aCr: c4 / c_ and the unit-label color from lw.
    private static final int DISABLED = 0xffcccccc;
    private static final int SELECTED = 0xfff7657c;
    private static final int UNIT = 0xff536d8a;
    private final BirthdayWheel wheel;
    private final int desiredWidth;
    private final Supplier<DatePicker> editor;
    private final LinearLayout row;
    private final Drum day;
    private final AccessibilityManager services;
    private final Runnable editRequested = this::edit;
    private final Runnable checkEditor = this::checkInput;
    private final AccessibilityManager.AccessibilityStateChangeListener assistance = enabled -> {
        if (enabled && isAttachedToWindow()) post(checkEditor);
    };

    BirthdayPicker(Context context, GuidePresenter guide, Supplier<DatePicker> editor) {
        this(context, new BirthdayWheel(guide, new GregorianCalendar().get(Calendar.YEAR)), editor);
    }

    BirthdayPicker(Context context, BirthdayWheel wheel, Supplier<DatePicker> editor) {
        super(context);
        this.editor = editor;
        this.wheel = wheel;
        row = new LinearLayout(context);
        row.setGravity(Gravity.CENTER);
        row.setMotionEventSplittingEnabled(false);
        addField(Calendar.YEAR, R.string.guide_year);
        addField(Calendar.MONTH, R.string.guide_month);
        day = addField(Calendar.DAY_OF_MONTH, R.string.guide_day);
        row.setOnClickListener(v -> post(editRequested));
        row.setFocusable(true);
        row.setContentDescription(context.getString(R.string.guide_date));
        int free = MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED);
        row.measure(free, free);
        int inset = wheel.modal ? dp(10) : 0;
        desiredWidth = row.getMeasuredWidth() + 2 * inset;
        services = context.getSystemService(AccessibilityManager.class);
        if (needsEditor()) {
            addView(editor.get(), LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        } else if (wheel.modal) {
            setFillViewport(true);
            setPadding(inset, inset, inset, inset);
            addView(row, LayoutParams.WRAP_CONTENT, dp(240) - 2 * inset);
        } else {
            addView(row, LayoutParams.WRAP_CONTENT, dp(120));
        }
    }

    private boolean needsEditor() {
        Configuration config = getResources().getConfiguration();
        int width = getWidth() > 0 ? getWidth() : dp(config.screenWidthDp);
        // An accessibility event observer alone does not require replacing the date wheels.
        boolean assisted = services != null && services.isEnabled()
                && (services.isTouchExplorationEnabled()
                || !services.getEnabledAccessibilityServiceList(AccessibilityServiceInfo.FEEDBACK_ALL_MASK).isEmpty());
        return BirthdayWheel.useEditor(desiredWidth, width, assisted,
                config.keyboard == Configuration.KEYBOARD_QWERTY, config.fontScale > 1f);
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (row.getParent() != this) return;
        if (services != null) services.addAccessibilityStateChangeListener(assistance);
        post(checkEditor);
    }

    @Override protected void onConfigurationChanged(Configuration config) {
        super.onConfigurationChanged(config);
        if (row.getParent() == this) post(checkEditor);
    }

    @Override protected void onSizeChanged(int width, int height, int oldWidth, int oldHeight) {
        super.onSizeChanged(width, height, oldWidth, oldHeight);
        // The guide column and the profile dialog can both be narrower than the screen.
        if (width > 0 && width < desiredWidth && row.getParent() == this) post(checkEditor);
    }

    private void checkInput() {
        // A resize or service change may already have been reversed by the time layout finishes.
        if (needsEditor()) edit();
    }

    private void stopWatching() {
        removeCallbacks(checkEditor);
        removeCallbacks(editRequested);
        if (services != null) services.removeAccessibilityStateChangeListener(assistance);
    }

    @Override protected void onDetachedFromWindow() {
        stopWatching();
        super.onDetachedFromWindow();
    }

    private int dp(int value) {
        return GuideForm.dp(getContext(), value);
    }

    private Drum addField(int field, int label) {
        Drum drum = new Drum(getContext(), field);
        row.addView(drum);
        TextView unit = new TextView(getContext());
        if (!wheel.modal) GuideForm.textMetrics(unit);
        unit.setText(label);
        unit.setTextColor(wheel.modal ? UNIT : Color.WHITE);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        params.setMarginStart(dp(8));
        if (field != Calendar.DAY_OF_MONTH) params.setMarginEnd(dp(8));
        row.addView(unit, params);
        return drum;
    }

    boolean ownsEditor(DatePicker candidate) {
        return isEnabled() && isAttachedToWindow() && getChildAt(0) == candidate;
    }

    void commitEditorInput() {
        View current = getChildAt(0);
        if (current instanceof DatePicker && ownsEditor((DatePicker) current)) {
            // NumberPicker validates typed input on focus loss, not when Next is tapped.
            current.clearFocus();
        }
    }

    private void edit() {
        if (!isEnabled() || !isAttachedToWindow() || row.getParent() != this) return;
        stopWatching();
        removeView(row);
        if (wheel.modal) setPadding(0, 0, 0, 0);
        DatePicker picker = editor.get();
        addView(picker, LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        picker.requestFocus();
    }

    private final class Drum extends View {
        private final int field;
        private final String[] numbers;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.DITHER_FLAG
                | Paint.LINEAR_TEXT_FLAG);
        private final Camera camera = new Camera();
        private final Matrix tilt = new Matrix();
        private final Matrix distance = new Matrix();
        private final Scroller scroll;
        private final ViewConfiguration input;
        private VelocityTracker tracker;
        private int origin;
        private int offset;
        private int down;
        private int previous;
        private boolean dragged;
        private boolean interruptedSettle;
        private LocalDate settleBase;
        private long settleRevision;

        Drum(Context context, int field) {
            super(context);
            this.field = field;
            input = ViewConfiguration.get(context);
            scroll = new Scroller(context);
            int count = field == Calendar.DAY_OF_MONTH ? 31 : wheel.max(field);
            numbers = new String[count - wheel.min(field) + 1];
            for (int i = 0; i < numbers.length; i++) {
                numbers[i] = Integer.toString(wheel.min(field) + i);
            }
            paint.setTextSize(wheel.modal ? dp(16)
                    : getResources().getDimensionPixelSize(R.dimen.guide_birthday_number));
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setColor(Color.WHITE);
            if (!wheel.modal) setPadding(dp(6), 0, dp(6), 0);
            setOnClickListener(v -> BirthdayPicker.this.post(editRequested));
            reset();
        }

        @Override protected void onMeasure(int widthSpec, int heightSpec) {
            Paint.FontMetrics metrics = paint.getFontMetrics();
            int width = (int) paint.measureText(field == Calendar.YEAR ? "0000" : "00");
            int height = wheel.height((int) (metrics.bottom - metrics.top), dp(12),
                    wheel.modal ? dp(240) - 2 * dp(10) : dp(120));
            setMeasuredDimension(resolveSize(width + getPaddingLeft() + getPaddingRight(), widthSpec),
                    resolveSize(height, heightSpec));
        }

        private int step() {
            return Math.max(1, getHeight() / wheel.rows());
        }

        @Override protected void onDraw(Canvas canvas) {
            int center = getHeight() / 2;
            int base = (int) (center - (paint.ascent() + paint.descent()) / 2f);
            if (base <= 0) return;
            int x = getWidth() / 2;
            int step = step();
            int middle = origin - offset / step;
            int max = wheel.max(field);
            int edge = wheel.rows() / 2 + 1;
            canvas.save();
            canvas.clipRect(getPaddingLeft(), 0, getWidth() - getPaddingRight(), getHeight());
            for (int i = -edge; i <= edge; i++) {
                int number = middle + i;
                if (number < wheel.min(field) || number > max) continue;
                int y = step * i + offset % step;
                float angle = BirthdayWheel.angle(y, base);
                int rise = BirthdayWheel.rise(angle, center);
                int pivot = center - rise;
                camera.save();
                camera.rotateX(angle);
                camera.getMatrix(tilt);
                camera.restore();
                camera.save();
                camera.translate(0, 0, BirthdayWheel.depth(angle, center));
                camera.getMatrix(distance);
                camera.restore();
                tilt.postConcat(distance);
                tilt.preTranslate(-x, -pivot);
                tilt.postTranslate(x, pivot);
                canvas.save();
                canvas.concat(tilt);
                String text = numbers[number - wheel.min(field)];
                if (wheel.modal) {
                    // L3 clips after projection: a digit can cross the band during a drag.
                    int top = center - step / 2;
                    int bottom = center + step / 2;
                    canvas.save();
                    canvas.clipOutRect(0, top, getWidth(), bottom);
                    paint.setColor(DISABLED);
                    canvas.drawText(text, x, base - rise, paint);
                    canvas.restore();
                    canvas.clipRect(0, top, getWidth(), bottom);
                    paint.setColor(SELECTED);
                    canvas.drawText(text, x, base - rise, paint);
                } else {
                    paint.setAlpha(BirthdayWheel.alpha(y, base));
                    canvas.drawText(text, x, base - rise, paint);
                }
                canvas.restore();
            }
            canvas.restore();
        }

        private void reset() {
            scroll.forceFinished(true);
            interruptedSettle = false;
            settleBase = null;
            origin = wheel.value(field);
            offset = 0;
            invalidate();
        }

        @Override public boolean onTouchEvent(MotionEvent event) {
            if (!isEnabled()) return false;
            int action = event.getActionMasked();
            int y = (int) event.getY();
            if (action == MotionEvent.ACTION_DOWN) {
                getParent().requestDisallowInterceptTouchEvent(true);
                interruptedSettle = !scroll.isFinished();
                if (!interruptedSettle) settleBase = null;
                scroll.forceFinished(true);
                down = previous = y;
                dragged = false;
                recycleTracker();
                tracker = VelocityTracker.obtain();
            }
            if (tracker == null) return false;
            tracker.addMovement(event);
            if (action == MotionEvent.ACTION_MOVE) {
                dragged |= Math.abs(y - down) >= input.getScaledTouchSlop();
                if (dragged) {
                    offset += y - previous;
                    previous = y;
                    invalidate();
                }
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL
                    || action == MotionEvent.ACTION_POINTER_DOWN) {
                getParent().requestDisallowInterceptTouchEvent(false);
                boolean resettle = dragged || interruptedSettle;
                if (action == MotionEvent.ACTION_UP && resettle) {
                    int velocity = 0;
                    // Stopping a running wheel without a new drag settles its drawn row.
                    if (dragged) {
                        tracker.computeCurrentVelocity(1000, input.getScaledMaximumFlingVelocity());
                        velocity = (int) tracker.getYVelocity();
                    }
                    settle(velocity);
                } else {
                    reset();
                }
                recycleTracker();
                if (action == MotionEvent.ACTION_UP && !resettle) performClick();
            }
            return true;
        }

        @Override public boolean performClick() {
            return super.performClick();
        }

        private void settle(int velocity) {
            int step = step();
            int low = (origin - wheel.max(field)) * step;
            int high = (origin - wheel.min(field)) * step;
            if (Math.abs(velocity) > input.getScaledMinimumFlingVelocity()) {
                scroll.fling(0, offset, 0, velocity, 0, 0, low, high);
                scroll.setFinalY(BirthdayWheel.snap(offset, scroll.getFinalY(), step, low, high));
            } else {
                int target = BirthdayWheel.snap(offset, offset, step, low, high);
                scroll.startScroll(0, offset, 0, target - offset);
            }
            // Keep immediate draft handoff, but an interruption may revise this
            // still-moving target. Reuse its original civil date only if no
            // other input has changed the draft since this drum published it.
            if (!interruptedSettle || settleBase == null || settleRevision != wheel.revision()) {
                settleBase = wheel.date();
            }
            wheel.release(field, origin, scroll.getFinalY(), step, settleBase);
            settleRevision = wheel.revision();
            if (field != Calendar.DAY_OF_MONTH) day.reset();
            postInvalidateOnAnimation();
        }

        @Override public void computeScroll() {
            if (scroll.computeScrollOffset()) {
                offset = scroll.getCurrY();
                postInvalidateOnAnimation();
            } else if (tracker == null && offset != 0) {
                reset();
            }
        }

        private void recycleTracker() {
            if (tracker != null) tracker.recycle();
            tracker = null;
        }

        @Override protected void onDetachedFromWindow() {
            recycleTracker();
            reset();
            super.onDetachedFromWindow();
        }
    }
}
