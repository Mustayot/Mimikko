package com.android.launcher3;

import android.annotation.TargetApi;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.text.TextUtils;
import com.android.launcher3.al;

/* compiled from: ShortcutInfo.java */
/* loaded from: classes.dex */
public class bb extends ab {
    public static final int Cg = 8;
    public static final int DEFAULT = 0;
    public static final int IB = 16;
    public static final int IC = 32;
    public static final int Iq = 1;
    public static final int Ir = 2;
    public static final int Is = 4;
    public static final int It = 16;

    @Deprecated
    public static final int Iu = 240;
    public static final int Iw = 1;
    public static final int Ix = 2;
    public static final int Iy = 4;
    public static final int Iz = 8;
    CharSequence IE;
    private int IG;
    public Intent.ShortcutIconResource Iv;
    public Intent intent;
    public int pt;
    public int status;

    public bb() {
        this.pt = 0;
        this.ze = 1;
    }

    public bb(bb bbVar) {
        super(bbVar);
        this.pt = 0;
        this.title = bbVar.title;
        this.intent = new Intent(bbVar.intent);
        this.Iv = bbVar.Iv;
        this.status = bbVar.status;
        this.IG = bbVar.IG;
        this.pt = bbVar.pt;
    }

    public bb(e eVar) {
        super(eVar);
        this.pt = 0;
        this.title = bf.b(eVar.title);
        this.intent = new Intent(eVar.intent);
        this.pt = eVar.pt;
    }

    @TargetApi(24)
    public bb(com.android.launcher3.shortcuts.e eVar, Context context) {
        this.pt = 0;
        this.yl = eVar.getUserHandle();
        this.ze = 6;
        b(eVar, context);
    }

    @Override // com.android.launcher3.aa
    public void a(com.android.launcher3.util.d dVar) {
        super.a(dVar);
        dVar.b("title", this.title).a(al.b.INTENT, getIntent()).a(al.d.RESTORED, Integer.valueOf(this.status));
        if (!this.zj) {
            dVar.b(this.zi, this.yl);
        }
        if (this.Iv != null) {
            dVar.y(al.b.ICON_PACKAGE, this.Iv.packageName).y(al.b.ICON_RESOURCE, this.Iv.resourceName);
        }
    }

    @Override // com.android.launcher3.aa
    public Intent getIntent() {
        return this.intent;
    }

    public boolean av(int i) {
        return (i & this.status) != 0;
    }

    public final boolean mr() {
        return av(3);
    }

    public boolean ms() {
        return mr() && !av(16);
    }

    public int mt() {
        return this.IG;
    }

    public void aw(int i) {
        this.IG = i;
        this.status |= 4;
    }

    public void b(com.android.launcher3.shortcuts.e eVar, Context context) {
        this.intent = eVar.sq();
        this.title = bf.a(context, eVar.getShortLabel().toString(), this.intent);
        CharSequence longLabel = eVar.getLongLabel();
        if (TextUtils.isEmpty(longLabel)) {
            longLabel = eVar.getShortLabel();
        }
        this.xC = com.android.launcher3.compat.s.ap(context).a(longLabel, this.yl);
        if (eVar.isEnabled()) {
            this.pt &= -17;
        } else {
            this.pt |= 16;
        }
        this.IE = eVar.getDisabledMessage();
    }

    public String mu() {
        if (this.ze == 6) {
            return getIntent().getStringExtra(com.android.launcher3.shortcuts.e.ajo);
        }
        return null;
    }

    @Override // com.android.launcher3.aa
    public boolean gK() {
        return this.pt != 0;
    }

    @Override // com.android.launcher3.aa
    public ComponentName iQ() {
        ComponentName iQ = super.iQ();
        if (iQ != null || (this.ze != 1 && !av(16))) {
            return iQ;
        }
        String str = this.intent.getPackage();
        if (str == null) {
            return null;
        }
        return new ComponentName(str, ".");
    }

    public void h(Bitmap bitmap) {
        this.zi = bitmap;
    }
}
