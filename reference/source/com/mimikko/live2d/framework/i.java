package com.mimikko.live2d.framework;

import def.bus;
import java.util.ArrayList;
import jp.live2d.ALive2DModel;

/* compiled from: L2DPose.java */
/* loaded from: classes.dex */
class i {
    int bNr = -1;
    int bNs = -1;
    ArrayList<i> bNt = null;
    String id;

    public i(String str) {
        this.id = str;
    }

    public void c(ALive2DModel aLive2DModel) {
        this.bNr = aLive2DModel.mH("VISIBLE:" + this.id);
        this.bNs = aLive2DModel.a(bus.mP(this.id));
        aLive2DModel.o(this.bNr, 1.0f);
    }
}
