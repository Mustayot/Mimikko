package com.mimikko.mimikkoui.launcher3.customization.allapps;

import android.content.Context;
import com.mimikko.common.App;
import com.mimikko.common.utils.h;
import def.ayd;
import def.bhp;

/* compiled from: MimikkoAppListCustomizeManager.java */
/* loaded from: classes2.dex */
public class e {
    private static final int DEFAULT_BACKGROUND_COLOR = 0;
    private static final int cme = -1;
    private static final int cmf = 4;
    public static final int cmg = -2018;
    private static final int cmh = 10;
    private static final int cmi = -1;
    private static final float cmj = 13.0f;
    private static volatile e cmk;
    private ayd cml;
    private int cmm = -1;
    private int cmn = -1;
    private int cmo = -1;
    private int cmp = -1;
    private int cmq = -1;
    private int cmr = -1;
    private Context mContext = App.WY();

    public void setRowsPerPage(int i) {
    }

    private e() {
    }

    public static e ajr() {
        if (cmk == null) {
            synchronized (e.class) {
                if (cmk == null) {
                    cmk = new e();
                }
            }
        }
        return cmk;
    }

    public void a(ayd aydVar) {
        this.cml = aydVar;
    }

    public void ajs() {
        this.cml = null;
    }

    public void setAppIconsPerRow(final int i) {
        if (this.cml == null || this.cmm == i) {
            return;
        }
        this.cmm = i;
        h.e(this.mContext, com.mimikko.common.settings.b.bKG, i);
        bhp.F(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.-$$Lambda$e$ISLW6sBR4S6BwIAlBjXwYOIYQPw
            @Override // java.lang.Runnable
            public final void run() {
                e.this.lm(i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lm(int i) {
        this.cml.setColumnsPerRow(i);
    }

    public int ajt() {
        if (this.cmm == -1) {
            this.cmm = h.d(this.mContext, com.mimikko.common.settings.b.bKG, 4);
        }
        return this.cmm;
    }

    public void setAppIconsPerPage(final int i, final int i2) {
        if (this.cml == null) {
            return;
        }
        if (i == this.cmm && i2 == this.cmn) {
            return;
        }
        if (this.cmm != i) {
            this.cmm = i;
            h.e(this.mContext, com.mimikko.common.settings.b.bKG, i);
        }
        if (this.cmn != i2) {
            this.cmn = i2;
            h.e(this.mContext, com.mimikko.common.settings.b.bKH, this.cmn);
        }
        bhp.F(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.-$$Lambda$e$yzRTFTJpg_6CJDY_P1SGU6GuX4I
            @Override // java.lang.Runnable
            public final void run() {
                e.this.bq(i, i2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bq(int i, int i2) {
        this.cml.setIconsCountPerPage(i, i2);
    }

    public void setAppListBackgroundColor(final int i) {
        if (this.cml == null || this.cmo == i) {
            return;
        }
        this.cmo = i;
        h.e(this.mContext, com.mimikko.common.settings.b.bKI, this.cmo);
        bhp.F(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.-$$Lambda$e$LfmjSqsnM7n6UF26zAsQMiuMQO4
            @Override // java.lang.Runnable
            public final void run() {
                e.this.ll(i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ll(int i) {
        this.cml.setAppListBackgroundColor(i);
    }

    public int getAppListBackgroundColor() {
        if (this.cmo == -1) {
            this.cmo = h.d(this.mContext, com.mimikko.common.settings.b.bKI, 0);
        }
        return this.cmo;
    }

    public void setAppListBlurRadius(int i) {
        if (this.cml == null || this.cmp == i) {
            return;
        }
        this.cmp = i;
        h.e(this.mContext, com.mimikko.common.settings.b.bKL, this.cmp);
        bhp.F(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.-$$Lambda$e$6Xmi_RghJ9HbvSi3YAPPGYoKkB8
            @Override // java.lang.Runnable
            public final void run() {
                e.this.ajv();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ajv() {
        this.cml.setAppListBlurRadius(this.cmp);
    }

    public int aju() {
        if (this.cmp == -1) {
            this.cmp = h.d(this.mContext, com.mimikko.common.settings.b.bKL, 10);
        }
        return this.cmp;
    }

    public void setAppListIconTextColor(final int i) {
        if (this.cml == null || this.cmq == i) {
            return;
        }
        this.cmq = i;
        h.e(this.mContext, com.mimikko.common.settings.b.bKJ, this.cmq);
        bhp.F(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.-$$Lambda$e$ZfUO7KQ_7IR1mWUaYsfedPbTom8
            @Override // java.lang.Runnable
            public final void run() {
                e.this.lk(i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lk(int i) {
        this.cml.setAppListIconTextColor(i);
    }

    public int getAppListIconTextColor() {
        if (this.cmq == -1) {
            this.cmq = h.d(this.mContext, com.mimikko.common.settings.b.bKJ, -1);
        }
        return this.cmq;
    }

    public void setTextSize(final int i) {
        if (this.cml == null || this.cmr == i) {
            return;
        }
        this.cmr = i;
        h.e(this.mContext, com.mimikko.common.settings.b.bKK, this.cmr);
        bhp.F(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.-$$Lambda$e$PrNpQ9egzh6Qvsmr0vmmsq_EfBo
            @Override // java.lang.Runnable
            public final void run() {
                e.this.lj(i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lj(int i) {
        this.cml.setAppListTextSize(i);
    }
}
