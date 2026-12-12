package com.mimikko.mimikkoui.information_feature.function.amway;

import android.R;
import android.annotation.SuppressLint;
import android.content.Intent;
import android.os.SystemClock;
import android.support.v4.content.ContextCompat;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.JavascriptInterface;
import com.alipay.sdk.widget.j;
import com.android.launcher3.al;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.web_library.web.BaseWebViewActivity;
import def.atr;
import def.axz;
import def.bgt;
import def.bhc;
import def.bhm;
import def.bjm;
import def.bzf;
import def.bzs;
import def.caq;
import def.cka;
import def.ckb;
import def.ff;
import java.lang.ref.WeakReference;
import java.util.LinkedHashMap;
import kotlin.an;
import kotlin.s;

/* compiled from: DailyAmwayDetailActivity.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0004\b\u0007\u0018\u0000 \u001b2\u00020\u0001:\u0002\u001b\u001cB\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u000f\u001a\u00020\nH\u0014J\u0006\u0010\u0010\u001a\u00020\u0011J\b\u0010\u0012\u001a\u00020\u0011H\u0016J\b\u0010\u0013\u001a\u00020\u0011H\u0017J\u0012\u0010\u0014\u001a\u00020\u00112\b\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0014J\u0010\u0010\u0017\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u0019H\u0014J\b\u0010\u001a\u001a\u00020\u0011H\u0014R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u001a\u0010\t\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000e¨\u0006\u001d"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;", "Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;", "()V", "amwayId", "", "getAmwayId", "()Ljava/lang/String;", "setAmwayId", "(Ljava/lang/String;)V", "hasTask", "", "getHasTask", "()Z", "setHasTask", "(Z)V", "isActionBarOverlay", "loadPage", "", "onBackPressed", "onInitView", "onNewIntent", al.b.INTENT, "Landroid/content/Intent;", "progressChanged", "newProgress", "", j.l, "Companion", "JsMethod", "information_feature_release"}, k = 1)
@ff(path = "/information/dailyAmwayDetail")
/* loaded from: classes2.dex */
public final class DailyAmwayDetailActivity extends BaseWebViewActivity {

    @cka
    public static final String TAG = "DailyAmwayDetail";
    public static final a chT = new a(null);

    @ckb
    private String chR;
    private boolean chS;

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    protected boolean agC() {
        return true;
    }

    @ckb
    public final String ahj() {
        return this.chR;
    }

    public final void gg(@ckb String str) {
        this.chR = str;
    }

    public final boolean ahk() {
        return this.chS;
    }

    public final void dr(boolean z) {
        this.chS = z;
    }

    /* compiled from: DailyAmwayDetailActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0005"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$Companion;", "", "()V", "TAG", "", "information_feature_release"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }
    }

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    @SuppressLint({"ClickableViewAccessibility"})
    public void abY() {
        atr.XL().inject(this);
        super.abY();
        eP(true);
        c(c.h.ic_btn_history_20dp, new c());
        Intent intent = getIntent();
        this.chR = intent != null ? intent.getStringExtra(com.mimikko.mimikkoui.information_feature.b.chN) : null;
        setTitle((CharSequence) null);
        or(0);
        ahl();
        aW(new b(this));
        this.chS = axz.x(this);
        this.dbN.setOnTouchListener(new d());
    }

    /* compiled from: DailyAmwayDetailActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", "it", "Landroid/view/View;", "kotlin.jvm.PlatformType", "onClick"}, k = 3)
    static final class c implements View.OnClickListener {
        c() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            atr.XL().eA("/information/dailyAmwayList").cn(DailyAmwayDetailActivity.this);
        }
    }

    /* compiled from: DailyAmwayDetailActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0016\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u00032\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u00010\u00060\u0006H\n¢\u0006\u0002\b\u0007"}, aMD = {"<anonymous>", "", "v", "Landroid/view/View;", "kotlin.jvm.PlatformType", "event", "Landroid/view/MotionEvent;", "onTouch"}, k = 3)
    static final class d implements View.OnTouchListener {
        d() {
        }

        @Override // android.view.View.OnTouchListener
        public final boolean onTouch(View view, MotionEvent motionEvent) {
            return DailyAmwayDetailActivity.this.ahk();
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onNewIntent(@ckb Intent intent) {
        super.onNewIntent(intent);
        this.chR = intent != null ? intent.getStringExtra(com.mimikko.mimikkoui.information_feature.b.chN) : null;
        ahl();
    }

    public final void ahl() {
        if (this.chR != null) {
            DailyAmwayDetailActivity dailyAmwayDetailActivity = this;
            if (bhc.isNetworkAvailable(dailyAmwayDetailActivity)) {
                ViewGroup viewGroup = this.dbN;
                bzs.f(viewGroup, "mContent");
                ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
                if (layoutParams == null) {
                    throw new an("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
                }
                ((ViewGroup.MarginLayoutParams) layoutParams).topMargin = 0;
                or(ContextCompat.getColor(dailyAmwayDetailActivity, R.color.transparent));
                com.mimikko.mimikkoui.information_feature.d dVar = com.mimikko.mimikkoui.information_feature.d.chQ;
                String str = this.chR;
                if (str == null) {
                    bzs.aPe();
                }
                String i = dVar.i(str, false);
                bjm.d(TAG, "url=" + i);
                loadUrl(i);
                return;
            }
        }
        oq(-1);
    }

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    protected void refresh() {
        ahl();
    }

    @Override // com.mimikko.mimikkoui.web_library.web.BaseWebViewActivity, com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            return;
        }
        super.onBackPressed();
    }

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    protected void kZ(int i) {
        super.kZ(i);
        if (i == 100) {
            long uptimeMillis = SystemClock.uptimeMillis();
            MotionEvent obtain = MotionEvent.obtain(uptimeMillis, uptimeMillis, 3, 0.0f, 0.0f, 0);
            this.dbN.dispatchTouchEvent(obtain);
            obtain.recycle();
            ViewGroup viewGroup = this.dbN;
            bzs.f(viewGroup, "mContent");
            viewGroup.setScrollY(0);
            this.dbN.post(new e());
        }
    }

    /* compiled from: DailyAmwayDetailActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    static final class e implements Runnable {
        e() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            axz.y(DailyAmwayDetailActivity.this);
            DailyAmwayDetailActivity.this.dbN.post(new Runnable() { // from class: com.mimikko.mimikkoui.information_feature.function.amway.DailyAmwayDetailActivity.e.1
                @Override // java.lang.Runnable
                public final void run() {
                    DailyAmwayDetailActivity.this.dr(false);
                }
            });
        }
    }

    /* compiled from: DailyAmwayDetailActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\u0018\u00002\u00020\u0001B\u000f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004B\u0005¢\u0006\u0002\u0010\u0005J\u0012\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0007J\n\u0010\u0010\u001a\u0004\u0018\u00010\u000fH\u0007J\b\u0010\u0011\u001a\u00020\rH\u0007J\u0012\u0010\u0012\u001a\u00020\r2\b\u0010\u0013\u001a\u0004\u0018\u00010\u000fH\u0007J\b\u0010\u0014\u001a\u00020\rH\u0007R\"\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\b\u0010\t\"\u0004\b\n\u0010\u000b¨\u0006\u0015"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$JsMethod;", "", "dailyAmwayDetailActivity", "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;", "(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V", "()V", "mActivity", "Ljava/lang/ref/WeakReference;", "getMActivity", "()Ljava/lang/ref/WeakReference;", "setMActivity", "(Ljava/lang/ref/WeakReference;)V", "downloadPicture", "", "url", "", "getSystemBarHeight", "hiddenToolBar", "share", "jsonShareInfo", "showToolBar", "information_feature_release"}, k = 1)
    public static final class b {

        @ckb
        private WeakReference<DailyAmwayDetailActivity> bRY;

        public b() {
        }

        public final void a(@ckb WeakReference<DailyAmwayDetailActivity> weakReference) {
            this.bRY = weakReference;
        }

        @ckb
        public final WeakReference<DailyAmwayDetailActivity> ahm() {
            return this.bRY;
        }

        /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
        public b(@cka DailyAmwayDetailActivity dailyAmwayDetailActivity) {
            this();
            bzs.j(dailyAmwayDetailActivity, "dailyAmwayDetailActivity");
            this.bRY = new WeakReference<>(dailyAmwayDetailActivity);
        }

        @ckb
        @JavascriptInterface
        public final String getSystemBarHeight() {
            WeakReference<DailyAmwayDetailActivity> weakReference = this.bRY;
            DailyAmwayDetailActivity dailyAmwayDetailActivity = weakReference != null ? weakReference.get() : null;
            if (dailyAmwayDetailActivity == null) {
                return null;
            }
            DailyAmwayDetailActivity dailyAmwayDetailActivity2 = dailyAmwayDetailActivity;
            int fn = bhm.fn(dailyAmwayDetailActivity2);
            int gu = bhm.gu(dailyAmwayDetailActivity2);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            linkedHashMap.put("padding-top", "" + bgt.g(dailyAmwayDetailActivity2, fn) + "px");
            linkedHashMap.put("line-height", "" + bgt.g(dailyAmwayDetailActivity2, (float) gu) + "px");
            String W = new com.google.gson.e().W(linkedHashMap);
            bjm.d(DailyAmwayDetailActivity.TAG, "getSystemBarHeight=" + W);
            return W;
        }

        @JavascriptInterface
        public final void share(@ckb String str) {
            bjm.d(DailyAmwayDetailActivity.TAG, "share jsonShareInfo=" + str);
            WeakReference<DailyAmwayDetailActivity> weakReference = this.bRY;
            DailyAmwayDetailActivity dailyAmwayDetailActivity = weakReference != null ? weakReference.get() : null;
            if (dailyAmwayDetailActivity == null || str == null) {
                return;
            }
            com.mimikko.mimikkoui.information_feature.d.chQ.c(str, dailyAmwayDetailActivity);
        }

        @JavascriptInterface
        public final void downloadPicture(@ckb String str) {
            StringBuilder sb = new StringBuilder();
            sb.append("downloadPicture url=");
            if (str == null) {
                bzs.aPe();
            }
            sb.append(str);
            bjm.d(DailyAmwayDetailActivity.TAG, sb.toString());
            WeakReference<DailyAmwayDetailActivity> weakReference = this.bRY;
            DailyAmwayDetailActivity dailyAmwayDetailActivity = weakReference != null ? weakReference.get() : null;
            if (dailyAmwayDetailActivity != null) {
                dailyAmwayDetailActivity.runOnUiThread(new a(dailyAmwayDetailActivity, str));
            }
        }

        /* compiled from: DailyAmwayDetailActivity.kt */
        @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
        static final class a implements Runnable {
            final /* synthetic */ DailyAmwayDetailActivity chU;
            final /* synthetic */ String chV;

            a(DailyAmwayDetailActivity dailyAmwayDetailActivity, String str) {
                this.chU = dailyAmwayDetailActivity;
                this.chV = str;
            }

            @Override // java.lang.Runnable
            public final void run() {
                this.chU.iR(this.chV);
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r1v3, types: [T, com.mimikko.mimikkoui.information_feature.function.amway.DailyAmwayDetailActivity] */
        @JavascriptInterface
        public final void hiddenToolBar() {
            DailyAmwayDetailActivity dailyAmwayDetailActivity;
            bjm.d(DailyAmwayDetailActivity.TAG, "in hiddenToolBar");
            caq.h hVar = new caq.h();
            WeakReference<DailyAmwayDetailActivity> weakReference = this.bRY;
            if (weakReference == null || (dailyAmwayDetailActivity = weakReference.get()) == 0) {
                return;
            }
            hVar.element = dailyAmwayDetailActivity;
            DailyAmwayDetailActivity dailyAmwayDetailActivity2 = (DailyAmwayDetailActivity) hVar.element;
            if (dailyAmwayDetailActivity2 != null) {
                dailyAmwayDetailActivity2.runOnUiThread(new RunnableC0052b(hVar));
            }
        }

        /* compiled from: DailyAmwayDetailActivity.kt */
        @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
        /* renamed from: com.mimikko.mimikkoui.information_feature.function.amway.DailyAmwayDetailActivity$b$b, reason: collision with other inner class name */
        static final class RunnableC0052b implements Runnable {
            final /* synthetic */ caq.h chW;

            RunnableC0052b(caq.h hVar) {
                this.chW = hVar;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            public final void run() {
                ((DailyAmwayDetailActivity) this.chW.element).avt();
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r1v3, types: [T, com.mimikko.mimikkoui.information_feature.function.amway.DailyAmwayDetailActivity] */
        @JavascriptInterface
        public final void showToolBar() {
            DailyAmwayDetailActivity dailyAmwayDetailActivity;
            bjm.d(DailyAmwayDetailActivity.TAG, "in showToolBar");
            caq.h hVar = new caq.h();
            WeakReference<DailyAmwayDetailActivity> weakReference = this.bRY;
            if (weakReference == null || (dailyAmwayDetailActivity = weakReference.get()) == 0) {
                return;
            }
            hVar.element = dailyAmwayDetailActivity;
            DailyAmwayDetailActivity dailyAmwayDetailActivity2 = (DailyAmwayDetailActivity) hVar.element;
            if (dailyAmwayDetailActivity2 != null) {
                dailyAmwayDetailActivity2.runOnUiThread(new c(hVar));
            }
        }

        /* compiled from: DailyAmwayDetailActivity.kt */
        @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
        static final class c implements Runnable {
            final /* synthetic */ caq.h chW;

            c(caq.h hVar) {
                this.chW = hVar;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            public final void run() {
                ((DailyAmwayDetailActivity) this.chW.element).awx();
            }
        }
    }
}
