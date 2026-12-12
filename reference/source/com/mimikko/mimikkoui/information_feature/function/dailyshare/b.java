package com.mimikko.mimikkoui.information_feature.function.dailyshare;

import android.text.TextUtils;
import com.mimikko.mimikkoui.information_feature.c;
import def.atr;
import def.axy;
import def.bgl;
import java.util.Calendar;
import java.util.List;
import java.util.Random;
import java.util.TimeZone;

/* compiled from: DailySharePresenter.java */
/* loaded from: classes2.dex */
public class b {
    private static final String TAG = "DailySharePresenter";
    public static int[] cis = {c.h.img_share_castalia, c.h.img_share_claudia, c.h.img_share_lilith, c.h.img_share_liuli, c.h.img_share_miruku, c.h.img_share_momona, c.h.img_share_nemuri};
    private String cin;
    private DailyShareView cit;
    private axy ciu;
    private int cix;
    private TimeZone civ = TimeZone.getTimeZone("Asia/Shanghai");
    private Calendar ed = Calendar.getInstance(this.civ);
    private boolean ciw = false;
    private com.mimikko.common.network.c<List<a>> ceY = new com.mimikko.common.network.c<List<a>>() { // from class: com.mimikko.mimikkoui.information_feature.function.dailyshare.b.1
        private boolean ciy;

        @Override // com.mimikko.common.network.c
        /* renamed from: ap, reason: merged with bridge method [inline-methods] */
        public void onSuccess(List<a> list) {
            bgl.d(b.TAG, "reciver data: " + list);
            if (list == null || list.size() == 0) {
                this.ciy = true;
                return;
            }
            this.ciy = false;
            b.this.cit.setTitle(list.get(0).getTitle());
            b.this.cit.setBackImage(list.get(0).ahq());
            b.this.cin = list.get(0).getId();
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            if (this.ciy || !z) {
                b.this.cit.setTitle("");
                b.this.cit.setBackImage("");
                b.this.cin = null;
            }
            if (z) {
                b.this.cix = b.this.ahx();
            }
            b.this.ciw = false;
        }
    };

    void ahv() {
    }

    b(DailyShareView dailyShareView) {
        this.cit = dailyShareView;
        this.ciu = (axy) com.mimikko.common.network.a.cl(this.cit.getContext()).create(axy.class);
    }

    void ahs() {
        if (TextUtils.isEmpty(this.cin)) {
            bgl.d(TAG, "goDailyShare: dailyShareArticleId null, turn to updateDailyShare");
            aht();
        } else {
            atr.XL().eA("/information/dailyShare").bh(c.a.activity_open_enter, c.a.activity_open_exit).Q("dailyShareArticleId", this.cin).cn(this.cit.getContext());
        }
    }

    void aht() {
        if (this.ciw) {
            bgl.d(TAG, "updateDailyShare: is processing");
        } else {
            this.ciw = true;
            com.mimikko.common.network.a.a(this.ciu.ahO(), this.ceY);
        }
    }

    void refresh() {
        if (this.ciw || ahx() == this.cix || !this.cit.aip()) {
            return;
        }
        this.cit.ail();
        ahu();
    }

    private void ahu() {
        this.cit.setFrontImage(cis[new Random().nextInt(cis.length)]);
    }

    void ahw() {
        this.ceY.aG(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int ahx() {
        this.ed.setTimeInMillis(System.currentTimeMillis());
        return (this.ed.get(1) * 10000) + ((this.ed.get(2) + 1) * 100) + this.ed.get(5);
    }
}
