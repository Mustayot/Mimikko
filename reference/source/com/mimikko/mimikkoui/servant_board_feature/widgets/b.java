package com.mimikko.mimikkoui.servant_board_feature.widgets;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.SparseArray;
import android.util.TypedValue;
import com.android.launcher3.al;
import com.mimikko.mimikkoui.servant_board_feature.widgets.a;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import def.bej;
import def.bek;
import def.bel;
import def.bgl;
import def.bgo;
import def.bhr;
import def.bjm;
import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import java.util.Calendar;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.TimeZone;
import kotlin.s;
import kotlin.text.p;

/* compiled from: ServantBoardPresenter.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000Z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0004\u0018\u0000 %2\u00020\u00012\u00020\u0002:\u0002%&B\u000f\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\u0012\u0010\u0016\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0017\u001a\u00020\u000eH\u0002J\b\u0010\u0018\u001a\u00020\u0019H\u0002J\b\u0010\u001a\u001a\u00020\u0007H\u0016J\u0010\u0010\u001a\u001a\u00020\u00072\u0006\u0010\u001b\u001a\u00020\u000fH\u0002J\u0006\u0010\u001c\u001a\u00020\u0019J\b\u0010\u001d\u001a\u00020\u0019H\u0016J\b\u0010\u001e\u001a\u00020\u0019H\u0016J\u0010\u0010\u001f\u001a\u00020\u00192\u0006\u0010 \u001a\u00020\u000eH\u0016J\u0010\u0010!\u001a\u00020\u00192\u0006\u0010\"\u001a\u00020#H\u0016J\u0010\u0010$\u001a\u00020\u00192\u0006\u0010 \u001a\u00020\u000eH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\b\u0018\u00010\u0011R\u00020\u0000X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006'"}, aMD = {"Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardPresenter;", "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContract$IPresenter;", "Lcom/mimikko/mimikkoui/servant_board_feature/ServantBoardListener;", "view", "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContract$IView;", "(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContract$IView;)V", "isDayFlag", "", "mCalendar", "Ljava/util/Calendar;", "mContext", "Landroid/content/Context;", "mMappingTable", "", "", "", "mTimeUpdateReceiver", "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardPresenter$TimeUpdateReceiver;", "mView", "resIdToDrawableMap", "Landroid/util/SparseArray;", "Landroid/graphics/drawable/Drawable;", "getDrawableByMachineName", "machineName", "initMappingTable", "", "isDay", "hour", "mayUpdateDayTheme", "onAttachedToWindow", "onDetachedFromWindow", "onServantChange", "servantId", "onTease", "servantOrder", "Lcom/mimikko/mimikkoui/servant_service/ServantOrder;", "updateServantName", "Companion", "TimeUpdateReceiver", "servant_board_feature_release"}, k = 1)
/* loaded from: classes2.dex */
public final class b implements a.InterfaceC0072a, bek {

    @cka
    public static final String TAG = "ServantBoardPresenter";
    public static final long cLm = 1500;
    public static final a cLn = new a(null);
    private final a.b cLh;
    private final Map<String, Integer> cLi;
    private final SparseArray<Drawable> cLj;
    private boolean cLk;
    private C0073b cLl;
    private final Calendar ed;
    private final Context mContext;

    private final boolean nr(int i) {
        return 6 <= i && 22 >= i;
    }

    /* compiled from: ServantBoardPresenter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0007"}, aMD = {"Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardPresenter$Companion;", "", "()V", "DISAPPEARDELAY", "", "TAG", "", "servant_board_feature_release"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }
    }

    public b(@cka a.b bVar) {
        bzs.j(bVar, "view");
        this.cLi = new LinkedHashMap();
        this.cLj = new SparseArray<>(8);
        Calendar calendar = Calendar.getInstance();
        bzs.f(calendar, "Calendar.getInstance()");
        this.ed = calendar;
        this.cLk = true;
        this.cLh = bVar;
        Context context = bVar.getContext();
        bzs.f(context, "view.context");
        this.mContext = context;
        String fy = com.mimikko.mimikkoui.servant_library.utils.b.fy(this.mContext);
        bzs.f(fy, "ServantHelper.getServantId(mContext)");
        hK(fy);
        ast();
    }

    private final void ast() {
        bhr.ix("initMappingTable1");
        TypedArray obtainTypedArray = this.mContext.getResources().obtainTypedArray(bej.c.voice_to_icon_mapping_array);
        TypedValue typedValue = new TypedValue();
        int i = 0;
        for (int i2 = 0; i2 < obtainTypedArray.length(); i2++) {
            obtainTypedArray.getValue(i2, typedValue);
            if (typedValue.resourceId != 0) {
                i = typedValue.resourceId;
            } else if (!TextUtils.isEmpty(typedValue.string)) {
                Map<String, Integer> map = this.cLi;
                CharSequence charSequence = typedValue.string;
                bzs.f(charSequence, "value.string");
                map.put(p.trim(charSequence).toString(), Integer.valueOf(i));
            }
        }
        obtainTypedArray.recycle();
        bgl.d(TAG, "initMappingTable mappingTable.size=" + this.cLi.size());
        bhr.end("initMappingTable1");
    }

    private final Drawable hJ(String str) {
        if (!this.cLi.containsKey(str)) {
            return null;
        }
        Integer num = this.cLi.get(str);
        if (num == null) {
            bzs.aPe();
        }
        int intValue = num.intValue();
        Drawable drawable = this.cLj.get(intValue);
        if (drawable != null) {
            return drawable;
        }
        Drawable drawable2 = bgo.getDrawable(this.mContext, intValue);
        this.cLj.append(intValue, drawable2);
        return drawable2;
    }

    @Override // com.mimikko.mimikkoui.servant_board_feature.widgets.a.InterfaceC0072a
    public boolean ass() {
        return this.cLk;
    }

    @Override // com.mimikko.mimikkoui.servant_board_feature.widgets.a.InterfaceC0072a
    public void onAttachedToWindow() {
        this.cLl = new C0073b();
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.TIME_TICK");
        intentFilter.addAction("android.intent.action.TIMEZONE_CHANGED");
        intentFilter.addAction("android.intent.action.TIME_SET");
        this.cLh.getContext().registerReceiver(this.cLl, intentFilter);
        bel.ft(this.mContext).a(this);
        asu();
    }

    @Override // com.mimikko.mimikkoui.servant_board_feature.widgets.a.InterfaceC0072a
    public void onDetachedFromWindow() {
        bel.ft(this.mContext).b(this);
        if (this.cLl != null) {
            try {
                this.cLh.getContext().unregisterReceiver(this.cLl);
            } catch (Exception e) {
                e.printStackTrace();
                bgl.e(TAG, "onDetachedFromWindow", e);
            }
        }
    }

    private final void hK(String str) {
        this.cLh.setServantName(com.mimikko.mimikkoui.servant_library.utils.b.P(this.mContext, str));
    }

    @Override // def.bek
    public void c(@cka ServantOrder servantOrder) {
        bzs.j(servantOrder, "servantOrder");
        bjm.d(TAG, "receive servantOrder=" + servantOrder.getActionName() + ", soundStr=" + servantOrder.getSoundStr());
        String actionName = servantOrder.getActionName();
        bzs.f(actionName, "servantOrder.actionName");
        this.cLh.a((long) servantOrder.getDurMsec(), servantOrder.getSoundStr(), hJ(actionName));
    }

    @Override // def.bek
    public void hH(@cka String str) {
        bzs.j(str, "servantId");
        hK(str);
    }

    public final void asu() {
        this.ed.setTimeInMillis(System.currentTimeMillis());
        boolean nr = nr(this.ed.get(11));
        if (this.cLk != nr) {
            this.cLk = nr;
            this.cLh.ex(this.cLk);
        }
    }

    /* compiled from: ServantBoardPresenter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0082\u0004\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u001c\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u00062\b\u0010\u0007\u001a\u0004\u0018\u00010\bH\u0016¨\u0006\t"}, aMD = {"Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardPresenter$TimeUpdateReceiver;", "Landroid/content/BroadcastReceiver;", "(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardPresenter;)V", "onReceive", "", com.umeng.analytics.pro.b.M, "Landroid/content/Context;", al.b.INTENT, "Landroid/content/Intent;", "servant_board_feature_release"}, k = 1)
    /* renamed from: com.mimikko.mimikkoui.servant_board_feature.widgets.b$b, reason: collision with other inner class name */
    private final class C0073b extends BroadcastReceiver {
        public C0073b() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(@ckb Context context, @ckb Intent intent) {
            if (context == null || intent == null) {
                return;
            }
            if (bzs.n("android.intent.action.TIMEZONE_CHANGED", intent.getAction())) {
                b.this.ed.setTimeZone(TimeZone.getDefault());
            }
            b.this.asu();
        }
    }
}
