package org.mimikko.launcher.companion;

import android.annotation.SuppressLint;
import android.content.Context;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;

import com.android.launcher3.R;

import org.mimikko.launcher.companion.ReactionController.Hit;

/** A lower sibling of the icon container. Only an unclaimed model hit becomes our target. */
@SuppressLint("ViewConstructor") // Created only by the owning HomeCompanion, never inflated.
final class HomeFigure extends FigureView {
    private final HomeTouch gesture;
    private final HomeCompanion home;
    private final Runnable hold = this::onHold;

    HomeFigure(Context context, HomeCompanion home) {
        super(context, null);
        this.home = home;
        gesture = new HomeTouch(ViewConfiguration.get(context).getScaledTouchSlop(),
                ViewConfiguration.getLongPressTimeout());
        setContentDescription(context.getString(R.string.fixture_label));
    }

    void setTouchEnabled(boolean enabled) {
        setClickable(enabled);
        if (!enabled) cancelInput();
    }

    private void cancelInput() {
        removeCallbacks(hold);
        gesture.cancel();
    }

    private void onHold() {
        if (gesture.hold() == HomeTouch.Result.EDIT) home.editPage();
    }

    @Override
    public void setActive(boolean value) {
        if (!value) cancelInput();
        super.setActive(value);
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (!home.canReact()) {
            cancelInput();
            return false;
        }
        float x = event.getX();
        float y = event.getY();
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                removeCallbacks(hold);
                if (!gesture.down(hit(x, y), x, y, event.getEventTime())) {
                    return false;
                }
                postDelayed(hold, ViewConfiguration.getLongPressTimeout());
                break;
            case MotionEvent.ACTION_POINTER_DOWN:
                // Leave the first finger to Launcher3 interception. Reserve only a second
                // pointer on our own stream, before MOVE can enter pinch-to-overview.
                removeCallbacks(hold);
                getParent().requestDisallowInterceptTouchEvent(true);
                if (event.getPointerCount() == 2) gesture.secondPointer(span(event));
                else gesture.cancel();
                break;
            case MotionEvent.ACTION_MOVE:
                if (event.getPointerCount() == 2) gesture.scale(span(event));
                else gesture.move(x, y);
                break;
            case MotionEvent.ACTION_POINTER_UP:
                if (android.os.Build.VERSION.SDK_INT >= 33
                        && (event.getFlags() & MotionEvent.FLAG_CANCELED) != 0) gesture.cancel();
                break;
            case MotionEvent.ACTION_UP:
                removeCallbacks(hold);
                switch (gesture.up(x, y, event.getEventTime())) {
                    case HEAD: performClick(); break;
                    case BODY: if (home.canTap()) tap(Hit.BODY); break;
                    case TEAL: home.setTeal(true); break;
                    case PLUM: home.setTeal(false); break;
                    default: break;
                }
                break;
            case MotionEvent.ACTION_CANCEL:
                removeCallbacks(hold);
                gesture.cancel();
                break;
        }
        return true;
    }

    private static float span(MotionEvent event) {
        return (float) Math.hypot(event.getX(0) - event.getX(1), event.getY(0) - event.getY(1));
    }

    @Override
    public boolean performClick() {
        return home.canTap() && super.performClick();
    }

    @Override
    void reacted(ReactionController.Motion motion) {
        home.reacted(motion);
    }

    private boolean canUseFigureAction(int action) {
        if (!isShown()) return false;
        if (action == R.id.bird_sleep) return home.canTap();
        return action == R.id.bird_settings && home.canPresentFixture();
    }

    private void offerFigureAction(AccessibilityNodeInfo info, int action, int label) {
        if (canUseFigureAction(action)) {
            info.addAction(new AccessibilityNodeInfo.AccessibilityAction(
                    action, getContext().getString(label)));
        }
    }

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        offerFigureAction(info, R.id.bird_sleep, R.string.bird_sleep);
        offerFigureAction(info, R.id.bird_settings, R.string.bird_settings);
    }

    @Override
    public boolean performAccessibilityAction(int action, Bundle arguments) {
        if (action == R.id.bird_sleep) return canUseFigureAction(action) && tap(Hit.BODY);
        if (action == R.id.bird_settings) {
            if (!canUseFigureAction(action)) return false;
            home.showPage(HomePages.SERVICE);
            return true;
        }
        return super.performAccessibilityAction(action, arguments);
    }
}
