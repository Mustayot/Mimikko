package com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import def.atf;
import def.ayj;
import def.ayk;
import def.ayo;
import def.bgl;

/* compiled from: ShortcutMenuManager.java */
/* loaded from: classes2.dex */
public class d extends ayk implements ayo {
    private static final String TAG = "ShortcutMenuManager";
    private boolean coV;
    private boolean cox;
    private ShortcutMenuContainer cqs;

    @Override // def.ayn
    public void agG() {
    }

    @Override // def.ayo
    public int akE() {
        return 1;
    }

    @Override // def.ayn
    public void onHidden() {
    }

    @Override // def.ayn
    public boolean z(MotionEvent motionEvent) {
        return false;
    }

    private d(boolean z) {
        this.cox = z;
    }

    public static d alk() {
        return dR(false);
    }

    public static d dR(boolean z) {
        return new d(z);
    }

    @Override // def.ayn
    public View i(ViewGroup viewGroup) {
        if (viewGroup == null) {
            return null;
        }
        if (this.cqs != null) {
            viewGroup.removeView(this.cqs);
        }
        this.cqs = new ShortcutMenuContainer(viewGroup.getContext());
        this.cqs.setShortcutMenuManager(this);
        this.cqs.setEnabled(!this.cox);
        this.cqs.setIsPreview(this.cox);
        all();
        return this.cqs;
    }

    private void all() {
        boolean ez = e.alm().ez(this.cqs.getContext());
        if (this.cqs.afS() != ez) {
            this.cqs.setIsShowAppLabel(ez);
        }
    }

    @Override // def.ayn
    public boolean isShowing() {
        return this.cqs != null && this.cqs.getVisibility() == 0;
    }

    @Override // def.ayn
    public View akp() {
        return this.cqs;
    }

    @Override // def.ayk, def.ayn
    public void onResume() {
        super.onResume();
        all();
    }

    @Override // def.ayk, def.ayn
    public void aZ(float f) {
        super.aZ(f);
    }

    @Override // def.ayk, def.ayn
    public void show(int i) {
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIp, (Object) true);
        super.show(i);
        if (this.cqs.lC(ayj.lt(i))) {
            this.coV = true;
        }
    }

    @Override // def.ayn
    public void ly(int i) {
        if (this.coV && !kR()) {
            if (this.cqs.lD(ayj.lt(i) == 0 ? 1 : 0)) {
                com.mimikko.common.utils.eventbus.a.XT().h(atf.bIo, (Object) true);
                this.coV = false;
            }
        }
    }

    @Override // def.ayn
    public void n(int i, boolean z) {
        if (!z) {
            bgl.d(TAG, "hidden not alreadyOnHome");
        } else {
            ly(i);
        }
    }

    @Override // def.ayn
    public boolean akq() {
        return !this.cqs.akM();
    }

    @Override // def.ayk, def.ayn
    public boolean kR() {
        if (this.cqs != null) {
            return this.cqs.onBackPressed();
        }
        return super.kR();
    }
}
