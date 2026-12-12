package com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets;

import android.content.Context;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.FrameLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.bc;
import com.android.launcher3.bd;
import com.android.launcher3.bf;
import com.android.launcher3.dragndrop.DragLayer;
import com.android.launcher3.h;

/* loaded from: classes2.dex */
public class MimikkoSpecAppWidgetHostView extends FrameLayout implements View.OnLongClickListener, DragLayer.a {
    private boolean BV;
    private a csn;
    private final Context mContext;
    private final h rw;
    private final bd ry;
    private float rz;

    public interface a {
        void q(ViewGroup viewGroup);

        void r(ViewGroup viewGroup);
    }

    public MimikkoSpecAppWidgetHostView(Context context) {
        super(context);
        this.mContext = context;
        this.rw = new h(this, this);
        this.ry = new bd(new bc(this), this);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        this.BV = b(this);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.rw.cancelLongPress();
        }
        if (this.rw.hP()) {
            this.rw.cancelLongPress();
            return true;
        }
        if (this.ry.l(motionEvent)) {
            this.rw.cancelLongPress();
            return true;
        }
        switch (motionEvent.getAction()) {
            case 0:
                DragLayer jq = Launcher.S(getContext()).jq();
                if (this.BV) {
                    jq.requestDisallowInterceptTouchEvent(true);
                }
                if (!this.ry.mv()) {
                    this.rw.hO();
                }
                jq.setTouchCompleteListener(this);
                break;
            case 1:
            case 3:
                this.rw.cancelLongPress();
                break;
            case 2:
                if (!bf.pointInView(this, motionEvent.getX(), motionEvent.getY(), this.rz)) {
                    this.rw.cancelLongPress();
                    break;
                }
                break;
        }
        return true;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        switch (motionEvent.getAction()) {
            case 1:
            case 3:
                this.rw.cancelLongPress();
                break;
            case 2:
                if (!bf.pointInView(this, motionEvent.getX(), motionEvent.getY(), this.rz)) {
                    this.rw.cancelLongPress();
                    break;
                }
                break;
        }
        return false;
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        if (this.BV) {
            Launcher.S(getContext()).jq().requestDisallowInterceptTouchEvent(false);
        }
        view.performLongClick();
        return true;
    }

    @Override // android.view.View
    public void cancelLongPress() {
        super.cancelLongPress();
        this.rw.cancelLongPress();
    }

    @Override // com.android.launcher3.dragndrop.DragLayer.a
    public void kG() {
        if (this.rw.hP()) {
            return;
        }
        this.rw.cancelLongPress();
    }

    private boolean b(ViewGroup viewGroup) {
        if (viewGroup instanceof AdapterView) {
            return true;
        }
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if ((childAt instanceof ViewGroup) && b((ViewGroup) childAt)) {
                return true;
            }
        }
        return false;
    }

    public void setCallback(a aVar) {
        this.csn = aVar;
    }

    public static MimikkoSpecAppWidgetHostView eA(Context context) {
        return new MimikkoSpecAppWidgetHostView(context);
    }
}
