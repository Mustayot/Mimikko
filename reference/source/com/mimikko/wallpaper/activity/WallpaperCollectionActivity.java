package com.mimikko.wallpaper.activity;

import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.bean.d;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.a;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.wallpaper.adapters.WallpaperCollectionAdapter;
import com.mimikko.wallpaper.beans.WallpaperCategory;
import com.mimikko.wallpaper.beans.WallpaperCollection;
import def.atr;
import def.aub;
import def.bja;
import def.bmh;
import def.bmi;
import def.bmk;
import def.fc;
import def.ff;
import io.reactivex.Observable;
import io.reactivex.disposables.CompositeDisposable;
import java.util.Collection;

@ff(path = "/wallpaper/collections")
/* loaded from: classes2.dex */
public class WallpaperCollectionActivity extends BaseSkinActivity {
    private static final int dwg = 48;
    public static final int dwh = 2;
    private CompositeDisposable cbp = new CompositeDisposable();
    private SwipeRefreshLayout ddP;
    private bmi dwj;
    private WallpaperCollectionAdapter dwm;

    @fc
    public WallpaperCategory dwn;
    private RecyclerView mRecyclerView;
    Observable<d<f<WallpaperCollection>>> observable;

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
        atr.XL().inject(this);
        eP(true);
        if (this.dwn != null) {
            setTitle(this.dwn.getName());
        }
        this.ddP = (SwipeRefreshLayout) kf(bmh.i.swipe_refresh);
        this.ddP.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.dwj = (bmi) a.cl(this).create(bmi.class);
        this.dwm = new WallpaperCollectionAdapter(this);
        this.dwm.setLoadMoreView(new com.mimikko.wallpaper.view.a());
        this.dwm.setEnableLoadMore(true);
        this.mRecyclerView = (RecyclerView) kf(bmh.i.common_rcv);
        this.mRecyclerView.setLayoutManager(new GridLayoutManager(this, 2));
        this.mRecyclerView.setAdapter(this.dwm);
        this.mRecyclerView.addItemDecoration(new bmk(getResources().getDimensionPixelOffset(bmh.g.wallpaper_category_item_space)));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.ddP.setRefreshing(true);
        this.dwm.setPreLoadNumber(4);
        this.dwm.co(this);
        ft(false);
    }

    private void ft(final boolean z) {
        int size = z ? this.dwm.getData().size() : 0;
        if (this.dwn == null || this.dwn.getId() == null) {
            this.observable = this.dwj.w(0, size, 48);
        } else if (this.dwn != null) {
            this.observable = this.dwj.h(this.dwn.getId(), 0, size, 48);
        }
        if (this.observable == null) {
            this.ddP.setRefreshing(false);
        } else {
            a.a(this.observable, new c<f<WallpaperCollection>>(this) { // from class: com.mimikko.wallpaper.activity.WallpaperCollectionActivity.1
                @Override // com.mimikko.common.network.c
                public void onStart() {
                    WallpaperCollectionActivity.this.cbp.add(XI());
                }

                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(f<WallpaperCollection> fVar) {
                    if (!z) {
                        WallpaperCollectionActivity.this.dwm.clearAll();
                    }
                    WallpaperCollectionActivity.this.dwm.addData((Collection) fVar.getRows());
                    if (WallpaperCollectionActivity.this.dwm.aut() == 0) {
                        WallpaperCollectionActivity.this.dwm.auv();
                    } else if (fVar.getRows().size() < 48) {
                        WallpaperCollectionActivity.this.dwm.loadMoreEnd(true);
                    } else {
                        WallpaperCollectionActivity.this.dwm.loadMoreComplete();
                    }
                }

                @Override // com.mimikko.common.network.c
                public void cE(boolean z2) {
                    WallpaperCollectionActivity.this.ddP.setRefreshing(false);
                    if (z2) {
                        return;
                    }
                    if (WallpaperCollectionActivity.this.dwm.aut() > 0) {
                        WallpaperCollectionActivity.this.dwm.loadMoreFail();
                    } else {
                        WallpaperCollectionActivity.this.dwm.auu();
                    }
                }
            });
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.dwm.a(new j() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperCollectionActivity$LA7c10lBv07iIiLFO1whWDl-RBU
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                WallpaperCollectionActivity.this.aDf();
            }
        });
        this.dwm.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperCollectionActivity$uOCLTcZVJF7bLNVo9nDpIx8BmDg
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                WallpaperCollectionActivity.this.j(baseQuickAdapter, view, i);
            }
        });
        this.ddP.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperCollectionActivity$329sfOgGRf_Z7NtGIR0OxZhOahM
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                WallpaperCollectionActivity.this.axk();
            }
        });
        this.dwm.setOnLoadMoreListener(new BaseQuickAdapter.RequestLoadMoreListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperCollectionActivity$GCXZm4sCki0H_TfscYMfpyKszvI
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
            public final void onLoadMoreRequested() {
                WallpaperCollectionActivity.this.aAr();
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
        WallpaperCollection wallpaperCollection = (WallpaperCollection) baseQuickAdapter.getData().get(i);
        atr.XL().eA("/wallpaper/list").Q("cid", wallpaperCollection.getId()).Q("cname", wallpaperCollection.getName()).Q(aub.bOS, wallpaperCollection.getUrl()).Q("ctype", WallpaperListActivity.dws).cn(getContext());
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
