package com.mimikko.wallpaper.activity;

import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.ErrorCode;
import com.mimikko.common.network.a;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.g;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.wallpaper.adapters.WallpaperCollectionAdapter;
import com.mimikko.wallpaper.beans.WallpaperCollection;
import def.atr;
import def.aub;
import def.bgl;
import def.bja;
import def.bmh;
import def.bmi;
import def.bmk;
import def.fc;
import def.ff;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;

@ff(path = "/wallpaper/searchresult")
/* loaded from: classes2.dex */
public class WallpaperSearchResultActivity extends BaseSkinActivity {
    private static final String TAG = "WallpaperSearchResultAc";
    public static final int dwg = 48;
    private SwipeRefreshLayout ddP;
    private WallpaperCollectionAdapter dxi;
    private bmi dxj;
    private List<String> dxk = new ArrayList();

    @fc
    String dxl;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return bmh.l.common_recycleview;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        atr.XL().inject(this);
        eP(true);
        this.dxj = (bmi) a.cl(this).create(bmi.class);
        this.dxi = new WallpaperCollectionAdapter(this);
        this.dxi.setLoadMoreView(new com.mimikko.wallpaper.view.a());
        this.dxi.b(new g());
        this.ddP = (SwipeRefreshLayout) kf(bmh.i.swipe_refresh);
        this.ddP.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.mRecyclerView = (RecyclerView) kf(bmh.i.common_rcv);
        this.mRecyclerView.setLayoutManager(new GridLayoutManager(this, 2));
        this.mRecyclerView.addItemDecoration(new bmk(getResources().getDimensionPixelOffset(bmh.g.wallpaper_category_item_space)));
        this.mRecyclerView.setAdapter(this.dxi);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dxk.clear();
        if (this.dxl != null) {
            this.dxk.addAll(Arrays.asList(this.dxl.split("\\s+")));
            bgl.d(TAG, "onInitData: mSearchKeys=" + this.dxk);
        }
        this.ddP.setRefreshing(true);
        this.dxi.co(this);
        this.dxi.setPreLoadNumber(4);
        ft(false);
    }

    private void ft(final boolean z) {
        a.a(this.dxj.a(this.dxk, 0, z ? this.dxi.getData().size() : 0, 48), new c<f<WallpaperCollection>>() { // from class: com.mimikko.wallpaper.activity.WallpaperSearchResultActivity.1
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(f<WallpaperCollection> fVar) {
                if (!z) {
                    WallpaperSearchResultActivity.this.dxi.clearAll();
                }
                WallpaperSearchResultActivity.this.dxi.addData((Collection) fVar.getRows());
                if (WallpaperSearchResultActivity.this.dxi.aut() == 0) {
                    WallpaperSearchResultActivity.this.dxi.auv();
                } else if (fVar.getRows().size() < 48) {
                    WallpaperSearchResultActivity.this.dxi.loadMoreEnd(true);
                } else {
                    WallpaperSearchResultActivity.this.dxi.loadMoreComplete();
                }
            }

            @Override // com.mimikko.common.network.c
            public void a(boolean z2, ErrorCode.Error error) {
                super.a(z2, error);
                WallpaperSearchResultActivity.this.ddP.setRefreshing(false);
                if (z2) {
                    return;
                }
                if (error == null || error.getCode() != ErrorCode.Error.GET_EMPTY_WALLPAPER.getCode()) {
                    if (WallpaperSearchResultActivity.this.dxi.aut() > 0) {
                        WallpaperSearchResultActivity.this.dxi.loadMoreFail();
                        return;
                    } else {
                        WallpaperSearchResultActivity.this.dxi.auu();
                        return;
                    }
                }
                WallpaperSearchResultActivity.this.dxi.auv();
            }
        }, agL());
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.dxi.a(new j() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchResultActivity$Mxvbuqq3LdTouKRmYNyhR8HDpW4
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                WallpaperSearchResultActivity.this.aDf();
            }
        });
        this.dxi.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchResultActivity$QzcuX5SQEPDARotZaZubJdIR06E
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                WallpaperSearchResultActivity.this.j(baseQuickAdapter, view, i);
            }
        });
        this.ddP.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchResultActivity$pxR4tHzRA_sNTvRCj0UHouWQdbY
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                WallpaperSearchResultActivity.this.axk();
            }
        });
        this.dxi.setOnLoadMoreListener(new BaseQuickAdapter.RequestLoadMoreListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchResultActivity$0tkg_11jRSsL21XpwxSYWRD6Xyw
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
            public final void onLoadMoreRequested() {
                WallpaperSearchResultActivity.this.aAr();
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
