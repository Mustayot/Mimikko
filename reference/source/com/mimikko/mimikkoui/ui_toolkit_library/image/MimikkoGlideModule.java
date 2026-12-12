package com.mimikko.mimikkoui.ui_toolkit_library.image;

import android.content.Context;
import android.os.Environment;
import com.bumptech.glide.e;
import def.ati;
import def.atp;
import def.mr;
import def.na;
import def.nd;
import def.nf;
import def.ni;
import def.px;

/* loaded from: classes2.dex */
public class MimikkoGlideModule extends px {
    @Override // def.px
    public boolean zZ() {
        return false;
    }

    @Override // def.px, def.py
    public void c(Context context, e eVar) {
        ni yx = new ni.a(context).yx();
        int yv = yx.yv();
        int yu = yx.yu();
        if (yv > 15728640) {
            eVar.a(new mr(a.cWy));
        }
        if (yu > 15728640) {
            eVar.a(new nf(a.cWy));
        }
        eVar.a(new nd(context, ati.bJD, 104857600L));
        if ("mounted".equals(Environment.getExternalStorageState())) {
            eVar.a(new na(Environment.getExternalStorageDirectory().getAbsolutePath() + atp.bKk + ati.bJD, 104857600L));
            return;
        }
        eVar.a(new nd(context, ati.bJD, 104857600L));
    }
}
