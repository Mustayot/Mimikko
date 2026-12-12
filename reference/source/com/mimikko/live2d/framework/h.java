package com.mimikko.live2d.framework;

import jp.live2d.ALive2DModel;

/* compiled from: L2DMotionManager.java */
/* loaded from: classes.dex */
public class h extends jp.live2d.motion.d {
    private int bNp;
    private int bNq;

    public int Yg() {
        return this.bNp;
    }

    public int Yh() {
        return this.bNq;
    }

    public boolean jt(int i) {
        if (this.bNq >= i || this.bNp >= i) {
            return false;
        }
        this.bNq = i;
        return true;
    }

    public void ju(int i) {
        this.bNq = i;
    }

    @Override // jp.live2d.motion.d
    public boolean b(ALive2DModel aLive2DModel) {
        boolean b = super.b(aLive2DModel);
        if (isFinished()) {
            this.bNp = 0;
        }
        return b;
    }

    public int a(jp.live2d.motion.a aVar, int i) {
        if (i == this.bNq) {
            this.bNq = 0;
        }
        this.bNp = i;
        return super.a(aVar, false);
    }
}
