package com.mimikko.mimikko.skin;

import android.util.SparseIntArray;
import def.beg;

/* loaded from: classes.dex */
public class SkinResTableImpl implements beg {
    private SparseIntArray bQR;
    private SparseIntArray bQS;

    private void Zx() {
        if (this.bQR != null) {
            return;
        }
        this.bQR = new SparseIntArray();
        this.bQR.put(2131100118, 2131100119);
        this.bQR.put(2131099727, 2131099728);
        this.bQR.put(2131100097, 2131100098);
        this.bQR.put(2131100052, 2131100053);
        this.bQR.put(2131100059, 2131100060);
        this.bQR.put(2131100072, 2131100077);
        this.bQR.put(2131100079, 2131100080);
        this.bQR.put(2131099912, 2131099913);
        this.bQR.put(2131099894, 2131099895);
        this.bQR.put(2131100091, 2131100092);
        this.bQR.put(2131100050, 2131100051);
        this.bQR.put(2131100122, 2131100123);
        this.bQR.put(2131100104, 2131100105);
        this.bQR.put(2131099729, 2131099730);
        this.bQR.put(2131100114, 2131100115);
        this.bQR.put(2131100120, 2131100121);
        this.bQR.put(2131100074, 2131100075);
        this.bQR.put(2131100048, 2131100049);
        this.bQR.put(2131100070, 2131100071);
        this.bQR.put(2131099716, 2131099717);
        this.bQR.put(2131099782, 2131099783);
        this.bQR.put(2131100108, 2131100109);
        this.bQR.put(2131100062, 2131100063);
        this.bQR.put(2131099785, 2131099786);
        this.bQR.put(2131099892, 2131099893);
        this.bQR.put(2131100037, 2131100038);
        this.bQR.put(2131100045, 2131100046);
        this.bQR.put(2131099750, 2131099751);
        this.bQR.put(2131100083, 2131100084);
        this.bQR.put(2131100054, 2131100055);
        this.bQR.put(2131100134, 2131100135);
        this.bQR.put(2131099873, 2131099874);
        this.bQR.put(2131100110, 2131100111);
        this.bQR.put(2131100087, 2131100088);
        this.bQR.put(2131100056, 2131100057);
        this.bQR.put(2131099959, 2131099960);
        this.bQR.put(2131100044, 2131100047);
        this.bQR.put(2131099771, 2131099772);
        this.bQR.put(2131099797, 2131099798);
        this.bQR.put(2131099749, 2131099752);
        this.bQR.put(2131100081, 2131100082);
        this.bQR.put(2131099710, 2131099711);
        this.bQR.put(2131099831, 2131099833);
        this.bQR.put(2131099896, 2131099897);
        this.bQR.put(2131099876, 2131099877);
        this.bQR.put(2131099910, 2131099911);
        this.bQR.put(2131099883, 2131099884);
        this.bQR.put(2131099836, 2131099837);
        this.bQR.put(2131099713, 2131099714);
        this.bQR.put(2131099691, 2131099692);
        this.bQR.put(2131100116, 2131100117);
        this.bQR.put(2131099757, 2131099758);
        this.bQR.put(2131099957, 2131099958);
        this.bQR.put(2131099744, 2131099745);
        this.bQR.put(2131100073, 2131100076);
    }

    private void Zy() {
        if (this.bQS != null) {
            return;
        }
        this.bQS = new SparseIntArray();
        this.bQS.put(2131231463, 2131231464);
        this.bQS.put(2131231858, 2131231859);
        this.bQS.put(2131231870, 2131231871);
        this.bQS.put(2131231809, 2131231810);
        this.bQS.put(2131230884, 2131230885);
        this.bQS.put(2131230882, 2131230883);
        this.bQS.put(2131231861, 2131231862);
        this.bQS.put(2131231006, 2131231007);
        this.bQS.put(2131230896, 2131230897);
        this.bQS.put(2131230855, 2131230856);
        this.bQS.put(2131231872, 2131231873);
        this.bQS.put(2131230853, 2131230854);
        this.bQS.put(2131230857, 2131230858);
        this.bQS.put(2131231459, 2131231460);
        this.bQS.put(2131230872, 2131230873);
        this.bQS.put(2131231461, 2131231462);
        this.bQS.put(2131231786, 2131231787);
        this.bQS.put(2131231818, 2131231819);
        this.bQS.put(2131231210, 2131231211);
        this.bQS.put(2131231806, 2131231808);
        this.bQS.put(2131230911, 2131230912);
        this.bQS.put(2131230851, 2131230852);
        this.bQS.put(2131231004, 2131231005);
        this.bQS.put(2131231857, 2131231860);
    }

    @Override // def.beg
    public int jJ(int i) {
        Zx();
        return this.bQR.get(i);
    }

    @Override // def.beg
    public int jK(int i) {
        Zy();
        return this.bQS.get(i);
    }
}
