package com.mimikko.live2d.framework;

import def.bvh;
import def.bvj;
import def.bvl;
import java.io.InputStream;
import java.util.ArrayList;
import jp.live2d.ALive2DModel;

/* compiled from: L2DPose.java */
/* loaded from: classes.dex */
public class k {
    private long lastTime = 0;
    private ALive2DModel bNw = null;
    private ArrayList<i[]> bNv = new ArrayList<>();

    public void a(ALive2DModel aLive2DModel) {
        if (aLive2DModel == null) {
            return;
        }
        if (!aLive2DModel.equals(this.bNw)) {
            d(aLive2DModel);
        }
        this.bNw = aLive2DModel;
        long aMs = bvl.aMs();
        float f = this.lastTime == 0 ? 0.0f : (aMs - this.lastTime) / 1000.0f;
        this.lastTime = aMs;
        if (f < 0.0f) {
            f = 0.0f;
        }
        for (int i = 0; i < this.bNv.size(); i++) {
            a(aLive2DModel, this.bNv.get(i), f);
            a(aLive2DModel, this.bNv.get(i));
        }
    }

    public void d(ALive2DModel aLive2DModel) {
        if (aLive2DModel == null) {
            return;
        }
        for (int i = 0; i < this.bNv.size(); i++) {
            i[] iVarArr = this.bNv.get(i);
            for (int i2 = 0; i2 < iVarArr.length; i2++) {
                iVarArr[i2].c(aLive2DModel);
                int i3 = iVarArr[i2].bNs;
                int i4 = iVarArr[i2].bNr;
                if (i3 >= 0) {
                    boolean z = aLive2DModel.qQ(i4) != 0.0f;
                    aLive2DModel.r(i3, z ? 1.0f : 0.0f);
                    aLive2DModel.o(i4, z ? 1.0f : 0.0f);
                    if (iVarArr[i2].bNt != null) {
                        for (int i5 = 0; i5 < iVarArr[i2].bNt.size(); i5++) {
                            iVarArr[i2].bNt.get(i5).c(aLive2DModel);
                        }
                    }
                }
            }
        }
    }

    public void a(ALive2DModel aLive2DModel, i[] iVarArr, float f) {
        int i = -1;
        float f2 = 1.0f;
        for (int i2 = 0; i2 < iVarArr.length; i2++) {
            int i3 = iVarArr[i2].bNs;
            int i4 = iVarArr[i2].bNr;
            if (i3 >= 0 && aLive2DModel.qQ(i4) != 0.0f) {
                if (i >= 0) {
                    break;
                }
                float qR = aLive2DModel.qR(i3) + (f / 0.5f);
                if (qR > 1.0f) {
                    i = i2;
                    f2 = 1.0f;
                } else {
                    f2 = qR;
                    i = i2;
                }
            }
        }
        if (i < 0) {
            i = 0;
            f2 = 1.0f;
        }
        for (int i5 = 0; i5 < iVarArr.length; i5++) {
            int i6 = iVarArr[i5].bNs;
            if (i6 >= 0) {
                if (i == i5) {
                    aLive2DModel.r(i6, f2);
                } else {
                    float qR2 = aLive2DModel.qR(i6);
                    float f3 = f2 < 0.5f ? (((-0.5f) * f2) / 0.5f) + 1.0f : ((1.0f - f2) * 0.5f) / 0.5f;
                    float f4 = 1.0f - f2;
                    if ((1.0f - f3) * f4 > 0.15f) {
                        f3 = 1.0f - (0.15f / f4);
                    }
                    if (qR2 > f3) {
                        qR2 = f3;
                    }
                    aLive2DModel.r(i6, qR2);
                }
            }
        }
    }

    public void a(ALive2DModel aLive2DModel, i[] iVarArr) {
        for (i iVar : iVarArr) {
            if (iVar.bNt != null && iVar.bNs >= 0) {
                float qR = aLive2DModel.qR(iVar.bNs);
                for (int i = 0; i < iVar.bNt.size(); i++) {
                    i iVar2 = iVar.bNt.get(i);
                    if (iVar2.bNs >= 0) {
                        aLive2DModel.r(iVar2.bNs, qR);
                    }
                }
            }
        }
    }

    public static k C(InputStream inputStream) throws Exception {
        return aa(bvj.I(inputStream));
    }

    public static k aa(byte[] bArr) throws Exception {
        k kVar = new k();
        bvh.a mT = bvh.aj(bArr).mT("parts_visible");
        int size = mT.H(null).size();
        for (int i = 0; i < size; i++) {
            bvh.a mT2 = mT.rl(i).mT("group");
            int size2 = mT2.H(null).size();
            i[] iVarArr = new i[size2];
            for (int i2 = 0; i2 < size2; i2++) {
                bvh.a rl = mT2.rl(i2);
                i iVar = new i(rl.mT("id").toString());
                iVarArr[i2] = iVar;
                if (rl.mT("link") != null) {
                    bvh.a mT3 = rl.mT("link");
                    int size3 = mT3.H(null).size();
                    iVar.bNt = new ArrayList<>();
                    for (int i3 = 0; i3 < size3; i3++) {
                        iVar.bNt.add(new i(mT3.rl(i3).toString()));
                    }
                }
            }
            kVar.bNv.add(iVarArr);
        }
        return kVar;
    }
}
