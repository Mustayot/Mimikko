package com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.SystemClock;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.common.b;
import com.mimikko.common.utils.AutoAdapter;
import com.mimikko.common.utils.e;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.beans.GreetingModel;
import com.mimikko.user.function.main.UserCenterActivity;
import def.ahz;
import def.atf;
import def.atr;
import def.bak;
import def.bgl;
import def.bhp;
import def.bjw;
import def.ij;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import java.util.Calendar;
import java.util.List;
import java.util.Map;
import java.util.TimeZone;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
class UserCardPresenter {
    private static final String TAG = "UserCardPresenter";
    private static final String cxw = "com.mimikko.mimikkoui.servicepage_service.ServicePageService";
    private static final long cxx = 1000;
    public static final long cxy = 5000;
    private Context context;
    private AnimationViewpager cxA;
    private ImageView cxB;
    private TextView cxC;
    private TextView cxD;
    private RecyclerView cxE;
    private a cxF;
    private long cxL;
    private ViewGroup cxz;
    private Calendar cxG = Calendar.getInstance();
    private BroadcastReceiver AJ = new TimeUpdateReceiver();
    private int cxH = -1;
    private boolean cxI = false;
    private int cxJ = this.cxG.get(6);
    private int cxK = this.cxG.get(11);
    private Runnable cxM = new Runnable() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$0xm3J36BqAIeS16yX4NurRcYGrU
        @Override // java.lang.Runnable
        public final void run() {
            UserCardPresenter.this.afE();
        }
    };
    private Runnable cxN = new Runnable() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$nSLWD7avZKFfwwp60wo4BaDU4Z0
        @Override // java.lang.Runnable
        public final void run() {
            UserCardPresenter.this.anW();
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void afE() {
        if (this.cxA != null) {
            this.cxA.anN();
            bgl.d(TAG, "goToTimePage");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void anW() {
        if (this.cxA != null) {
            this.cxA.anM();
            bgl.d(TAG, "goToWelcomePage");
        }
        bhp.d(this.cxM, cxy);
    }

    public UserCardPresenter(Context context, ViewGroup viewGroup) {
        this.context = context;
        this.cxz = viewGroup;
        this.cxF = new a(context);
    }

    @SuppressLint({"CheckResult"})
    public void init() {
        this.cxA = (AnimationViewpager) this.cxz.findViewById(bak.i.top_title);
        this.cxA.setWelcomeClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$oZOiHwqnhUi8V-rZFIK9liAVTLg
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserCardPresenter.this.bD(view);
            }
        });
        this.cxA.setTimeClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$_33KCCPi0e_Vl_oMXSqU9B8dWUY
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserCardPresenter.this.bC(view);
            }
        });
        this.cxB = (ImageView) this.cxz.findViewById(bak.i.avatar);
        aX(this.cxB).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$ykioLXYLt4CLy-H6pT2eGy0UtEc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UserCardPresenter.this.aJ(obj);
            }
        });
        aX(this.cxz.findViewById(bak.i.my_assistant)).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$u8uYCCGI4MVPujWn0wDuNmkQXOU
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UserCardPresenter.this.aI(obj);
            }
        });
        aX(this.cxz.findViewById(bak.i.shop)).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$O2XOZdezNDT-UMgaaqNG-MJvc40
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UserCardPresenter.this.aH(obj);
            }
        });
        aX(this.cxz.findViewById(bak.i.notice_sign)).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$PA0nyngsTFJisZLpSxOCk02G12w
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UserCardPresenter.this.aG(obj);
            }
        });
        this.cxD = (TextView) this.cxz.findViewById(bak.i.user_id);
        aX(this.cxD).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$9SY8ikehMMnwKL3IQGa86kRXAFc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UserCardPresenter.this.aF(obj);
            }
        });
        this.cxC = (TextView) this.cxz.findViewById(bak.i.desktop_setting);
        aX(this.cxC).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$DjkMH1aEBWXU1duTaiLcwjhkpCU
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UserCardPresenter.this.aE(obj);
            }
        });
        this.cxE = (RecyclerView) this.cxz.findViewById(bak.i.user_title);
        this.cxE.setLayoutManager(new LinearLayoutManager(this.context, 0, false));
        aX(this.cxz.findViewById(bak.i.custom_skin)).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$3WeR-JeQM23dVtMPbZwds9f4Pew
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UserCardPresenter.this.aD(obj);
            }
        });
        aX(this.cxz.findViewById(bak.i.guide_task)).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$_MZlGR1ztVYeew_7Bpq9d78aRdc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UserCardPresenter.this.aC(obj);
            }
        });
        this.cxF.B(new Runnable() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$0sswXQPZp_rgkaj_FSzzE4f3258
            @Override // java.lang.Runnable
            public final void run() {
                UserCardPresenter.this.anV();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bD(View view) {
        bhp.G(this.cxN);
        bhp.F(this.cxM);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bC(View view) {
        bhp.G(this.cxM);
        bhp.F(this.cxN);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aJ(Object obj) throws Exception {
        atr.XL().eA(b.Xq() ? "/user/center" : "/user/saveLoginInfo").jm(32768).cn(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aI(Object obj) throws Exception {
        if (e.cu(this.context)) {
            atr.XL().eA("/servant/my").jm(32768).cn(this.context);
        } else {
            atr.XL().eA("/servant/sdcard").Q("url", "/servant/my").Q("title", this.context.getString(bak.o.text_title_my_servant)).jm(32768).cn(this.context);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aH(Object obj) throws Exception {
        if (b.Xq()) {
            atr.XL().eA("/store/shopcenter").jm(32768).cn(this.context);
        } else {
            atr.XL().eA("/user/saveLoginInfo").jm(32768).cn(this.context);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aG(Object obj) throws Exception {
        atr.XL().eA("/checkin/sign").jm(32768).cn(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aF(Object obj) throws Exception {
        if (b.Xq()) {
            return;
        }
        atr.XL().eA("/user/saveLoginInfo").jm(32768).cn(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aE(Object obj) throws Exception {
        atr.XL().eA("/launcher_settings/main").jm(32768).cn(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aD(Object obj) throws Exception {
        atr.XL().eA("/user/skin/seleted").jm(32768).cn(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aC(Object obj) throws Exception {
        atr.XL().eA("/user/center").Q("which_tab", UserCenterActivity.dqV).cn(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void anV() {
        this.cxJ = this.cxG.get(6);
        this.cxK = this.cxG.get(11);
        anR();
    }

    private void bd(List<String> list) {
        AutoAdapter.a.cp(this.context).ag(list).jq(bak.l.item_user_title_icon_small).b(bak.i.image, new ij() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$g4b-jkHO8R5_HdWRenaVQky79gU
            @Override // def.ij
            public final void accept(Object obj) {
                UserCardPresenter.this.a((Map.Entry) obj);
            }
        }).a(this.cxE).XQ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Map.Entry entry) {
        com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().b(this.context, (String) entry.getKey(), (ImageView) entry.getValue());
    }

    public void ed(boolean z) {
        if (this.context == null) {
            return;
        }
        if ((this.context instanceof Activity) && ((Activity) this.context).isDestroyed()) {
            return;
        }
        boolean Xq = b.Xq();
        this.cxz.findViewById(bak.i.guide_task).setVisibility(Xq ? 0 : 8);
        if (Xq) {
            this.cxE.setVisibility(0);
            bd(bjw.getTitleList());
            this.cxD.setText(bjw.getUserName());
            String avA = bjw.avA();
            if (!TextUtils.isEmpty(avA)) {
                com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().c(this.context, avA, this.cxB, bak.h.avatar, bak.h.avatar);
            } else {
                this.cxB.setImageDrawable(ContextCompat.getDrawable(this.context, bak.h.avatar));
            }
            if (z) {
                bhp.d(this.cxN, 1000L);
                return;
            }
            return;
        }
        this.cxD.setText(bak.o.app_login);
        this.cxE.setVisibility(4);
        this.cxB.setImageDrawable(ContextCompat.getDrawable(this.context, bak.h.avatar));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void anR() {
        GreetingModel mb = this.cxF.mb(this.cxK);
        if (mb == null || mb.getType() == this.cxH) {
            return;
        }
        this.cxH = mb.getType();
        this.cxI = true;
        String a = this.cxF.a(mb);
        bgl.d(TAG, "updateGreeting content=" + a);
        if (TextUtils.isEmpty(a)) {
            return;
        }
        this.cxA.setSubTitle(a);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void anS() {
        this.cxA.setTimeContainer();
    }

    public void ajF() {
        bgl.d(TAG, "attachedToWindow");
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.TIME_TICK");
        intentFilter.addAction("android.intent.action.TIMEZONE_CHANGED");
        intentFilter.addAction("android.intent.action.TIME_SET");
        this.context.registerReceiver(this.AJ, intentFilter);
        if (this.cxL <= 0 || this.cxA == null) {
            return;
        }
        long elapsedRealtime = SystemClock.elapsedRealtime() - this.cxL;
        if (!this.cxA.anO()) {
            bhp.d(this.cxM, Math.max(0L, cxy - elapsedRealtime));
        } else {
            bgl.d(TAG, "resetScale");
            this.cxA.anP();
        }
    }

    public void anT() {
        bgl.d(TAG, "detachFromWindow");
        this.cxL = SystemClock.elapsedRealtime();
        try {
            this.context.unregisterReceiver(this.AJ);
        } catch (Exception e) {
            bgl.e(TAG, "detachFromWindow: ", e);
        }
        bhp.G(this.cxN);
        bhp.G(this.cxM);
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
    }

    protected Observable<Object> aX(View view) {
        return ahz.af(view).throttleFirst(500L, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).subscribeOn(AndroidSchedulers.mainThread());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void anU() {
        ed(true);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bHX, XW = EventThread.MAIN_THREAD)
    public void ee(boolean z) {
        this.cxz.post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$UserCardPresenter$FjpwzC8UyCiYJMK9691m-fvnn5E
            @Override // java.lang.Runnable
            public final void run() {
                UserCardPresenter.this.anU();
            }
        });
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIh, XW = EventThread.MAIN_THREAD)
    public void gL(String str) {
        if ("com.mimikko.mimikkoui.servicepage_service.ServicePageService".equals(str) && this.cxI) {
            this.cxI = false;
            bhp.G(this.cxM);
            bhp.F(this.cxN);
        }
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bHZ, XW = EventThread.MAIN_THREAD)
    public void gM(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().a(this.context, str, this.cxB);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIb, XW = EventThread.MAIN_THREAD)
    public void gN(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.cxD.setText(str);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIc, XW = EventThread.MAIN_THREAD)
    public void ef(boolean z) {
        List<String> titleList = bjw.getTitleList();
        if (titleList != null) {
            bd(titleList);
        }
    }

    /* loaded from: classes2.dex */
    public class TimeUpdateReceiver extends BroadcastReceiver {
        public TimeUpdateReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if ("android.intent.action.TIME_SET".equals(action) || "android.intent.action.TIME_TICK".equals(action) || "android.intent.action.TIMEZONE_CHANGED".equals(action)) {
                if ("android.intent.action.TIMEZONE_CHANGED".equals(action)) {
                    UserCardPresenter.this.cxG.setTimeZone(TimeZone.getDefault());
                }
                UserCardPresenter.this.cxG.setTimeInMillis(System.currentTimeMillis());
                int i = UserCardPresenter.this.cxG.get(6);
                int i2 = UserCardPresenter.this.cxG.get(11);
                if (UserCardPresenter.this.cxJ != i) {
                    UserCardPresenter.this.cxJ = i;
                    UserCardPresenter.this.anS();
                }
                if (i2 != UserCardPresenter.this.cxK) {
                    UserCardPresenter.this.cxK = i2;
                    UserCardPresenter.this.anR();
                }
            }
        }
    }
}
