package com.mimikko.mimikkoui.launcher3.customization.gesture.core;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import com.android.launcher3.ba;
import com.mimikko.mimikkoui.launcher3.views.DrawerLayout;
import def.ayj;
import def.aym;
import def.ayn;
import def.ayp;
import def.bgt;
import def.bjm;

/* loaded from: classes2.dex */
public class GestureDrawerLayout extends DrawerLayout {
    private aym coh;
    private DrawerLayout.c coi;
    private a coj;
    private int cok;
    private ayp col;

    public GestureDrawerLayout(@NonNull Context context) {
        super(context);
        this.col = new ayp() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.core.GestureDrawerLayout.1
            @Override // def.ayp
            public void lx(int i) {
                switch (i) {
                    case 0:
                        GestureDrawerLayout.this.akm();
                        break;
                    case 1:
                        GestureDrawerLayout.this.akn();
                        break;
                }
            }

            @Override // def.ayp
            public boolean isShowing() {
                return GestureDrawerLayout.this.coh.akh();
            }
        };
    }

    public GestureDrawerLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        super(context, attributeSet);
        this.col = new ayp() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.core.GestureDrawerLayout.1
            @Override // def.ayp
            public void lx(int i) {
                switch (i) {
                    case 0:
                        GestureDrawerLayout.this.akm();
                        break;
                    case 1:
                        GestureDrawerLayout.this.akn();
                        break;
                }
            }

            @Override // def.ayp
            public boolean isShowing() {
                return GestureDrawerLayout.this.coh.akh();
            }
        };
    }

    public GestureDrawerLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.col = new ayp() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.core.GestureDrawerLayout.1
            @Override // def.ayp
            public void lx(int i2) {
                switch (i2) {
                    case 0:
                        GestureDrawerLayout.this.akm();
                        break;
                    case 1:
                        GestureDrawerLayout.this.akn();
                        break;
                }
            }

            @Override // def.ayp
            public boolean isShowing() {
                return GestureDrawerLayout.this.coh.akh();
            }
        };
    }

    public void a(aym aymVar, DrawerLayout.c cVar, com.mimikko.mimikkoui.launcher3.customization.a aVar) {
        this.coh = aymVar;
        this.coi = cVar;
        setTension(1.3f);
        setOverScrollDistance(bgt.dip2px(getContext(), 25.0f));
        this.cok = getResources().getDimensionPixelSize(ba.g.drawer_margin);
        a(cVar);
        setSystemUiVisibility(1792);
        this.coj = new a(aVar);
        this.coj.a(this.col);
        aVar.jq().setQuickMenuTransitionController(this.coj);
    }

    private void akl() {
        requestLayout();
        invalidate();
    }

    public void s(View view, int i) {
        DrawerLayout.LayoutParams layoutParams = new DrawerLayout.LayoutParams(-1, -1);
        layoutParams.gravity = ayj.ls(i);
        layoutParams.setMarginEnd(this.cok);
        addView(view, layoutParams);
        akl();
    }

    @Override // com.mimikko.mimikkoui.launcher3.views.DrawerLayout, android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.coh.akj()) {
            return false;
        }
        ayn aki = this.coh.aki();
        if (aki != null && aki.z(motionEvent)) {
            return false;
        }
        if (ako()) {
            this.coj.e(motionEvent);
            return true;
        }
        try {
            return super.onInterceptTouchEvent(motionEvent);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override // com.mimikko.mimikkoui.launcher3.views.DrawerLayout, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (ako()) {
            ayn aki = this.coh.aki();
            if (!aki.akq()) {
                this.coj.d(motionEvent);
            }
            aki.akp().dispatchTouchEvent(motionEvent);
            return true;
        }
        try {
            return super.onTouchEvent(motionEvent);
        } catch (Exception e) {
            bjm.d("GestureDrawerLayout", "onTouchEvent e=" + e.getMessage());
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void akm() {
        if (this.coh.akh()) {
            ayn aki = this.coh.aki();
            if (aki.akk().contains(3)) {
                this.coh.r(this.coh.lr(3).akp(), 3);
                return;
            } else {
                if (aki.akk().contains(2)) {
                    this.coh.r(this.coh.lr(2).akp(), 2);
                    return;
                }
                return;
            }
        }
        if (this.coh.lr(2) != null) {
            this.coh.q(this.coh.lr(2).akp(), 2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void akn() {
        if (this.coh.akh()) {
            ayn aki = this.coh.aki();
            if (aki.akk().contains(2)) {
                this.coh.r(this.coh.lr(2).akp(), 2);
                return;
            } else {
                if (aki.akk().contains(3)) {
                    this.coh.r(this.coh.lr(3).akp(), 3);
                    return;
                }
                return;
            }
        }
        if (this.coh.lr(3) != null) {
            this.coh.q(this.coh.lr(3).akp(), 3);
        }
    }

    private boolean ako() {
        ayn aki = this.coh.aki();
        if (aki == null) {
            return false;
        }
        return aki.akk().contains(2) || aki.akk().contains(3);
    }
}
