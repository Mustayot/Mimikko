package com.mimikko.wallpaper.activity;

import android.annotation.SuppressLint;
import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.bean.ShareInfo;
import com.mimikko.common.bean.d;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.a;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.wallpaper.adapters.WallpaperListAdapter;
import com.mimikko.wallpaper.beans.Wallpaper;
import def.atg;
import def.atr;
import def.aub;
import def.bgw;
import def.bja;
import def.bmh;
import def.bmi;
import def.bmk;
import def.fc;
import def.ff;
import io.reactivex.Observable;
import io.reactivex.disposables.CompositeDisposable;
import java.util.ArrayList;
import java.util.Collection;

@ff(path = "/wallpaper/list")
/* loaded from: classes2.dex */
public class WallpaperListActivity extends BaseSkinActivity {
    public static final int dwh = 3;
    public static final String dws = "collection";
    public static final String dwt = "category";

    @fc(name = aub.bOS)
    String cover;
    private SwipeRefreshLayout ddP;
    private bmi dwj;

    @fc(name = "cid")
    String dwp;

    @fc(name = "cname")
    String dwq;

    @fc(name = "ctype")
    String dwr;

    @SuppressLint({"StaticFieldLeak"})
    private WallpaperListAdapter dwv;
    private RecyclerView mRecyclerView;
    private Observable<d<f<Wallpaper>>> observable;
    private final int dwu = atg.bIG;
    private final int COUNT = 48;
    private CompositeDisposable cbp = new CompositeDisposable();

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        atr.XL().inject(this);
        eP(true);
        setTitle(this.dwq);
        this.mRecyclerView = (RecyclerView) kf(bmh.i.common_rcv);
        this.ddP = (SwipeRefreshLayout) kf(bmh.i.swipe_refresh);
        this.ddP.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.mRecyclerView.setLayoutManager(new GridLayoutManager(getContext(), 3));
        bmk bmkVar = new bmk(getResources().getDimensionPixelOffset(bmh.g.wallpaper_list_item_space));
        bmkVar.fI(false);
        this.mRecyclerView.addItemDecoration(bmkVar);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dwj = (bmi) a.cl(this).create(bmi.class);
        this.dwv = new WallpaperListAdapter(this);
        this.ddP.setRefreshing(true);
        this.dwv.co(this);
        this.dwv.setPreLoadNumber(9);
        ft(false);
        this.mRecyclerView.setAdapter(this.dwv);
    }

    private void ft(final boolean z) {
        int size = z ? this.dwv.getData().size() : 0;
        if (dws.equals(this.dwr)) {
            this.observable = this.dwj.f(this.dwp, 0, size, 48);
        } else {
            this.observable = this.dwj.g(this.dwp, 0, size, 48);
        }
        a.a(this.observable, new c<f<Wallpaper>>(this) { // from class: com.mimikko.wallpaper.activity.WallpaperListActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                WallpaperListActivity.this.cbp.add(XI());
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(f<Wallpaper> fVar) {
                if (!z) {
                    WallpaperListActivity.this.dwv.clearAll();
                }
                WallpaperListActivity.this.dwv.addData((Collection) fVar.getRows());
                if (WallpaperListActivity.this.dwv.aut() == 0) {
                    WallpaperListActivity.this.dwv.auv();
                } else if (fVar.getRows().size() < 48) {
                    WallpaperListActivity.this.dwv.loadMoreEnd(true);
                } else {
                    WallpaperListActivity.this.dwv.loadMoreComplete();
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z2) {
                WallpaperListActivity.this.ddP.setRefreshing(false);
                if (z2) {
                    return;
                }
                if (WallpaperListActivity.this.dwv.aut() > 0) {
                    WallpaperListActivity.this.dwv.loadMoreFail();
                } else {
                    WallpaperListActivity.this.dwv.auu();
                }
            }
        });
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.dwv.a(new j() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperListActivity$GEjR74Vg7sEdb5mSd_mCN8T4aDo
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                WallpaperListActivity.this.aDf();
            }
        });
        c(bmh.h.ic_action_bar_share, new View.OnClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperListActivity$LGQbv0zPsbL2upkpyid62s1L9Gs
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WallpaperListActivity.this.aL(view);
            }
        });
        this.dwv.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperListActivity$dPBr2poXAvtu1frW7H7a6wSVQbA
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                WallpaperListActivity.this.o(baseQuickAdapter, view, i);
            }
        });
        this.dwv.setLoadMoreView(new com.mimikko.wallpaper.view.a());
        this.dwv.setOnLoadMoreListener(new BaseQuickAdapter.RequestLoadMoreListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperListActivity$niPHg9w_Juq_IRBQU3yVWRpFRUo
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
            public final void onLoadMoreRequested() {
                WallpaperListActivity.this.aAr();
            }
        }, this.mRecyclerView);
        this.ddP.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperListActivity$Zb1agYE-BRVAXTSikhqbrC7E4cU
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                WallpaperListActivity.this.aDg();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aDf() {
        this.ddP.setRefreshing(true);
        ft(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        ShareInfo shareInfo = new ShareInfo();
        shareInfo.ev(this.cover);
        shareInfo.setTitle("来自兽耳桌面的壁纸专辑");
        shareInfo.setDescription(this.dwq);
        shareInfo.ew("https://www.mimikko.cn/wallpaper/list?cid=" + this.dwp + "&cname=" + bgw.il(this.dwq) + "&ctype=" + this.dwr + "&cover=" + this.cover);
        atr.XL().eA("/share/main").c("shareInfo", shareInfo).o(this, atg.bIG);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void o(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        atr.XL().eA("/wallpaper/picker").p("position", i).g("data_list", new ArrayList<>(this.dwv.getData())).cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aAr() {
        ft(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aDg() {
        ft(false);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return bmh.l.common_recycleview;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.cbp.clear();
    }
}
