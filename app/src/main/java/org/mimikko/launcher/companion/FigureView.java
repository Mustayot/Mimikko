package org.mimikko.launcher.companion;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

import org.mimikko.launcher.companion.ReactionController.Frame;
import org.mimikko.launcher.companion.ReactionController.Gesture;
import org.mimikko.launcher.companion.ReactionController.Hit;

/** A source-drawn test bird. No work is scheduled between reactions. */
public class FigureView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final FigurePose pose = new FigurePose();
    private final FigureTouch touch;
    private final ReactionController controller;
    private int variant;
    private boolean alternate;
    private boolean missing;
    private boolean active;

    public FigureView(Context context, AttributeSet attrs) {
        super(context, attrs);
        ViewConfiguration config = ViewConfiguration.get(context);
        touch = new FigureTouch(config.getScaledTouchSlop(), config.getScaledMinimumFlingVelocity(),
                ViewConfiguration.getLongPressTimeout());
        controller = new ReactionController(SystemClock::uptimeMillis, n -> variant++ % n,
                new FigureAudio());
        controller.pause();
        setClickable(true);
        setFocusable(true);
        setSoundEffectsEnabled(false);
    }

    public void setActive(boolean value) {
        if (active == value) return;
        active = value;
        touch.cancel();
        if (value) {
            controller.resume();
            invalidate();
        } else {
            controller.pause();
        }
    }

    public void dispose() {
        setActive(false);
        controller.dispose();
    }

    public void setAlternate(boolean value) {
        alternate = value;
        invalidate();
    }

    public void setMuted(boolean value) {
        controller.setMuted(value);
    }

    public void setMissing(boolean value) {
        missing = value;
    }

    @Override
    protected void onDetachedFromWindow() {
        setActive(false);
        super.onDetachedFromWindow();
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (!active) return false;
        float x = event.getX();
        float y = event.getY();
        long time = event.getEventTime();
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                return touch.down(hit(x, y), x, y, time);
            case MotionEvent.ACTION_MOVE:
                touch.move(x, y);
                break;
            case MotionEvent.ACTION_UP:
                if (touch.up(x, y, time, controller, !missing) != null) {
                    super.performClick(); // Announce only; do not run the accessibility action twice.
                    invalidate();
                }
                break;
            case MotionEvent.ACTION_POINTER_DOWN:
            case MotionEvent.ACTION_CANCEL:
                touch.cancel();
                break;
        }
        return true;
    }

    final Hit hit(float x, float y) {
        if (!active) return Hit.MISS;
        pose.update(getWidth(), getHeight(), controller.frame());
        return pose.hit(x, y);
    }

    @Override
    public boolean performClick() {
        if (!tap(Hit.HEAD)) return false;
        super.performClick();
        return true;
    }

    final boolean tap(Hit target) {
        if (!active || controller.react(target, Gesture.TAP, !missing) == null) return false;
        invalidate();
        return true;
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (!active) return;
        Frame frame = controller.frame();
        pose.update(getWidth(), getHeight(), frame);
        canvas.save();
        float cx = getWidth() / 2f;
        float cy = getHeight() / 2f;
        paint.setColor(0x22472F45);
        canvas.drawOval(cx - 42 * pose.scale, cy + 74 * pose.scale,
                cx + 42 * pose.scale, cy + 82 * pose.scale, paint);
        canvas.translate(pose.x, pose.y);
        canvas.scale(pose.scale, pose.scale);
        paint.setColor(0xFFF4A55E);
        canvas.drawOval(-24, 67, -4, 77, paint);
        canvas.drawOval(4, 67, 24, 77, paint);
        paint.setColor(alternate ? 0xFF296973 : 0xFF783759);
        canvas.drawCircle(0, FigurePose.BODY_Y, FigurePose.BODY_RADIUS, paint);
        canvas.drawCircle(0, FigurePose.HEAD_Y, FigurePose.HEAD_RADIUS, paint);
        paint.setColor(0xFFFFEDCB);
        canvas.drawOval(-24, 13, 24, 66, paint);
        canvas.drawCircle(-12, -32, 17, paint);
        canvas.drawCircle(12, -32, 17, paint);
        paint.setColor(0xFF34293C);
        float eye = frame.sleeping ? 1 : 5;
        canvas.drawOval(-17, -34 - eye, -9, -34 + eye, paint);
        canvas.drawOval(9, -34 - eye, 17, -34 + eye, paint);
        paint.setColor(0xFFF4A55E);
        canvas.drawOval(-7, -26, 7, frame.mouthOpen ? -10 : -21, paint);
        paint.setColor(alternate ? 0xFF9BDAC8 : 0xFFEC8491);
        canvas.drawRoundRect(-30, -5, 30, 6, 5, 5, paint);
        canvas.drawRoundRect(9, 2, 19, 25, 4, 4, paint);
        canvas.restore();
        if (frame.command != null) postInvalidateOnAnimation();
    }
}
