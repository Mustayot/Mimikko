package com.android.launcher3.notification;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.graphics.Rect;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.util.Property;
import android.view.MotionEvent;
import android.view.View;
import android.widget.TextView;
import com.android.launcher3.aa;
import com.android.launcher3.ac;
import com.android.launcher3.ba;
import com.android.launcher3.graphics.IconPalette;
import com.android.launcher3.notification.NotificationFooterLayout;
import com.android.launcher3.popup.PopupItemView;
import com.android.launcher3.touch.SwipeDetector;
import def.go;
import def.gq;
import def.he;
import def.hl;
import java.util.List;

/* loaded from: classes.dex */
public class NotificationItemView extends PopupItemView implements he.a {
    private static final Rect KM = new Rect();
    private TextView afW;
    private TextView afX;
    private NotificationMainView afY;
    private NotificationFooterLayout afZ;
    private SwipeDetector aga;
    private boolean agb;
    private int agc;

    public NotificationItemView(Context context) {
        this(context, null, 0);
    }

    public NotificationItemView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public NotificationItemView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.agc = 0;
    }

    @Override // com.android.launcher3.popup.PopupItemView, android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.afW = (TextView) findViewById(ba.j.notification_text);
        this.afX = (TextView) findViewById(ba.j.notification_count);
        this.afY = (NotificationMainView) findViewById(ba.j.main_view);
        this.afZ = (NotificationFooterLayout) findViewById(ba.j.footer);
        this.aga = new SwipeDetector(getContext(), this.afY, SwipeDetector.akp);
        this.aga.d(3, false);
        this.afY.setSwipeDetector(this.aga);
    }

    public NotificationMainView getMainView() {
        return this.afY;
    }

    public int getHeightMinusFooter() {
        if (this.afZ.getParent() == null) {
            return getHeight();
        }
        return getHeight() - (this.afZ.getHeight() - getResources().getDimensionPixelSize(ba.g.notification_empty_footer_height));
    }

    public Animator c(int i, boolean z) {
        AnimatorSet kt = ac.kt();
        Rect rect = new Rect(this.ahP);
        Rect rect2 = new Rect(this.ahP);
        if (z) {
            rect2.top += i;
        } else {
            rect2.bottom -= i;
        }
        kt.play(new gq(getBackgroundRadius(), getBackgroundRadius(), rect, rect2, this.Rq).b(this, false));
        View findViewById = findViewById(ba.j.gutter_bottom);
        if (findViewById != null && findViewById.getVisibility() == 0) {
            ObjectAnimator ofFloat = ObjectAnimator.ofFloat(findViewById, (Property<View, Float>) TRANSLATION_Y, -i);
            ofFloat.addListener(new go(TRANSLATION_Y, Float.valueOf(0.0f)));
            kt.play(ofFloat);
        }
        return kt;
    }

    public void a(int i, @Nullable IconPalette iconPalette) {
        this.afX.setText(i <= 1 ? "" : String.valueOf(i));
        if (iconPalette != null) {
            if (this.agc == 0) {
                this.agc = IconPalette.resolveContrastColor(getContext(), iconPalette.dominantColor, com.android.launcher3.util.ac.h(getContext(), ba.d.popupColorPrimary));
            }
            this.afW.setTextColor(this.agc);
            this.afX.setTextColor(this.agc);
        }
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.afY.getNotificationInfo() == null) {
            return false;
        }
        getParent().requestDisallowInterceptTouchEvent(true);
        this.aga.onTouchEvent(motionEvent);
        return this.aga.sw();
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.afY.getNotificationInfo() == null) {
            return false;
        }
        return this.aga.onTouchEvent(motionEvent) || super.onTouchEvent(motionEvent);
    }

    public void p(List<b> list) {
        if (list.isEmpty()) {
            return;
        }
        this.afY.a(list.get(0), this.ahQ);
        for (int i = 1; i < list.size(); i++) {
            this.afZ.b(list.get(i));
        }
        this.afZ.rN();
    }

    public void o(List<String> list) {
        if (((this.afY.getNotificationInfo() == null || list.contains(this.afY.getNotificationInfo().afQ)) ? false : true) && !this.agb) {
            this.agb = true;
            this.afY.setVisibility(4);
            this.afY.setTranslationX(0.0f);
            this.ahQ.getGlobalVisibleRect(KM);
            this.afZ.a(KM, new NotificationFooterLayout.a() { // from class: com.android.launcher3.notification.NotificationItemView.1
                @Override // com.android.launcher3.notification.NotificationFooterLayout.a
                public void d(b bVar) {
                    if (bVar != null) {
                        NotificationItemView.this.afY.a(bVar, NotificationItemView.this.ahQ, true);
                        NotificationItemView.this.afY.setVisibility(0);
                    }
                    NotificationItemView.this.agb = false;
                }
            });
            return;
        }
        this.afZ.o(list);
    }

    @Override // def.he.a
    public void a(View view, aa aaVar, hl.f fVar, hl.f fVar2) {
        fVar.ze = 8;
        fVar2.containerType = 9;
    }
}
