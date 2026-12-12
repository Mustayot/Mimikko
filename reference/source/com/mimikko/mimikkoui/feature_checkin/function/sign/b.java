package com.mimikko.mimikkoui.feature_checkin.function.sign;

import android.text.SpannableStringBuilder;
import android.text.style.ForegroundColorSpan;
import com.mimikko.common.bean.ShareInfo;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.c;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.feature_checkin.beans.GamesInformation;
import com.mimikko.mimikkoui.feature_checkin.beans.ServantSignStatus;
import com.mimikko.mimikkoui.feature_checkin.beans.SignInformation;
import com.mimikko.mimikkoui.feature_checkin.function.sign.a;
import com.mimikko.mimikkoui.feature_checkin.function.sign.b;
import def.atf;
import def.atp;
import def.atr;
import def.atx;
import def.auu;
import def.awc;
import def.bgl;
import def.bgs;
import def.bho;
import def.bht;
import def.big;
import def.bja;
import def.bjw;
import def.ib;
import def.ij;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/* compiled from: SignPresenter.java */
/* loaded from: classes.dex */
public class b extends big<a.b> implements a.InterfaceC0043a {
    private static final String TAG = "SignPresenter";
    private awc bWh;
    private ShareInfo bXN;
    private Date bXL = new Date();
    private int bXM = 0;
    private List<CharSequence> bXO = new ArrayList();
    private List<CharSequence> bXP = new ArrayList();

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Object a(atx atxVar, CharSequence charSequence) {
        return atxVar;
    }

    static /* synthetic */ int e(b bVar) {
        int i = bVar.bXM;
        bVar.bXM = i + 1;
        return i;
    }

    @Override // def.big, def.bih
    /* renamed from: a, reason: avoid collision after fix types in other method and merged with bridge method [inline-methods] */
    public void ar(a.b bVar) {
        super.ar((b) bVar);
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
        this.bWh = (awc) com.mimikko.common.network.a.cl(bVar.getContext()).create(awc.class);
    }

    @Override // def.big, def.bih
    public void onDestroy() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
        super.onDestroy();
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.InterfaceC0043a
    public void acE() {
        ((a.b) this.cWJ).fu(bgs.a(((a.b) this.cWJ).getContext(), this.bXL, auu.m.dateformat_date_with_year_zh));
        acF();
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.InterfaceC0043a
    public void acF() {
        if (!com.mimikko.common.b.Xq()) {
            cW(false);
        } else {
            acN();
        }
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.InterfaceC0043a
    public void acG() {
        if (com.mimikko.common.b.Xq()) {
            acM();
        } else {
            atr.XL().eA("/user/saveLoginInfo").cn(((a.b) this.cWJ).getContext());
        }
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.InterfaceC0043a
    public void acH() {
        if (this.bXN != null) {
            ((a.b) this.cWJ).a(this.bXN);
        } else {
            acP();
        }
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.InterfaceC0043a
    public void acI() {
        if (!this.bXP.isEmpty()) {
            ((a.b) this.cWJ).ak(this.bXP);
        } else {
            acQ();
        }
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.InterfaceC0043a
    public void acJ() {
        if (!this.bXO.isEmpty()) {
            ((a.b) this.cWJ).ak(this.bXO);
        } else {
            acR();
        }
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.InterfaceC0043a
    public void acK() {
        if (com.mimikko.common.b.Xq()) {
            acO();
        }
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.InterfaceC0043a
    public void acL() {
        if (com.mimikko.common.b.Xq()) {
            com.mimikko.common.network.a.a(this.bWh.fA(com.mimikko.mimikkoui.servant_library.utils.b.fy(((a.b) this.cWJ).getContext())), new c<com.mimikko.common.bean.c<Integer>>() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.b.1
                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(com.mimikko.common.bean.c<Integer> cVar) {
                    if (cVar == null || cVar.getValue() == null) {
                        return;
                    }
                    String string = ((a.b) b.this.cWJ).getContext().getString(auu.m.servant_share_success);
                    if (cVar.getValue().intValue() > 0) {
                        string = string + ((a.b) b.this.cWJ).getContext().getString(auu.m.servant_share_reward, cVar.getValue());
                    }
                    bht.ad(((a.b) b.this.cWJ).getContext(), string);
                }

                @Override // com.mimikko.common.network.c
                public void cE(boolean z) {
                    super.cE(z);
                    bgl.d(b.TAG, " onSharedSuccess onEnd " + z);
                }
            }, ((a.b) this.cWJ).agL());
        }
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIf, XW = EventThread.MAIN_THREAD)
    public void cU(boolean z) {
        acF();
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bHX, XW = EventThread.MAIN_THREAD)
    public void cV(boolean z) {
        acF();
    }

    private void acM() {
        com.mimikko.common.network.a.a(this.bWh.acS(), new c<SignInformation>() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.b.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                ((a.b) b.this.cWJ).cR(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(SignInformation signInformation) {
                bgl.d(b.TAG, " requestSign onSuccess:" + signInformation);
                b.e(b.this);
                b.this.cW(true);
                ((a.b) b.this.cWJ).a(signInformation, true);
                long signTime = signInformation.getSignTime();
                long currentTimeMillis = System.currentTimeMillis();
                bgl.d(b.TAG, " requestSign onSuccess: serverTime=" + signTime + ", localTime=" + currentTimeMillis);
                bjw.w(signTime, currentTimeMillis);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                bgl.d(b.TAG, " requestSign onEnd:" + z);
                if (!z) {
                    ((a.b) b.this.cWJ).cR(true);
                }
                ((a.b) b.this.cWJ).kb(b.this.bXM);
            }
        }, ((a.b) this.cWJ).agL());
    }

    private void acN() {
        com.mimikko.common.network.a.a(this.bWh.fx(com.mimikko.mimikkoui.servant_library.utils.b.fy(((a.b) this.cWJ).getContext())), new c<ServantSignStatus>() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.b.3
            @Override // com.mimikko.common.network.c
            public void onStart() {
                ((a.b) b.this.cWJ).cR(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(ServantSignStatus servantSignStatus) {
                bgl.d(b.TAG, " requestSignInStatus onSuccess = " + servantSignStatus);
                b.this.bXM = servantSignStatus.getContinuousSignDays();
                boolean isSign = servantSignStatus.isSign();
                b.this.cW(isSign);
                ((a.b) b.this.cWJ).cQ(isSign);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                bgl.d(b.TAG, " requestSignInStatus onEnd = " + z);
            }
        }, ((a.b) this.cWJ).agL());
    }

    private void acO() {
        ((a.b) this.cWJ).acz();
        com.mimikko.common.network.a.a(this.bWh.acV(), new c<SignInformation>() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.b.4
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(SignInformation signInformation) {
                bgl.d(b.TAG, " requestSignCardInfo onSuccess " + signInformation);
                ((a.b) b.this.cWJ).a(signInformation, false);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                bgl.d(b.TAG, " requestSignCardInfo onEnd " + z);
                ((a.b) b.this.cWJ).acy();
            }
        }, ((a.b) this.cWJ).agL());
    }

    private void acP() {
        ((a.b) this.cWJ).acz();
        com.mimikko.common.network.a.a(this.bWh.acW(), new c<com.mimikko.common.bean.c<ShareInfo>>() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.b.5
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<ShareInfo> cVar) {
                bgl.d(b.TAG, " requestSignSharedInfo onSuccess " + cVar);
                if (cVar != null) {
                    b.this.bXN = cVar.getValue();
                    ((a.b) b.this.cWJ).a(b.this.bXN);
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                bgl.d(b.TAG, " requestSignSharedInfo onEnd " + z);
                ((a.b) b.this.cWJ).acy();
            }
        }, ((a.b) this.cWJ).agL());
    }

    private void acQ() {
        ((a.b) this.cWJ).acz();
        com.mimikko.common.network.a.a(this.bWh.acX(), new c<f<com.mimikko.common.bean.a>>() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.b.6
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(f<com.mimikko.common.bean.a> fVar) {
                b.this.b(fVar);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                ((a.b) b.this.cWJ).acy();
                ((a.b) b.this.cWJ).ak(b.this.bXP);
            }
        }, ((a.b) this.cWJ).agL());
    }

    private void acR() {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(bgs.cSY, Locale.getDefault());
        ((a.b) this.cWJ).acz();
        com.mimikko.common.network.a.a(this.bWh.d(simpleDateFormat.format(this.bXL), 0, -1), new AnonymousClass7(), ((a.b) this.cWJ).agL());
    }

    /* compiled from: SignPresenter.java */
    /* renamed from: com.mimikko.mimikkoui.feature_checkin.function.sign.b$7, reason: invalid class name */
    class AnonymousClass7 extends c<f<GamesInformation>> {
        AnonymousClass7() {
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(f<GamesInformation> fVar) {
            if (fVar.getRows() == null || fVar.getRows().isEmpty()) {
                return;
            }
            ib.c(fVar.getRows()).f(new ij() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$b$7$joS9REUXzCiY6zw0gTTf7AxiGYw
                @Override // def.ij
                public final void accept(Object obj) {
                    b.AnonymousClass7.this.b((GamesInformation) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void b(GamesInformation gamesInformation) {
            b.this.a(gamesInformation);
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            ((a.b) b.this.cWJ).acy();
            ((a.b) b.this.cWJ).al(b.this.bXO);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(f<com.mimikko.common.bean.a> fVar) {
        if (fVar.getRows() == null || fVar.getRows().isEmpty()) {
            return;
        }
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(this.bXL);
        int i = calendar.get(7) - 1;
        int size = fVar.getRows().size();
        for (int i2 = 0; i2 < size; i2++) {
            if (fVar.getRows().get(i2).Xs() == i) {
                String Xv = fVar.getRows().get(i2).Xv();
                String title = fVar.getRows().get(i2).getTitle();
                final atx atxVar = new atx(((a.b) this.cWJ).getContext(), bja.auY().getSkinThemeColor(), Xv);
                atxVar.aB(((a.b) this.cWJ).getContext().getResources().getDimensionPixelSize(auu.g.ban_tag_min_size));
                this.bXP.add(bho.a("# #" + title, new bho.a() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$b$DaCiWqFk8Rky27DAlAAwqZ8LJpo
                    @Override // def.bho.a
                    public final Object createSpan(CharSequence charSequence) {
                        Object a;
                        a = b.a(atx.this, charSequence);
                        return a;
                    }
                }));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(GamesInformation gamesInformation) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("M月dd日发售 ", Locale.getDefault());
        String[] split = gamesInformation.getPlatform().split(atp.bKk);
        String gameName = gamesInformation.getGameName();
        String format = simpleDateFormat.format(gamesInformation.getSaleDate());
        StringBuilder sb = new StringBuilder();
        sb.append("《");
        sb.append(gameName);
        sb.append("》\n");
        int length = sb.length();
        sb.append(format);
        for (String str : split) {
            sb.append(" ");
            sb.append(bho.cTF);
            sb.append(str);
            sb.append(bho.cTF);
        }
        final int skinThemeColor = bja.auY().getSkinThemeColor();
        SpannableStringBuilder a = bho.a(sb.toString(), new bho.a() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$b$GBlXghgGoVHHtb6qLjB12jSZ2xw
            @Override // def.bho.a
            public final Object createSpan(CharSequence charSequence) {
                Object a2;
                a2 = b.this.a(skinThemeColor, charSequence);
                return a2;
            }
        });
        a.setSpan(new ForegroundColorSpan(((a.b) this.cWJ).getContext().getResources().getColor(auu.f.grey)), length, a.length(), 34);
        this.bXO.add(a);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Object a(int i, CharSequence charSequence) {
        return new atx(((a.b) this.cWJ).getContext(), i, charSequence.toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cW(boolean z) {
        ((a.b) this.cWJ).cS(z);
        ((a.b) this.cWJ).cT(z);
        ((a.b) this.cWJ).kb(this.bXM);
    }
}
