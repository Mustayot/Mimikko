package com.android.launcher3.shortcuts;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.ba;
import com.android.launcher3.bf;

/* loaded from: classes.dex */
public class DeepShortcutTextView extends BubbleTextView {
    private final Rect ajb;
    private final int ajc;
    private boolean ajd;

    @Override // com.android.launcher3.BubbleTextView
    protected void b(Drawable drawable) {
    }

    public DeepShortcutTextView(Context context) {
        this(context, null, 0);
    }

    public DeepShortcutTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public DeepShortcutTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.ajb = new Rect();
        this.ajd = true;
        Resources resources = getResources();
        this.ajc = resources.getDimensionPixelSize(ba.g.popup_padding_end) + resources.getDimensionPixelSize(ba.g.deep_shortcut_drag_handle_size) + (resources.getDimensionPixelSize(ba.g.deep_shortcut_drawable_padding) / 2);
    }

    @Override // com.android.launcher3.BubbleTextView, android.widget.TextView, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        this.ajb.set(0, 0, this.ajc, getMeasuredHeight());
        if (bf.b(getResources())) {
            return;
        }
        this.ajb.offset(getMeasuredWidth() - this.ajb.width(), 0);
    }

    @Override // com.android.launcher3.BubbleTextView, android.widget.TextView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.ajd = !this.ajb.contains((int) motionEvent.getX(), (int) motionEvent.getY());
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public boolean performClick() {
        return this.ajd && super.performClick();
    }
}
