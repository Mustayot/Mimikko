package org.mimikko.launcher.proxy;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ScrollView;

/** M128's buttons paint above the role; blank rail space only scrolls on a short window. */
public final class AssistantTabRail extends ScrollView {
    private boolean scrollStroke;

    public AssistantTabRail(Context context, AttributeSet attributes) {
        super(context, attributes);
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) {
            // The sole LinearLayout has no margins. Match the scrollable
            // extent and keep the decision for the whole framework stream.
            View content = getChildAt(0);
            scrollStroke = content != null && getHeight() > 0
                    && content.getHeight() > getHeight() - getPaddingTop() - getPaddingBottom();
        }
        return scrollStroke && super.onInterceptTouchEvent(event);
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        // ViewGroup still tries its real buttons first. If none took this
        // DOWN, return it to ordinary sibling dispatch, never forward it ourselves.
        return scrollStroke && super.onTouchEvent(event);
    }
}
