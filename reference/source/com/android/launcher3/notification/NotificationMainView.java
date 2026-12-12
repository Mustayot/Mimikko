package com.android.launcher3.notification;

import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.RippleDrawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.ba;
import com.android.launcher3.touch.SwipeDetector;
import com.android.launcher3.util.ac;

/* loaded from: classes.dex */
public class NotificationMainView extends FrameLayout implements SwipeDetector.b {
    private b RD;
    private SwipeDetector aga;
    private ViewGroup agt;
    private TextView mTextView;
    private TextView mTitleView;
    private int xa;

    @Override // com.android.launcher3.touch.SwipeDetector.b
    public void aD(boolean z) {
    }

    public NotificationMainView(Context context) {
        this(context, null, 0);
    }

    public NotificationMainView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public NotificationMainView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.agt = (ViewGroup) findViewById(ba.j.text_and_background);
        ColorDrawable colorDrawable = (ColorDrawable) this.agt.getBackground();
        this.xa = colorDrawable.getColor();
        this.agt.setBackground(new RippleDrawable(ColorStateList.valueOf(ac.aW(getContext())), colorDrawable, null));
        this.mTitleView = (TextView) this.agt.findViewById(ba.j.title);
        this.mTextView = (TextView) this.agt.findViewById(ba.j.text);
    }

    public void a(b bVar, View view) {
        a(bVar, view, false);
    }

    public void setSwipeDetector(SwipeDetector swipeDetector) {
        this.aga = swipeDetector;
    }

    public void a(b bVar, View view, boolean z) {
        this.RD = bVar;
        CharSequence charSequence = this.RD.title;
        CharSequence charSequence2 = this.RD.text;
        if (!TextUtils.isEmpty(charSequence) && !TextUtils.isEmpty(charSequence2)) {
            this.mTitleView.setText(charSequence.toString());
            this.mTextView.setText(charSequence2.toString());
        } else {
            this.mTitleView.setMaxLines(2);
            this.mTitleView.setText(TextUtils.isEmpty(charSequence) ? charSequence2.toString() : charSequence.toString());
            this.mTextView.setVisibility(8);
        }
        view.setBackground(this.RD.g(getContext(), this.xa));
        if (this.RD.afR != null) {
            setOnClickListener(this.RD);
        }
        setTranslationX(0.0f);
        setTag(new aa());
        if (z) {
            ObjectAnimator.ofFloat(this.agt, (Property<ViewGroup, Float>) ALPHA, 0.0f, 1.0f).setDuration(150L).start();
        }
    }

    public b getNotificationInfo() {
        return this.RD;
    }

    public boolean rV() {
        return this.RD != null && this.RD.afT;
    }

    public void rW() {
        Launcher S = Launcher.S(getContext());
        S.jf().cancelNotification(this.RD.afQ);
        S.gV().h(3, 4, 8);
    }

    @Override // com.android.launcher3.touch.SwipeDetector.b
    public boolean j(float f, float f2) {
        if (!rV()) {
            f = com.android.launcher3.touch.a.i(f, getWidth());
        }
        setTranslationX(f);
        animate().cancel();
        return true;
    }

    @Override // com.android.launcher3.touch.SwipeDetector.b
    public void b(float f, boolean z) {
        final boolean z2 = true;
        float f2 = 0.0f;
        if (rV()) {
            if (z) {
                f2 = f < 0.0f ? -getWidth() : getWidth();
            } else if (Math.abs(getTranslationX()) > getWidth() / 2) {
                f2 = getTranslationX() < 0.0f ? -getWidth() : getWidth();
            }
            SwipeDetector.c cVar = new SwipeDetector.c();
            cVar.Y(f);
            animate().setDuration(SwipeDetector.p(f, (f2 - getTranslationX()) / getWidth())).setInterpolator(cVar).translationX(f2).withEndAction(new Runnable() { // from class: com.android.launcher3.notification.NotificationMainView.1
                @Override // java.lang.Runnable
                public void run() {
                    NotificationMainView.this.aga.sA();
                    if (z2) {
                        NotificationMainView.this.rW();
                    }
                }
            }).start();
        }
        z2 = false;
        SwipeDetector.c cVar2 = new SwipeDetector.c();
        cVar2.Y(f);
        animate().setDuration(SwipeDetector.p(f, (f2 - getTranslationX()) / getWidth())).setInterpolator(cVar2).translationX(f2).withEndAction(new Runnable() { // from class: com.android.launcher3.notification.NotificationMainView.1
            @Override // java.lang.Runnable
            public void run() {
                NotificationMainView.this.aga.sA();
                if (z2) {
                    NotificationMainView.this.rW();
                }
            }
        }).start();
    }
}
