package org.mimikko.launcher.companion;

import android.content.Context;
import android.graphics.Canvas;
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
    private final BirdRenderer renderer = new BirdRenderer();
    private final FigureTouch touch;
    private final ReactionController controller;
    private final FigureAudio audio;
    private int variant;
    private boolean alternate, owl, cape, hoot, decorated;
    private boolean missing;
    private boolean active;

    public FigureView(Context context, AttributeSet attrs) {
        super(context, attrs);
        ViewConfiguration config = ViewConfiguration.get(context);
        touch = new FigureTouch(config.getScaledTouchSlop(), config.getScaledMinimumFlingVelocity(),
                ViewConfiguration.getLongPressTimeout());
        audio = new FigureAudio(context);
        controller = new ReactionController(SystemClock::uptimeMillis, n -> variant++ % n, audio);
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

    final void applyLook(BirdSelection.Look next) {
        if (owl != next.owl || hoot != next.hoot) {
            // A down event on the old character cannot become an up event on the new one.
            boolean wasActive = active;
            setActive(false);
            controller.selectBird(next.owl);
            controller.selectCall(next.hoot);
            setActive(wasActive);
        }
        audio.setClip(next.pcm);
        owl = next.owl;
        hoot = next.hoot;
        cape = next.cape;
        setAlternate(next.teal);
    }

    final void setProgress(CompanionState.Progress progress) {
        controller.setProgress(progress);
        decorated = progress.feathers > 0;
        invalidate();
    }

    public void setAlternate(boolean value) {
        alternate = value;
        invalidate();
    }

    public void setMuted(boolean value) {
        controller.setMuted(value);
    }

    final void setTouchVoiceEnabled(boolean value) {
        controller.setTouchVoiceEnabled(value);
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
        return renderer.hit(getWidth(), getHeight(), controller.frame(), x, y);
    }

    @Override
    public boolean performClick() {
        if (!tap(Hit.HEAD)) return false;
        super.performClick();
        return true;
    }

    final boolean tap(Hit target) {
        if (!active) return false;
        ReactionController.Command command = controller.react(target, Gesture.TAP, !missing);
        if (command == null) return false;
        reacted(command.motion);
        invalidate();
        return true;
    }

    void reacted(ReactionController.Motion motion) {}

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (!active) return;
        Frame frame = controller.frame();
        renderer.draw(canvas, getWidth(), getHeight(), frame, owl, cape, alternate, decorated);
        if (frame.command != null) postInvalidateOnAnimation();
    }
}
