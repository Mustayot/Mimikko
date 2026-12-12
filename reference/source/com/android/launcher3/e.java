package com.android.launcher3;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.os.UserHandle;
import android.text.TextUtils;
import def.azq;
import def.zb;

/* compiled from: AppInfo.java */
/* loaded from: classes.dex */
public class e extends ab implements com.mimikko.mimikkoui.launcher3.customization.apphider.b, azq {
    public static final int po = 0;
    public static final int pp = 1;
    public static final int pq = 2;
    public ComponentName componentName;
    public Intent intent;
    private boolean pr;
    private String ps;
    public int pt;
    public int pu;

    @Override // def.azq
    public void gN() {
    }

    public e() {
        this.pr = false;
        this.pt = 0;
        this.ze = 0;
    }

    @Override // com.android.launcher3.aa
    public Intent getIntent() {
        return this.intent;
    }

    public e(Context context, com.android.launcher3.compat.f fVar, UserHandle userHandle) {
        this(fVar, userHandle, com.android.launcher3.compat.s.ap(context).isQuietModeEnabled(userHandle));
    }

    public e(com.android.launcher3.compat.f fVar, UserHandle userHandle, boolean z) {
        this.pr = false;
        this.pt = 0;
        this.componentName = fVar.getComponentName();
        this.tH = -1L;
        this.yl = userHandle;
        if (com.android.launcher3.util.t.c(fVar.getApplicationInfo())) {
            this.pt |= 4;
        }
        if (z) {
            this.pt |= 8;
        }
        this.intent = a(fVar);
        this.pu = (fVar.getApplicationInfo().flags & 1) == 0 ? 2 : 1;
    }

    public e(e eVar) {
        super(eVar);
        this.pr = false;
        this.pt = 0;
        this.componentName = eVar.componentName;
        this.title = bf.b(eVar.title);
        this.intent = new Intent(eVar.intent);
        this.pt = eVar.pt;
        this.pu = eVar.pu;
    }

    @Override // com.android.launcher3.aa
    protected String gH() {
        return super.gH() + " componentName=" + this.componentName;
    }

    public bb gI() {
        return new bb(this);
    }

    public com.android.launcher3.util.b gJ() {
        return new com.android.launcher3.util.b(this.componentName, this.yl);
    }

    public static Intent a(com.android.launcher3.compat.f fVar) {
        return b(fVar.getComponentName());
    }

    public static Intent b(ComponentName componentName) {
        return new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER").setComponent(componentName).setFlags(270532608);
    }

    @Override // com.android.launcher3.aa
    public boolean gK() {
        return this.pt != 0;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.apphider.b
    public boolean gL() {
        return this.pr;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.apphider.b
    public void N(boolean z) {
        this.pr = z;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.apphider.b
    public String getTitle() {
        return this.title.toString();
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.apphider.b
    public Bitmap getIconBitmap() {
        return this.zi;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.apphider.b
    public long getId() {
        return this.id;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.apphider.b
    public ComponentName getComponentName() {
        return this.componentName;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.apphider.b
    public UserHandle getUser() {
        return this.yl;
    }

    @Override // def.azq
    public void gM() {
        if (ad.kv() == null) {
        }
    }

    public String gO() {
        return TextUtils.isEmpty(this.ps) ? "" : this.ps;
    }

    public void aw(String str) {
        String C = zb.C(str, "");
        this.ps = TextUtils.isEmpty(C) ? "" : C.toLowerCase();
    }
}
