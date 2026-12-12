package com.mimikko.mimikkoui.information_feature.function.amway;

import android.content.Context;
import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.alipay.sdk.widget.j;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.information_feature.function.amway.a;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.h;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import def.atr;
import def.axy;
import def.axz;
import def.bgl;
import def.bgm;
import def.bgt;
import def.bja;
import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import def.ff;
import io.reactivex.Observable;
import kotlin.an;
import kotlin.s;
import kotlin.text.p;

/* compiled from: DailyAmwayListActivity.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0006\b\u0007\u0018\u0000 \u001a2\u00020\u0001:\u0001\u001aB\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0012\u001a\u00020\u0011H\u0014J\b\u0010\u0013\u001a\u00020\bH\u0016J\b\u0010\u0014\u001a\u00020\u0015H\u0016J\b\u0010\u0016\u001a\u00020\u0015H\u0016J\b\u0010\u0017\u001a\u00020\u0015H\u0016J\u0010\u0010\u0018\u001a\u00020\u00152\u0006\u0010\u0019\u001a\u00020\bH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\nX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001b"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;", "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;", "()V", "mAdapter", "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;", "mAmwayService", "Lcom/mimikko/mimikkoui/information_feature/network/NewsCenterService;", "mIsLoadMore", "", "mObserver", "Lcom/mimikko/common/network/BaseObserver;", "Lcom/mimikko/mimikkoui/information_feature/function/amway/SimpleDailyAmwayModel;", "mRecycleView", "Landroid/support/v7/widget/RecyclerView;", "mRefresh", "Landroid/support/v4/widget/SwipeRefreshLayout;", "mStartIndex", "", "getLayoutId", "needManiViewPaddingTop", "onInitData", "", "onInitListener", "onInitView", "refreshData", "isLoadMode", "Companion", "information_feature_release"}, k = 1)
@ff(path = "/information/dailyAmwayList")
/* loaded from: classes2.dex */
public final class DailyAmwayListActivity extends BaseSkinActivity {

    @cka
    public static final String TAG = "DailyAmwayListActivity";
    public static final a cif = new a(null);
    private com.mimikko.common.network.c<com.mimikko.mimikkoui.information_feature.function.amway.a> ceY;
    private axy chZ;
    private DailyAmwayAdapter cia;
    private int cib;
    private boolean cic = true;
    private RecyclerView cid;
    private SwipeRefreshLayout cie;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @cka
    public static final /* synthetic */ DailyAmwayAdapter b(DailyAmwayListActivity dailyAmwayListActivity) {
        DailyAmwayAdapter dailyAmwayAdapter = dailyAmwayListActivity.cia;
        if (dailyAmwayAdapter == null) {
            bzs.nd("mAdapter");
        }
        return dailyAmwayAdapter;
    }

    @cka
    public static final /* synthetic */ SwipeRefreshLayout c(DailyAmwayListActivity dailyAmwayListActivity) {
        SwipeRefreshLayout swipeRefreshLayout = dailyAmwayListActivity.cie;
        if (swipeRefreshLayout == null) {
            bzs.nd("mRefresh");
        }
        return swipeRefreshLayout;
    }

    /* compiled from: DailyAmwayListActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0005"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$Companion;", "", "()V", "TAG", "", "information_feature_release"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return c.l.activity_daily_amway_list;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        DailyAmwayListActivity dailyAmwayListActivity = this;
        this.cia = new DailyAmwayAdapter(dailyAmwayListActivity);
        DailyAmwayAdapter dailyAmwayAdapter = this.cia;
        if (dailyAmwayAdapter == null) {
            bzs.nd("mAdapter");
        }
        dailyAmwayAdapter.b(new com.mimikko.mimikkoui.ui_toolkit_library.adapter.d());
        DailyAmwayAdapter dailyAmwayAdapter2 = this.cia;
        if (dailyAmwayAdapter2 == null) {
            bzs.nd("mAdapter");
        }
        dailyAmwayAdapter2.a((com.mimikko.mimikkoui.ui_toolkit_library.adapter.a) new com.mimikko.mimikkoui.ui_toolkit_library.adapter.e());
        DailyAmwayAdapter dailyAmwayAdapter3 = this.cia;
        if (dailyAmwayAdapter3 == null) {
            bzs.nd("mAdapter");
        }
        dailyAmwayAdapter3.a(new h());
        DailyAmwayAdapter dailyAmwayAdapter4 = this.cia;
        if (dailyAmwayAdapter4 == null) {
            bzs.nd("mAdapter");
        }
        dailyAmwayAdapter4.showLoading();
        View findViewById = findViewById(c.i.amway_list_rcv);
        bzs.f(findViewById, "findViewById(R.id.amway_list_rcv)");
        this.cid = (RecyclerView) findViewById;
        RecyclerView recyclerView = this.cid;
        if (recyclerView == null) {
            bzs.nd("mRecycleView");
        }
        DailyAmwayAdapter dailyAmwayAdapter5 = this.cia;
        if (dailyAmwayAdapter5 == null) {
            bzs.nd("mAdapter");
        }
        recyclerView.setAdapter(dailyAmwayAdapter5);
        RecyclerView recyclerView2 = this.cid;
        if (recyclerView2 == null) {
            bzs.nd("mRecycleView");
        }
        recyclerView2.setLayoutManager(new LinearLayoutManager(dailyAmwayListActivity));
        RecyclerView recyclerView3 = this.cid;
        if (recyclerView3 == null) {
            bzs.nd("mRecycleView");
        }
        recyclerView3.addItemDecoration(new bgm(bgt.dip2px(dailyAmwayListActivity, 8.0f)));
        View findViewById2 = findViewById(c.i.amway_swipe_refresh);
        bzs.f(findViewById2, "findViewById(R.id.amway_swipe_refresh)");
        this.cie = (SwipeRefreshLayout) findViewById2;
        SwipeRefreshLayout swipeRefreshLayout = this.cie;
        if (swipeRefreshLayout == null) {
            bzs.nd("mRefresh");
        }
        bja auY = bja.auY();
        bzs.f(auY, "SkinManager.getInstance()");
        swipeRefreshLayout.setColorSchemeColors(auY.getSkinThemeColor());
        RecyclerView recyclerView4 = this.cid;
        if (recyclerView4 == null) {
            bzs.nd("mRecycleView");
        }
        recyclerView4.post(new g());
    }

    /* compiled from: DailyAmwayListActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    static final class g implements Runnable {
        g() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            axz.A(DailyAmwayListActivity.this);
        }
    }

    /* compiled from: DailyAmwayListActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00042\b\u0010\b\u001a\u0004\u0018\u00010\u0002H\u0016¨\u0006\t"}, aMD = {"com/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$onInitData$1", "Lcom/mimikko/common/network/BaseObserver;", "Lcom/mimikko/mimikkoui/information_feature/function/amway/SimpleDailyAmwayModel;", "onEnd", "", "success", "", "onSuccess", "data", "information_feature_release"}, k = 1)
    public static final class b extends com.mimikko.common.network.c<com.mimikko.mimikkoui.information_feature.function.amway.a> {
        b(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(@ckb com.mimikko.mimikkoui.information_feature.function.amway.a aVar) {
            if (!DailyAmwayListActivity.this.cic) {
                DailyAmwayListActivity.b(DailyAmwayListActivity.this).clearAll();
            }
            if (aVar == null) {
                DailyAmwayListActivity.b(DailyAmwayListActivity.this).loadMoreComplete();
                DailyAmwayListActivity.b(DailyAmwayListActivity.this).auu();
                return;
            }
            if (aVar.getRows().size() == 0) {
                DailyAmwayListActivity.b(DailyAmwayListActivity.this).loadMoreEnd(true);
                return;
            }
            bgl.d(DailyAmwayListActivity.TAG, "on success data size is " + aVar.getRows().size());
            DailyAmwayListActivity.b(DailyAmwayListActivity.this).addAll(aVar.getRows());
            if (DailyAmwayListActivity.b(DailyAmwayListActivity.this).aut() == 0) {
                DailyAmwayListActivity.b(DailyAmwayListActivity.this).auv();
            }
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            if (DailyAmwayListActivity.c(DailyAmwayListActivity.this) != null) {
                DailyAmwayListActivity.c(DailyAmwayListActivity.this).setRefreshing(false);
            }
            DailyAmwayListActivity.b(DailyAmwayListActivity.this).loadMoreComplete();
            if (!z) {
                DailyAmwayListActivity.b(DailyAmwayListActivity.this).auu();
            } else {
                DailyAmwayListActivity.this.cib = DailyAmwayListActivity.b(DailyAmwayListActivity.this).aut();
            }
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        DailyAmwayListActivity dailyAmwayListActivity = this;
        Object create = com.mimikko.common.network.a.cl(dailyAmwayListActivity).create(axy.class);
        bzs.f(create, "ApiTool.getRetrofit(this…enterService::class.java)");
        this.chZ = (axy) create;
        this.ceY = new b(dailyAmwayListActivity);
        ds(false);
    }

    /* compiled from: DailyAmwayListActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000$\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\u0010\u0000\u001a\u00020\u000128\u0010\u0002\u001a4\u0012\f\u0012\n \u0005*\u0004\u0018\u00010\u00040\u0004\u0012\f\u0012\n \u0005*\u0004\u0018\u00010\u00060\u0006 \u0005*\u000f\u0012\u0002\b\u0003\u0012\u0002\b\u0003\u0018\u00010\u0003¨\u0006\u00010\u0003¨\u0006\u00012\u000e\u0010\u0007\u001a\n \u0005*\u0004\u0018\u00010\b0\b2\u0006\u0010\t\u001a\u00020\nH\n¢\u0006\u0002\b\u000b"}, aMD = {"<anonymous>", "", "adapter", "Lcom/chad/library/adapter/base/BaseQuickAdapter;", "", "kotlin.jvm.PlatformType", "Lcom/chad/library/adapter/base/BaseViewHolder;", "view", "Landroid/view/View;", "position", "", "onItemChildClick"}, k = 3)
    static final class c implements BaseQuickAdapter.OnItemChildClickListener {
        c() {
        }

        @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemChildClickListener
        public final void onItemChildClick(BaseQuickAdapter<Object, BaseViewHolder> baseQuickAdapter, View view, int i) {
            bzs.f(view, "view");
            if (view.getId() == c.i.item_amway_icon_wrapper) {
                bzs.f(baseQuickAdapter, "adapter");
                Object obj = baseQuickAdapter.getData().get(i);
                if (obj == null) {
                    throw new an("null cannot be cast to non-null type com.mimikko.mimikkoui.information_feature.function.amway.SimpleDailyAmwayModel.SimpleAmwayItem");
                }
                a.C0053a c0053a = (a.C0053a) obj;
                String nr = p.nr("\n                {\"title\":\"" + c0053a.getTitle() + "\",\"description\":\"" + c0053a.getDescription() + "\",\"pictureUrl\":\"" + c0053a.ahn() + "\",\"type\":2,\"id\":\"" + c0053a.getDayRecommendId() + "\"}\n            ");
                bgl.d(DailyAmwayListActivity.TAG, nr);
                com.mimikko.mimikkoui.information_feature.d.chQ.c(nr, DailyAmwayListActivity.this);
                return;
            }
            bzs.f(baseQuickAdapter, "adapter");
            Object obj2 = baseQuickAdapter.getData().get(i);
            if (obj2 == null) {
                throw new an("null cannot be cast to non-null type com.mimikko.mimikkoui.information_feature.function.amway.SimpleDailyAmwayModel.SimpleAmwayItem");
            }
            atr.XL().eA("/information/dailyAmwayDetail").Q(com.mimikko.mimikkoui.information_feature.b.chN, ((a.C0053a) obj2).getDayRecommendId()).cn(DailyAmwayListActivity.this);
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        DailyAmwayAdapter dailyAmwayAdapter = this.cia;
        if (dailyAmwayAdapter == null) {
            bzs.nd("mAdapter");
        }
        dailyAmwayAdapter.setOnItemChildClickListener(new c());
        DailyAmwayAdapter dailyAmwayAdapter2 = this.cia;
        if (dailyAmwayAdapter2 == null) {
            bzs.nd("mAdapter");
        }
        d dVar = new d();
        RecyclerView recyclerView = this.cid;
        if (recyclerView == null) {
            bzs.nd("mRecycleView");
        }
        dailyAmwayAdapter2.setOnLoadMoreListener(dVar, recyclerView);
        SwipeRefreshLayout swipeRefreshLayout = this.cie;
        if (swipeRefreshLayout == null) {
            bzs.nd("mRefresh");
        }
        swipeRefreshLayout.setOnRefreshListener(new e());
        DailyAmwayAdapter dailyAmwayAdapter3 = this.cia;
        if (dailyAmwayAdapter3 == null) {
            bzs.nd("mAdapter");
        }
        dailyAmwayAdapter3.a(new f());
    }

    /* compiled from: DailyAmwayListActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "onLoadMoreRequested"}, k = 3)
    static final class d implements BaseQuickAdapter.RequestLoadMoreListener {
        d() {
        }

        @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
        public final void onLoadMoreRequested() {
            DailyAmwayListActivity.this.ds(true);
        }
    }

    /* compiled from: DailyAmwayListActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", j.e}, k = 3)
    static final class e implements SwipeRefreshLayout.OnRefreshListener {
        e() {
        }

        @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
        public final void onRefresh() {
            DailyAmwayListActivity.this.ds(false);
        }
    }

    /* compiled from: DailyAmwayListActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "onRefreshed"}, k = 3)
    static final class f implements com.mimikko.mimikkoui.ui_toolkit_library.adapter.j {
        f() {
        }

        @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
        public final void onRefreshed() {
            DailyAmwayListActivity.b(DailyAmwayListActivity.this).showLoading();
            DailyAmwayListActivity.this.ds(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void ds(boolean z) {
        this.cic = z;
        if (!z) {
            this.cib = 0;
        }
        bgl.d(TAG, "refreshData startIndex is " + this.cib);
        axy axyVar = this.chZ;
        if (axyVar == null) {
            bzs.nd("mAmwayService");
        }
        Observable<com.mimikko.common.bean.d<com.mimikko.mimikkoui.information_feature.function.amway.a>> bp = axyVar.bp(this.cib, 10);
        com.mimikko.common.network.c<com.mimikko.mimikkoui.information_feature.function.amway.a> cVar = this.ceY;
        if (cVar == null) {
            bzs.nd("mObserver");
        }
        com.mimikko.common.network.a.a(bp, cVar, agL());
    }
}
