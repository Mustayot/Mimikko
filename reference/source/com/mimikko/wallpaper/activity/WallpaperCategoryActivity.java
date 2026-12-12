package com.mimikko.wallpaper.activity;

import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.a;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.wallpaper.adapters.WallpaperCategoryAdapter;
import com.mimikko.wallpaper.beans.WallpaperCategory;
import def.atr;
import def.bja;
import def.bmh;
import def.bmi;
import def.bmk;
import def.ff;
import io.reactivex.disposables.CompositeDisposable;
import java.util.Collection;

@ff(path = "/wallpaper/categories")
/* loaded from: classes2.dex */
public class WallpaperCategoryActivity extends BaseSkinActivity {
    public static final int dwg = 40;
    public static final int dwh = 2;
    private CompositeDisposable cbp = new CompositeDisposable();
    private SwipeRefreshLayout ddP;
    private WallpaperCategoryAdapter dwi;
    private bmi dwj;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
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

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        this.ddP = (SwipeRefreshLayout) kf(bmh.i.swipe_refresh);
        this.ddP.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.dwj = (bmi) a.cl(this).create(bmi.class);
        this.dwi = new WallpaperCategoryAdapter(this);
        this.dwi.setLoadMoreView(new com.mimikko.wallpaper.view.a());
        this.mRecyclerView = (RecyclerView) kf(bmh.i.common_rcv);
        this.mRecyclerView.setLayoutManager(new GridLayoutManager(this, 2));
        this.mRecyclerView.setAdapter(this.dwi);
        this.mRecyclerView.addItemDecoration(new bmk(getResources().getDimensionPixelOffset(bmh.g.wallpaper_category_item_space)));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.ddP.setRefreshing(true);
        this.dwi.co(this);
        this.dwi.setPreLoadNumber(4);
        ft(false);
    }

    private void ft(final boolean z) {
        a.a(this.dwj.a(0, z ? this.dwi.getData().size() : 0, 40, false), new c<f<WallpaperCategory>>(this) { // from class: com.mimikko.wallpaper.activity.WallpaperCategoryActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                WallpaperCategoryActivity.this.cbp.add(XI());
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(f<WallpaperCategory> fVar) {
                if (!z) {
                    WallpaperCategoryActivity.this.dwi.clearAll();
                }
                WallpaperCategoryActivity.this.dwi.addData((Collection) fVar.getRows());
                if (WallpaperCategoryActivity.this.dwi.aut() == 0) {
                    WallpaperCategoryActivity.this.dwi.auv();
                } else if (fVar.getRows().size() < 40) {
                    WallpaperCategoryActivity.this.dwi.loadMoreEnd(true);
                } else {
                    WallpaperCategoryActivity.this.dwi.loadMoreComplete();
                }
            }

            @Override // com.mimikko.common.network.c, io.reactivex.Observer
            public void onError(Throwable th) {
                super.onError(th);
                WallpaperCategoryActivity.this.dwi.clearAll();
                WallpaperCategoryActivity.this.dwi.auu();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z2) {
                WallpaperCategoryActivity.this.ddP.setRefreshing(false);
                if (z2) {
                    return;
                }
                if (WallpaperCategoryActivity.this.dwi.aut() > 0) {
                    WallpaperCategoryActivity.this.dwi.loadMoreFail();
                } else {
                    WallpaperCategoryActivity.this.dwi.auu();
                }
            }
        });
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.dwi.a(new j() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperCategoryActivity$u_Y_lKC4UDd71ZweJit-een-5zQ
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                WallpaperCategoryActivity.this.aDf();
            }
        });
        this.dwi.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperCategoryActivity$_WbpnOyxK-Rsbv30fv6c9FVIZ1g
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                WallpaperCategoryActivity.this.j(baseQuickAdapter, view, i);
            }
        });
        this.ddP.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperCategoryActivity$4NVENsCQYtHL8pSPap-vz2G6orc
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                WallpaperCategoryActivity.this.axk();
            }
        });
        this.dwi.setOnLoadMoreListener(new BaseQuickAdapter.RequestLoadMoreListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperCategoryActivity$MYa83LBy2Zq8ULe2JvB8mJh-XUw
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
            public final void onLoadMoreRequested() {
                WallpaperCategoryActivity.this.aAr();
            }
        }, this.mRecyclerView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aDf() {
        this.ddP.setRefreshing(true);
        ft(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        atr.XL().eA("/wallpaper/collections").c(WallpaperListActivity.dwt, (WallpaperCategory) baseQuickAdapter.getData().get(i)).cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void axk() {
        ft(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aAr() {
        ft(true);
    }
}
