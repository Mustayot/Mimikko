package com.mimikko.mimikkoui.feature_checkin.function.resign;

import android.text.TextUtils;
import com.google.gson.e;
import com.mimikko.common.bean.d;
import com.mimikko.common.bean.f;
import com.mimikko.mimikkoui.feature_checkin.beans.ReSignTimes;
import com.mimikko.mimikkoui.feature_checkin.beans.RelenishDataBean;
import com.mimikko.mimikkoui.feature_checkin.beans.WeekSignStatus;
import com.mimikko.mimikkoui.feature_checkin.function.resign.b;
import def.auu;
import def.awc;
import def.bgs;
import def.big;
import io.reactivex.Observable;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import okhttp3.ac;
import okhttp3.x;

/* compiled from: ReplenishSignPresenter.java */
/* loaded from: classes.dex */
public class c extends big<b.InterfaceC0042b> implements b.a {
    private static final int bWE = 7;
    public static final String bWG = "M月d日";
    private int bWF = 0;
    private com.mimikko.common.network.c<ReSignTimes> bWH;
    private com.mimikko.common.network.c<f<WeekSignStatus>> bWI;
    private awc bWh;

    @Override // com.mimikko.mimikkoui.feature_checkin.function.resign.b.a
    public void init() {
        acl();
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.resign.b.a
    public void f(List<RelenishDataBean> list, int i) {
        RelenishDataBean relenishDataBean = list.get(i);
        if (relenishDataBean == null || relenishDataBean.isSign()) {
            return;
        }
        if (this.bWF == 0 || !relenishDataBean.isReplenishDate()) {
            ((b.InterfaceC0042b) this.cWJ).fB(((b.InterfaceC0042b) this.cWJ).getContext().getString(auu.m.msg_not_resign_card));
            return;
        }
        final ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        arrayList.add(relenishDataBean.getSignDate());
        arrayList2.add(bgs.a(bgs.ie(relenishDataBean.getSignDate()), bWG));
        ((b.InterfaceC0042b) this.cWJ).a(TextUtils.join(" ", arrayList2), new Runnable() { // from class: com.mimikko.mimikkoui.feature_checkin.function.resign.-$$Lambda$c$h6j6904nqd5n_b7BDcuZse4mcs4
            @Override // java.lang.Runnable
            public final void run() {
                c.this.aj(arrayList);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aj(List list) {
        ((b.InterfaceC0042b) this.cWJ).ach();
        ac create = ac.create(x.oN("application/json; charset=utf-8"), new e().W(list));
        this.bWF -= list.size();
        e(this.bWh.a(create, com.mimikko.mimikkoui.servant_library.utils.b.fy(((b.InterfaceC0042b) this.cWJ).getContext())));
    }

    private void acl() {
        this.bWh = (awc) com.mimikko.common.network.a.cl(((b.InterfaceC0042b) this.cWJ).getContext()).create(awc.class);
        acn();
        acm();
        d(this.bWh.acT());
    }

    private void d(Observable<d<ReSignTimes>> observable) {
        com.mimikko.common.network.a.a(observable, this.bWH, ((b.InterfaceC0042b) this.cWJ).agL());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e(Observable<d<f<WeekSignStatus>>> observable) {
        com.mimikko.common.network.a.a(observable, this.bWI, ((b.InterfaceC0042b) this.cWJ).agL());
    }

    private void acm() {
        this.bWH = new com.mimikko.common.network.c<ReSignTimes>(((b.InterfaceC0042b) this.cWJ).getContext()) { // from class: com.mimikko.mimikkoui.feature_checkin.function.resign.c.1
            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
            }

            @Override // com.mimikko.common.network.c
            public void onStart() {
                c.this.cWK.add(XI());
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(ReSignTimes reSignTimes) {
                if (reSignTimes != null) {
                    c.this.bWF = reSignTimes.getValue();
                    c.this.e(c.this.bWh.acU());
                }
            }
        };
    }

    private void acn() {
        this.bWI = new com.mimikko.common.network.c<f<WeekSignStatus>>(((b.InterfaceC0042b) this.cWJ).getContext()) { // from class: com.mimikko.mimikkoui.feature_checkin.function.resign.c.2
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(f<WeekSignStatus> fVar) {
                if (fVar == null || fVar.getRows() == null || fVar.getRows().size() <= 0) {
                    return;
                }
                List<WeekSignStatus> rows = fVar.getRows();
                List<RelenishDataBean> ai = c.this.ai(rows);
                String a = c.this.a(rows.get(7));
                ((b.InterfaceC0042b) c.this.cWJ).setReplenishCardCount(c.this.bWF);
                ((b.InterfaceC0042b) c.this.cWJ).fr(a);
                ((b.InterfaceC0042b) c.this.cWJ).ah(ai);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (c.this.cWJ != null) {
                    ((b.InterfaceC0042b) c.this.cWJ).aci();
                }
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String a(WeekSignStatus weekSignStatus) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(bgs.ie(weekSignStatus.getSignDate()));
        return calendar.get(1) + "年" + (calendar.get(2) + 1) + "月";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<RelenishDataBean> ai(List<WeekSignStatus> list) {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 7; i++) {
            RelenishDataBean relenishDataBean = new RelenishDataBean();
            WeekSignStatus weekSignStatus = list.get(i);
            Date ie = bgs.ie(weekSignStatus.getSignDate());
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(ie);
            if (list.get(i).getReward() != 0) {
                relenishDataBean.setSign(true);
            }
            relenishDataBean.setSignDate(weekSignStatus.getSignDate());
            relenishDataBean.setSignWeek(c(calendar));
            relenishDataBean.setSignDay(calendar.get(5) + "");
            arrayList.add(relenishDataBean);
        }
        return g(arrayList, this.bWF);
    }

    private List<RelenishDataBean> g(List<RelenishDataBean> list, int i) {
        if (list.size() != 0 && i != 0) {
            for (int i2 = 6; i2 >= 0 && i > 0; i2--) {
                RelenishDataBean relenishDataBean = list.get(i2);
                if (!relenishDataBean.isSign()) {
                    relenishDataBean.setReplenishDate(true);
                    i--;
                }
            }
        }
        return list;
    }

    private String c(Calendar calendar) {
        switch (calendar.get(7)) {
            case 1:
                return "日";
            case 2:
                return "一";
            case 3:
                return "二";
            case 4:
                return "三";
            case 5:
                return "四";
            case 6:
                return "五";
            case 7:
                return "六";
            default:
                return "";
        }
    }
}
