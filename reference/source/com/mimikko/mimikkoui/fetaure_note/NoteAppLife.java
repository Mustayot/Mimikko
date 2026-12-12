package com.mimikko.mimikkoui.fetaure_note;

import com.mimikko.mimikkoui.toolkit.applife.AppLife;
import def.ath;
import def.bas;
import def.bat;
import def.bgl;
import def.bgp;
import def.bhh;
import def.bjm;

/* loaded from: classes.dex */
public class NoteAppLife extends AppLife {
    private static final String TAG = "NoteAppLife";

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void onCreate() {
        super.onCreate();
        if (bhh.fv(this.aX)) {
            bgl.d(TAG, " NoteAppLife onCreate ");
            boolean z = false;
            bas.cyJ = false;
            bas.cyK = false;
            bas.cyi = bgp.cST || bjm.avn();
            if (bgp.cST && ath.bJw) {
                z = true;
            }
            bas.cyL = z;
            bas.cyj = true;
            bgl.d(TAG, " isTestNoteHtml = " + bas.cyL + " = " + ath.bJw);
            bat.aof().init(this.aX);
        }
    }
}
