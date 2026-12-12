package com.mimikko.mimikkoui.feature_launcher_settings.utils;

import android.content.Context;
import android.text.TextUtils;
import def.atg;
import def.ath;
import def.bjo;
import def.yt;
import def.yw;

/* compiled from: DevelopSettingMaster.java */
/* loaded from: classes.dex */
public class a {
    private static volatile a cdX;
    private yw cdY;
    private yt<Boolean> cdZ;
    private yt<Boolean> cea;
    private yt<Boolean> ceb;
    private yt<String> cec;
    private yt<String> ced;
    private yt<String> cee;
    private yt<String> cef;
    private yt<String> ceg;
    private yt<Integer> ceh;
    private yt<Integer> cei;

    private a() {
    }

    public static a afU() {
        if (cdX == null) {
            synchronized (a.class) {
                if (cdX == null) {
                    cdX = new a();
                }
            }
        }
        return cdX;
    }

    public void init(Context context) {
        this.cdY = bjo.gL(context);
        this.cdZ = this.cdY.a(com.mimikko.common.settings.b.bLk, Boolean.valueOf(ath.bIT));
        this.cec = this.cdY.B(com.mimikko.common.settings.b.bLq, null);
        this.ced = this.cdY.B(com.mimikko.common.settings.b.bLr, ath.bJs);
        this.cee = this.cdY.B(com.mimikko.common.settings.b.bLs, ath.bJr);
        this.cef = this.cdY.B(com.mimikko.common.settings.b.bLt, ath.bJq);
        this.ceg = this.cdY.B(com.mimikko.common.settings.b.bLp, ath.bJt);
        this.ceb = this.cdY.a(com.mimikko.common.settings.b.bLy, Boolean.valueOf(ath.bJw));
        this.ceh = this.cdY.b(com.mimikko.common.settings.b.bLz, Integer.valueOf(atg.bIK));
        this.cei = this.cdY.b(com.mimikko.common.settings.b.bLA, Integer.valueOf(atg.bIL));
    }

    public boolean afV() {
        return this.cdZ.get().booleanValue();
    }

    public void dj(boolean z) {
        if (this.cdZ == null) {
            this.cdZ = this.cdY.a(com.mimikko.common.settings.b.bLk, Boolean.valueOf(ath.bIT));
        }
        if (this.cdZ == null || this.cdZ.get().booleanValue() == z) {
            return;
        }
        this.cdZ.set(Boolean.valueOf(z));
    }

    public boolean afW() {
        return this.cea.get().booleanValue();
    }

    public void dk(boolean z) {
        if (this.cea.get().booleanValue() == z) {
            return;
        }
        this.cea.set(Boolean.valueOf(z));
    }

    public String afX() {
        return !TextUtils.isEmpty(this.cec.get()) ? this.cec.get() : ath.bIT ? ath.bJk : ath.bJj;
    }

    public void fJ(String str) {
        if (str.equals(this.cec.get())) {
            return;
        }
        this.cec.set(str);
    }

    public String afY() {
        return this.ced.get();
    }

    public void fK(String str) {
        if (str.equals(this.ced.get())) {
            return;
        }
        this.ced.set(str);
    }

    public String afZ() {
        return this.cee.get();
    }

    public void fL(String str) {
        if (str.equals(this.cee.get())) {
            return;
        }
        this.cee.set(str);
    }

    public String aga() {
        return this.cef.get();
    }

    public void fM(String str) {
        if (str.equals(this.cef.get())) {
            return;
        }
        this.cef.set(str);
    }

    public String agb() {
        return this.ceg.get();
    }

    public void fN(String str) {
        if (str.equals(this.ceg.get())) {
            return;
        }
        this.ceg.set(str);
    }

    public void dl(boolean z) {
        this.ceb.set(Boolean.valueOf(z));
    }

    public boolean agc() {
        return this.ceb.get().booleanValue();
    }

    public void kG(int i) {
        this.ceh.set(Integer.valueOf(i));
    }

    public int agd() {
        return this.ceh.get().intValue();
    }

    public void kH(int i) {
        this.cei.set(Integer.valueOf(i));
    }

    public int age() {
        return this.cei.get().intValue();
    }
}
