package com.mimikko.mimikkoui.launcher3.customization.model;

import android.content.Intent;
import android.database.Cursor;
import com.android.launcher3.ab;
import com.android.launcher3.ad;
import com.android.launcher3.al;
import com.android.launcher3.bb;
import com.android.launcher3.model.g;

/* compiled from: MimikkoLoaderCursor.java */
/* loaded from: classes2.dex */
public class e extends g {
    private final int cqV;

    public e(Cursor cursor, ad adVar) {
        super(cursor, adVar);
        this.cqV = getColumnIndexOrThrow(al.d.EM);
    }

    @Override // com.android.launcher3.model.g
    public bb rq() {
        Intent rp;
        bb bbVar = new bb();
        bbVar.yl = this.yl;
        bbVar.ze = this.ze;
        bbVar.title = getTitle();
        bbVar.zi = j(bbVar);
        if (getInt(this.cqV) > 0 && (rp = rp()) != null && rp.getComponent() != null) {
            bbVar.intent = rp;
            this.pk.a((ab) bbVar, false);
        }
        if (bbVar.zi == null) {
            bbVar.zi = this.pk.b(bbVar.yl);
        }
        return bbVar;
    }
}
