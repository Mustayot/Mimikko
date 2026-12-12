package com.mimikko.mimikkoui.information_feature.widgets;

import com.alipay.sdk.widget.j;
import com.mimikko.common.bean.ShareInfo;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.information_feature.beans.DailySuggestionModel;
import com.mimikko.mimikkoui.information_feature.c;
import com.tencent.sonic.sdk.SonicSession;
import com.umeng.commonsdk.proguard.g;
import def.atf;
import def.ath;
import def.atr;
import def.axy;
import def.bfi;
import def.bgl;
import def.bgs;
import def.bjo;
import def.bxp;
import def.bzf;
import def.bzs;
import def.bzt;
import def.ccr;
import def.cka;
import def.ckb;
import def.yt;
import def.yw;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.TimeZone;
import kotlin.collections.t;
import kotlin.s;

/* compiled from: DailySuggestionsPresenter.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000l\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\r\u0018\u0000 T2\u00020\u0001:\u0001TB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0006\u0010G\u001a\u00020HJ\u0006\u0010I\u001a\u00020HJ\u0006\u0010J\u001a\u00020HJ\u000e\u0010K\u001a\u00020H2\u0006\u0010L\u001a\u00020,J\u0006\u0010M\u001a\u00020HJ\u0006\u0010N\u001a\u00020HJ\u0006\u0010O\u001a\u00020HJ\u0006\u0010P\u001a\u00020HJ\u0010\u0010P\u001a\u00020H2\u0006\u0010Q\u001a\u00020\fH\u0007J\u0010\u0010R\u001a\u00020H2\u0006\u0010S\u001a\u00020\u0006H\u0002R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0014\u0010\u0011\u001a\u00020\fX\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000eR\u001d\u0010\u0013\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00160\u00150\u0014¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u001c\u0010\u0019\u001a\u0004\u0018\u00010\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001a\u0010\u000e\"\u0004\b\u001b\u0010\u001cR\u001c\u0010\u001d\u001a\u0004\u0018\u00010\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u000e\"\u0004\b\u001f\u0010\u001cR\u0014\u0010 \u001a\u00020!X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010#R*\u0010$\u001a\u0012\u0012\u0004\u0012\u00020\u00060%j\b\u0012\u0004\u0012\u00020\u0006`&X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b'\u0010(\"\u0004\b)\u0010*R\u001a\u0010+\u001a\u00020,X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b+\u0010-\"\u0004\b.\u0010/R\u001a\u00100\u001a\u00020,X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b0\u0010-\"\u0004\b1\u0010/R\u0014\u00102\u001a\u00020\fX\u0086D¢\u0006\b\n\u0000\u001a\u0004\b3\u0010\u000eR\u000e\u00104\u001a\u000205X\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u00106\u001a\u000207¢\u0006\b\n\u0000\u001a\u0004\b8\u00109R\u001c\u0010:\u001a\u0004\u0018\u00010\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b;\u0010\u000e\"\u0004\b<\u0010\u001cR\u001c\u0010=\u001a\u0004\u0018\u00010\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b>\u0010\u000e\"\u0004\b?\u0010\u001cR\u0019\u0010@\u001a\n B*\u0004\u0018\u00010A0A¢\u0006\b\n\u0000\u001a\u0004\bC\u0010DR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\bE\u0010F¨\u0006U"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsPresenter;", "", "view", "Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;", "(Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;)V", "currentDay", "", "getCurrentDay", "()I", "setCurrentDay", "(I)V", "currentDayFlipCardStateKey", "", "getCurrentDayFlipCardStateKey", "()Ljava/lang/String;", "currentDayFrontPictureKey", "getCurrentDayFrontPictureKey", "currentDayKey", "getCurrentDayKey", "dailyObserver", "Lcom/mimikko/common/network/BaseObserver;", "Lcom/mimikko/common/bean/HttpResponseV2;", "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;", "getDailyObserver", "()Lcom/mimikko/common/network/BaseObserver;", "dayRecommendId", "getDayRecommendId", "setDayRecommendId", "(Ljava/lang/String;)V", "dayRecommendTypeId", "getDayRecommendTypeId", "setDayRecommendTypeId", "flipDelayDuration", "", "getFlipDelayDuration", "()J", "frontImageUrlArray", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "getFrontImageUrlArray", "()Ljava/util/ArrayList;", "setFrontImageUrlArray", "(Ljava/util/ArrayList;)V", "isGetDailySuggestionInfoSuccessfully", "", "()Z", "setGetDailySuggestionInfoSuccessfully", "(Z)V", "isRequestDailySuggestions", "setRequestDailySuggestions", "lastestPublishTimeKey", "getLastestPublishTimeKey", "newsService", "Lcom/mimikko/mimikkoui/information_feature/network/NewsCenterService;", "preferences", "Lcom/f2prateek/rx/preferences2/RxSharedPreferences;", "getPreferences", "()Lcom/f2prateek/rx/preferences2/RxSharedPreferences;", "sharePictureUrl", "getSharePictureUrl", "setSharePictureUrl", "shareTitle", "getShareTitle", "setShareTitle", "timeZone", "Ljava/util/TimeZone;", "kotlin.jvm.PlatformType", "getTimeZone", "()Ljava/util/TimeZone;", "getView", "()Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;", "attachToWindow", "", "detachedFromWindow", "goDailySuggesstion", "recordFlipCardState", "result", j.l, "shareDailySuggestionInfo", "tryUpdate", "updateDailySuggestion", "action", "updateFrontImage", "frontImageResId", "Companion", "information_feature_release"}, k = 1)
/* loaded from: classes.dex */
public final class a {

    @cka
    public static final String TAG = "DailySuggestions";

    @cka
    public static final String cjB = "com.mimikko.mimikkoui.servicepage_service.ServicePageService";
    public static final C0059a cjC = new C0059a(null);

    @cka
    private final DailySuggestionsView cjA;
    private final long cjl;

    @cka
    private final String cjm;

    @cka
    private final String cjn;

    @cka
    private final String cjo;

    @cka
    private final String cjp;
    private final axy cjq;
    private final TimeZone cjr;

    @cka
    private final com.mimikko.common.network.c<com.mimikko.common.bean.c<DailySuggestionModel>> cjs;

    @cka
    private final yw cjt;
    private boolean cju;
    private int cjv;

    @cka
    private ArrayList<Integer> cjw;

    @ckb
    private String cjx;

    @ckb
    private String cjy;
    private boolean cjz;

    @ckb
    private String dayRecommendId;

    @ckb
    private String dayRecommendTypeId;

    /* compiled from: DailySuggestionsPresenter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n¢\u0006\u0002\b\u0004"}, aMD = {"<anonymous>", "", g.ao, "", "invoke"}, k = 3)
    /* loaded from: classes2.dex */
    static final class d extends bzt implements bxp<Integer, Boolean> {
        final /* synthetic */ int $frontImageResId;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        d(int i) {
            super(1);
            this.$frontImageResId = i;
        }

        @Override // def.bxp
        public /* synthetic */ Boolean invoke(Integer num) {
            return Boolean.valueOf(invoke(num.intValue()));
        }

        public final boolean invoke(int i) {
            return i != this.$frontImageResId;
        }
    }

    public a(@cka DailySuggestionsView dailySuggestionsView) {
        bzs.j(dailySuggestionsView, "view");
        this.cjA = dailySuggestionsView;
        this.cjl = com.mimikko.mimikkoui.servant_board_feature.widgets.b.cLm;
        this.cjm = "suggestion_current_day";
        this.cjn = "current_day_flip_card_state_key";
        this.cjo = "current_day_front_picture_key";
        this.cjp = "lastest_publish_time_key";
        this.cjr = TimeZone.getTimeZone("GMT+8:00");
        this.cjs = new b();
        this.cjv = Integer.MIN_VALUE;
        this.cjw = t.X(Integer.valueOf(c.h.img_recommend_castalia), Integer.valueOf(c.h.img_recommend_claudia), Integer.valueOf(c.h.img_recommend_lilith), Integer.valueOf(c.h.img_recommend_liuli), Integer.valueOf(c.h.img_recommend_miruku), Integer.valueOf(c.h.img_recommend_momona), Integer.valueOf(c.h.img_recommend_nemuri));
        Object create = com.mimikko.common.network.a.cl(this.cjA.getContext()).create(axy.class);
        bzs.f(create, "ApiTool.getRetrofit(view…enterService::class.java)");
        this.cjq = (axy) create;
        yw gH = bjo.gH(this.cjA.getContext());
        bzs.f(gH, "PreferenceUtils.getPreferences(view.context)");
        this.cjt = gH;
    }

    @cka
    public final DailySuggestionsView aih() {
        return this.cjA;
    }

    /* compiled from: DailySuggestionsPresenter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0006"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsPresenter$Companion;", "", "()V", "SERVICE_PAGE_ACTION", "", "TAG", "information_feature_release"}, k = 1)
    /* renamed from: com.mimikko.mimikkoui.information_feature.widgets.a$a, reason: collision with other inner class name */
    /* loaded from: classes2.dex */
    public static final class C0059a {
        private C0059a() {
        }

        public /* synthetic */ C0059a(bzf bzfVar) {
            this();
        }
    }

    public final long ahR() {
        return this.cjl;
    }

    @cka
    public final String ahS() {
        return this.cjm;
    }

    @cka
    public final String ahT() {
        return this.cjn;
    }

    @cka
    public final String ahU() {
        return this.cjo;
    }

    @cka
    public final String ahV() {
        return this.cjp;
    }

    public final TimeZone getTimeZone() {
        return this.cjr;
    }

    /* compiled from: DailySuggestionsPresenter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004*\u0001\u0000\b\n\u0018\u00002\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00020\u0001J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\b\u0010\b\u001a\u00020\u0005H\u0016J\u0018\u0010\t\u001a\u00020\u00052\u000e\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0002H\u0016¨\u0006\u000b"}, aMD = {"com/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsPresenter$dailyObserver$1", "Lcom/mimikko/common/network/BaseObserver;", "Lcom/mimikko/common/bean/HttpResponseV2;", "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;", "onEnd", "", "success", "", "onStart", "onSuccess", "data", "information_feature_release"}, k = 1)
    /* loaded from: classes2.dex */
    public static final class b extends com.mimikko.common.network.c<com.mimikko.common.bean.c<DailySuggestionModel>> {
        b() {
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            a.this.dv(true);
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(@ckb com.mimikko.common.bean.c<DailySuggestionModel> cVar) {
            DailySuggestionModel value;
            if (cVar == null || (value = cVar.getValue()) == null) {
                return;
            }
            a.this.setDayRecommendId(value.getDayRecommendId());
            a.this.setDayRecommendTypeId(value.getDayRecommendTypeId());
            a.this.gn(value.getPictureUrl());
            a.this.go(value.getTitle());
            DailySuggestionsView aih = a.this.aih();
            aih.setTitle(value.getTitle());
            aih.setTime(bgs.f(value.getCreationTime()));
            aih.setSubTitle(value.getDescription());
            aih.setBackImage(value.getPictureUrl());
            Calendar calendar = Calendar.getInstance(a.this.getTimeZone());
            bzs.f(calendar, bfi.cRm);
            calendar.setTime(value.getPublishTime());
            a.this.ahX().cb(a.this.ahV()).set(Integer.valueOf(calendar.get(6)));
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            a.this.du(z);
            if (!z) {
                a.this.setDayRecommendId((String) null);
                DailySuggestionsView aih = a.this.aih();
                aih.setTitle("");
                aih.setSubTitle("");
                aih.setBackImage("");
            }
            a.this.dv(false);
        }
    }

    @cka
    public final com.mimikko.common.network.c<com.mimikko.common.bean.c<DailySuggestionModel>> ahW() {
        return this.cjs;
    }

    @cka
    public final yw ahX() {
        return this.cjt;
    }

    public final boolean ahY() {
        return this.cju;
    }

    public final void du(boolean z) {
        this.cju = z;
    }

    public final int getCurrentDay() {
        return this.cjv;
    }

    public final void lc(int i) {
        this.cjv = i;
    }

    @cka
    public final ArrayList<Integer> ahZ() {
        return this.cjw;
    }

    public final void t(@cka ArrayList<Integer> arrayList) {
        bzs.j(arrayList, "<set-?>");
        this.cjw = arrayList;
    }

    @ckb
    public final String getDayRecommendId() {
        return this.dayRecommendId;
    }

    public final void setDayRecommendId(@ckb String str) {
        this.dayRecommendId = str;
    }

    @ckb
    public final String getDayRecommendTypeId() {
        return this.dayRecommendTypeId;
    }

    public final void setDayRecommendTypeId(@ckb String str) {
        this.dayRecommendTypeId = str;
    }

    @ckb
    public final String aia() {
        return this.cjx;
    }

    public final void gn(@ckb String str) {
        this.cjx = str;
    }

    @ckb
    public final String aib() {
        return this.cjy;
    }

    public final void go(@ckb String str) {
        this.cjy = str;
    }

    public final boolean aic() {
        return this.cjz;
    }

    public final void dv(boolean z) {
        this.cjz = z;
    }

    public final void refresh() {
        Integer num = this.cjt.b(this.cjm, (Integer) Integer.MIN_VALUE).get();
        if (num == null) {
            bzs.aPe();
        }
        this.cjv = num.intValue();
        int i = Calendar.getInstance(this.cjr).get(6);
        Boolean bool = this.cjt.a(this.cjn, (Boolean) false).get();
        if (bool == null) {
            bzs.aPe();
        }
        bzs.f(bool, "preferences.getBoolean(c…dStateKey, false).get()!!");
        if (!bool.booleanValue()) {
            if (this.cjA.aip()) {
                this.cjA.ail();
                com.mimikko.common.network.a.a(this.cjq.ahN(), this.cjs);
            }
        } else if (this.cjA.aio()) {
            this.cjA.ail();
        }
        if (this.cjv == i) {
            Integer num2 = this.cjt.b(this.cjo, (Integer) 0).get();
            if (num2 == null) {
                bzs.aPe();
            }
            bzs.f(num2, "preferences.getInteger(c…ontPictureKey, 0).get()!!");
            int intValue = num2.intValue();
            if (!this.cjw.contains(Integer.valueOf(intValue))) {
                intValue = 0;
            }
            if (intValue == 0) {
                ld(0);
                return;
            } else {
                this.cjA.setFrontImageResId(intValue);
                return;
            }
        }
        this.cjv = i;
        this.cjt.cb(this.cjm).set(Integer.valueOf(this.cjv));
        Integer num3 = this.cjt.b(this.cjo, (Integer) 0).get();
        if (num3 == null) {
            bzs.aPe();
        }
        bzs.f(num3, "preferences.getInteger(c…ontPictureKey, 0).get()!!");
        ld(num3.intValue());
    }

    public final void aid() {
        com.mimikko.common.network.a.a(this.cjq.ahN(), this.cjs);
    }

    private final void ld(int i) {
        this.cjA.setFrontImageResId(0);
        int intValue = ((Number) t.bY(t.Q(ccr.q(ccr.m(t.aw(this.cjw), new d(i)))))).intValue();
        this.cjt.cb(this.cjo).set(Integer.valueOf(intValue));
        this.cjA.setFrontImageResId(intValue);
    }

    public final void aie() {
        if (this.dayRecommendId == null) {
            bgl.e(TAG, "dayRecommendId should not be null");
        } else {
            atr.XL().eA("/information/dailyAmwayDetail").Q(com.mimikko.mimikkoui.information_feature.b.chN, this.dayRecommendId).jm(268468224).bh(c.a.activity_open_enter, c.a.activity_open_exit).cn(this.cjA.getContext());
        }
    }

    public final void ahv() {
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
        refresh();
    }

    public final void ahw() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIh, XW = EventThread.MAIN_THREAD)
    public final void gp(@cka String str) {
        bzs.j(str, "action");
        if (!bzs.n(str, "com.mimikko.mimikkoui.servicepage_service.ServicePageService")) {
            return;
        }
        aif();
    }

    public final void aif() {
        bgl.d(TAG, j.l);
        if (this.cjz) {
            return;
        }
        if (this.cjv != Calendar.getInstance(this.cjr).get(6)) {
            if (this.cjA.aip()) {
                this.cjA.postDelayed(new c(), this.cjl);
            }
        } else {
            if (!this.cju && !this.cjz) {
                com.mimikko.common.network.a.a(this.cjq.ahN(), this.cjs);
                return;
            }
            int i = this.cjv;
            Integer num = this.cjt.b(this.cjp, (Integer) Integer.MIN_VALUE).get();
            if (num == null) {
                bzs.aPe();
            }
            bzs.f(num, "preferences.getInteger(l…y, Int.MIN_VALUE).get()!!");
            if (bzs.compare(i, num.intValue()) > 0) {
                com.mimikko.common.network.a.a(this.cjq.ahN(), this.cjs);
            }
        }
    }

    /* compiled from: DailySuggestionsPresenter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    /* loaded from: classes2.dex */
    static final class c implements Runnable {
        c() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            a.this.refresh();
            a.this.aih().ail();
            a.this.dw(false);
        }
    }

    public final void aig() {
        if (this.dayRecommendId == null || this.cjx == null || this.cjy == null) {
            bgl.e(TAG, "ShareInfo's param should not be null");
            return;
        }
        String str = ath.bJq + "?newsId=" + this.dayRecommendId + "&isShare=" + SonicSession.OFFLINE_MODE_TRUE;
        ShareInfo shareInfo = new ShareInfo();
        shareInfo.ew(str);
        shareInfo.setTitle(this.cjy);
        shareInfo.ev(this.cjx);
        atr.XL().eA("/share/main").c("shareInfo", shareInfo).cn(this.cjA.getContext());
    }

    public final void dw(boolean z) {
        yt<Boolean> a = this.cjt.a(this.cjn, (Boolean) false);
        bzs.f(a, "preferences.getBoolean(c…yFlipCardStateKey, false)");
        if (bzs.n(Boolean.valueOf(z), a.get())) {
            return;
        }
        a.set(Boolean.valueOf(z));
    }
}
