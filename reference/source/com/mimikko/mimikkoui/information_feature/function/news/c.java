package com.mimikko.mimikkoui.information_feature.function.news;

import android.content.Context;
import android.os.Bundle;
import android.support.v4.app.FragmentActivity;
import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.information_feature.beans.NewsModel;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.trello.rxlifecycle2.android.FragmentEvent;
import def.atr;
import def.axy;
import def.aya;
import def.bgl;
import def.bgm;
import def.bgt;
import def.bja;
import def.bjq;
import def.bxc;
import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import java.util.ArrayList;
import java.util.List;
import kotlin.an;
import kotlin.s;

/* compiled from: SelectedNewsFragment.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u0000 %2\u00020\u0001:\u0002%&B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0014\u001a\u00020\u0015H\u0016J\b\u0010\u0016\u001a\u00020\u0004H\u0014J\b\u0010\u0017\u001a\u00020\u0015H\u0002J\u0012\u0010\u0018\u001a\u00020\u00152\b\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0016J\u0012\u0010\u001b\u001a\u00020\u00152\b\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0016J\b\u0010\u001e\u001a\u00020\u0015H\u0016J\u001a\u0010\u001f\u001a\u00020\u00152\u0006\u0010 \u001a\u00020!2\b\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0014J\u0012\u0010\"\u001a\u00020\u00152\b\b\u0002\u0010#\u001a\u00020\u0006H\u0002J\b\u0010$\u001a\u00020\u0015H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\b\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00020\f0\u000bX\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006'"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment;", "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/fragments/RxBasePageFragment;", "()V", "mCount", "", "mIsFirstCreated", "", "mIsLoadMore", "mListener", "Lcom/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment$SelectedNewsFragmentListener;", "mNewsAdapter", "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;", "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;", "mNewsCenterService", "Lcom/mimikko/mimikkoui/information_feature/network/NewsCenterService;", "mRecyclerView", "Landroid/support/v7/widget/RecyclerView;", "mRefresh", "Landroid/support/v4/widget/SwipeRefreshLayout;", "mStartIndex", "fetchData", "", "getLayoutId", "initAdapter", "onAttach", com.umeng.analytics.pro.b.M, "Landroid/content/Context;", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onDetach", "onViewInitiated", "view", "Landroid/view/View;", "refreshData", "isLoadMore", "showTasks", "Companion", "SelectedNewsFragmentListener", "information_feature_release"}, k = 1)
/* loaded from: classes2.dex */
public final class c extends bjq {
    private static final String TAG = "SelectedNewsFargment";
    public static final a cja = new a(null);
    private axy ciK;
    private BaseRecyclerAdapter<NewsModel.NewsItemModel> ciL;
    private boolean ciY;
    private b ciZ;
    private int cib;
    private SwipeRefreshLayout cie;
    private RecyclerView mRecyclerView;
    private boolean cic = true;
    private int mCount = 10;

    /* compiled from: SelectedNewsFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&¨\u0006\u0004"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment$SelectedNewsFragmentListener;", "", "disableAllNewsFragmentsButton", "", "information_feature_release"}, k = 1)
    public interface b {
        void ahE();
    }

    @bxc
    @cka
    public static final c ahH() {
        return cja.ahH();
    }

    @cka
    public static final /* synthetic */ BaseRecyclerAdapter a(c cVar) {
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter = cVar.ciL;
        if (baseRecyclerAdapter == null) {
            bzs.nd("mNewsAdapter");
        }
        return baseRecyclerAdapter;
    }

    @cka
    public static final /* synthetic */ SwipeRefreshLayout c(c cVar) {
        SwipeRefreshLayout swipeRefreshLayout = cVar.cie;
        if (swipeRefreshLayout == null) {
            bzs.nd("mRefresh");
        }
        return swipeRefreshLayout;
    }

    @Override // def.bfw
    public void ahz() {
        bgl.d(TAG, " SelectedNewsFragment fetchData has been invoked ");
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter = this.ciL;
        if (baseRecyclerAdapter == null) {
            bzs.nd("mNewsAdapter");
        }
        baseRecyclerAdapter.showLoading();
        ds(false);
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return c.l.fragment_selected_news;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // def.bjq, def.bfv, android.support.v4.app.Fragment
    public void onAttach(@ckb Context context) {
        super.onAttach(context);
        if (context instanceof b) {
            this.ciZ = (b) context;
            return;
        }
        throw new RuntimeException(String.valueOf(context) + " must implement SelectedNewsFragmentListener");
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onCreate(@ckb Bundle bundle) {
        b bVar;
        super.onCreate(bundle);
        ahD();
        if (aya.ahQ() && (bVar = this.ciZ) != null) {
            bVar.ahE();
        }
        this.ciY = true;
    }

    private final void ahD() {
        this.ciL = new NewsSpecialAdapter();
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter = this.ciL;
        if (baseRecyclerAdapter == null) {
            bzs.nd("mNewsAdapter");
        }
        baseRecyclerAdapter.b(new com.mimikko.mimikkoui.ui_toolkit_library.adapter.d());
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter2 = this.ciL;
        if (baseRecyclerAdapter2 == null) {
            bzs.nd("mNewsAdapter");
        }
        baseRecyclerAdapter2.a((com.mimikko.mimikkoui.ui_toolkit_library.adapter.a) new com.mimikko.mimikkoui.ui_toolkit_library.adapter.e());
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter3 = this.ciL;
        if (baseRecyclerAdapter3 == null) {
            bzs.nd("mNewsAdapter");
        }
        baseRecyclerAdapter3.a(new com.mimikko.mimikkoui.ui_toolkit_library.adapter.h());
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter4 = this.ciL;
        if (baseRecyclerAdapter4 == null) {
            bzs.nd("mNewsAdapter");
        }
        baseRecyclerAdapter4.setOnItemClickListener(new C0057c());
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter5 = this.ciL;
        if (baseRecyclerAdapter5 == null) {
            bzs.nd("mNewsAdapter");
        }
        baseRecyclerAdapter5.a(new d());
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter6 = this.ciL;
        if (baseRecyclerAdapter6 == null) {
            bzs.nd("mNewsAdapter");
        }
        baseRecyclerAdapter6.co(getContext());
    }

    /* compiled from: SelectedNewsFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000$\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\u0010\u0000\u001a\u00020\u000128\u0010\u0002\u001a4\u0012\f\u0012\n \u0005*\u0004\u0018\u00010\u00040\u0004\u0012\f\u0012\n \u0005*\u0004\u0018\u00010\u00060\u0006 \u0005*\u000f\u0012\u0002\b\u0003\u0012\u0002\b\u0003\u0018\u00010\u0003¨\u0006\u00010\u0003¨\u0006\u00012\u000e\u0010\u0007\u001a\n \u0005*\u0004\u0018\u00010\b0\b2\u0006\u0010\t\u001a\u00020\nH\n¢\u0006\u0002\b\u000b"}, aMD = {"<anonymous>", "", "adapter", "Lcom/chad/library/adapter/base/BaseQuickAdapter;", "", "kotlin.jvm.PlatformType", "Lcom/chad/library/adapter/base/BaseViewHolder;", "view", "Landroid/view/View;", "position", "", "onItemClick"}, k = 3)
    /* renamed from: com.mimikko.mimikkoui.information_feature.function.news.c$c, reason: collision with other inner class name */
    static final class C0057c implements BaseQuickAdapter.OnItemClickListener {
        C0057c() {
        }

        @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
        public final void onItemClick(BaseQuickAdapter<Object, BaseViewHolder> baseQuickAdapter, View view, int i) {
            c cVar = c.this;
            Object item = baseQuickAdapter.getItem(i);
            if (item == null) {
                throw new an("null cannot be cast to non-null type com.mimikko.mimikkoui.information_feature.beans.NewsModel.NewsItemModel");
            }
            atr.XL().eA("/information/detail").Q(com.mimikko.mimikkoui.information_feature.b.chO, ((NewsModel.NewsItemModel) item).getNewsId()).cn(cVar.getContext());
        }
    }

    /* compiled from: SelectedNewsFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "onRefreshed"}, k = 3)
    static final class d implements j {
        d() {
        }

        @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
        public final void onRefreshed() {
            c.a(c.this).showLoading();
            c.this.ds(false);
        }
    }

    @Override // def.bfw
    protected void a(@cka View view, @ckb Bundle bundle) {
        bzs.j(view, "view");
        super.a(view, bundle);
        View findViewById = view.findViewById(c.i.news_recycle_view);
        bzs.f(findViewById, "view.findViewById<Recycl…>(R.id.news_recycle_view)");
        this.mRecyclerView = (RecyclerView) findViewById;
        View findViewById2 = view.findViewById(c.i.news_swipe_refresh);
        bzs.f(findViewById2, "view.findViewById<SwipeR…(R.id.news_swipe_refresh)");
        this.cie = (SwipeRefreshLayout) findViewById2;
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter = this.ciL;
        if (baseRecyclerAdapter == null) {
            bzs.nd("mNewsAdapter");
        }
        e eVar = new e();
        RecyclerView recyclerView = this.mRecyclerView;
        if (recyclerView == null) {
            bzs.nd("mRecyclerView");
        }
        baseRecyclerAdapter.setOnLoadMoreListener(eVar, recyclerView);
        SwipeRefreshLayout swipeRefreshLayout = this.cie;
        if (swipeRefreshLayout == null) {
            bzs.nd("mRefresh");
        }
        bja auY = bja.auY();
        bzs.f(auY, "SkinManager.getInstance()");
        swipeRefreshLayout.setColorSchemeColors(auY.getSkinThemeColor());
        SwipeRefreshLayout swipeRefreshLayout2 = this.cie;
        if (swipeRefreshLayout2 == null) {
            bzs.nd("mRefresh");
        }
        swipeRefreshLayout2.setOnRefreshListener(new f());
        RecyclerView recyclerView2 = this.mRecyclerView;
        if (recyclerView2 == null) {
            bzs.nd("mRecyclerView");
        }
        BaseRecyclerAdapter<NewsModel.NewsItemModel> baseRecyclerAdapter2 = this.ciL;
        if (baseRecyclerAdapter2 == null) {
            bzs.nd("mNewsAdapter");
        }
        recyclerView2.setAdapter(baseRecyclerAdapter2);
        RecyclerView recyclerView3 = this.mRecyclerView;
        if (recyclerView3 == null) {
            bzs.nd("mRecyclerView");
        }
        recyclerView3.setLayoutManager(new LinearLayoutManager(getContext()));
        RecyclerView recyclerView4 = this.mRecyclerView;
        if (recyclerView4 == null) {
            bzs.nd("mRecyclerView");
        }
        recyclerView4.addItemDecoration(new bgm(0, bgt.dip2px(getContext(), 5.0f), true, false));
        this.ciK = (axy) com.mimikko.common.network.a.cl(getContext()).create(axy.class);
    }

    /* compiled from: SelectedNewsFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "onLoadMoreRequested"}, k = 3)
    static final class e implements BaseQuickAdapter.RequestLoadMoreListener {
        e() {
        }

        @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
        public final void onLoadMoreRequested() {
            c.this.ds(true);
        }
    }

    /* compiled from: SelectedNewsFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", com.alipay.sdk.widget.j.e}, k = 3)
    static final class f implements SwipeRefreshLayout.OnRefreshListener {
        f() {
        }

        @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
        public final void onRefresh() {
            c.this.ds(false);
        }
    }

    @Override // def.bjq, android.support.v4.app.Fragment
    public void onDetach() {
        super.onDetach();
        this.ciZ = (b) null;
    }

    /* compiled from: SelectedNewsFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    static final class h implements Runnable {
        h() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            bgl.d(c.TAG, "postDelayed...");
            if (c.this.getActivity() != null) {
                FragmentActivity activity = c.this.getActivity();
                if (activity == null) {
                    bzs.aPe();
                }
                aya.a(activity, c.this);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void ahG() {
        View view = getView();
        if (view != null) {
            view.post(new h());
        }
    }

    static /* synthetic */ void a(c cVar, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        cVar.ds(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void ds(boolean z) {
        this.cic = z;
        if (!z) {
            this.cib = 0;
        }
        axy axyVar = this.ciK;
        com.mimikko.common.network.a.a(axyVar != null ? axyVar.a("", this.cib, this.mCount, true) : null, new g(getContext()), az(FragmentEvent.DESTROY));
    }

    /* compiled from: SelectedNewsFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00042\b\u0010\b\u001a\u0004\u0018\u00010\u0002H\u0016¨\u0006\t"}, aMD = {"com/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment$refreshData$1", "Lcom/mimikko/common/network/BaseObserver;", "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;", "onEnd", "", "success", "", "onSuccess", "data", "information_feature_release"}, k = 1)
    public static final class g extends com.mimikko.common.network.c<NewsModel> {
        g(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(@ckb NewsModel newsModel) {
            if (!c.this.cic) {
                c.a(c.this).clearAll();
            }
            List<NewsModel.NewsItemModel> rows = newsModel != null ? newsModel.getRows() : null;
            if (rows == null) {
                bzs.aPe();
            }
            if (rows.isEmpty()) {
                c.a(c.this).loadMoreEnd(true);
                return;
            }
            StringBuilder sb = new StringBuilder();
            sb.append("on success data size is ");
            List<NewsModel.NewsItemModel> rows2 = newsModel.getRows();
            if (rows2 == null) {
                bzs.aPe();
            }
            sb.append(rows2.size());
            sb.append(", ");
            List<NewsModel.NewsItemModel> rows3 = newsModel.getRows();
            if (rows3 == null) {
                bzs.aPe();
            }
            sb.append(rows3.get(0).getTitle());
            bgl.d(c.TAG, sb.toString());
            c.a(c.this).addAll(new ArrayList(newsModel.getRows()));
            if (c.a(c.this).aut() == 0) {
                c.a(c.this).auv();
            }
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            if (c.c(c.this) != null) {
                c.c(c.this).setRefreshing(false);
            }
            c.a(c.this).loadMoreComplete();
            if (!z) {
                c.a(c.this).auu();
                return;
            }
            c.this.cib = c.a(c.this).aut();
            bgl.d(c.TAG, "onEnd mStartIndex = " + c.this.cib + ' ');
            if (c.this.ciY) {
                c.this.ahG();
            }
            c.this.ciY = false;
        }
    }

    /* compiled from: SelectedNewsFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\b\u0010\u0005\u001a\u00020\u0006H\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0007"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment$Companion;", "", "()V", "TAG", "", "newSelectedInstance", "Lcom/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment;", "information_feature_release"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @bxc
        @cka
        public final c ahH() {
            return new c();
        }
    }
}
