package com.mimikko.wallpaper.activity;

import android.graphics.Rect;
import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.task.b;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.wallpaper.adapters.WallpaperSpecialAdapter;
import com.mimikko.wallpaper.beans.WallpaperCategory;
import def.atr;
import def.aub;
import def.bgt;
import def.bja;
import def.bmh;
import def.bmi;
import def.bmm;
import def.ff;
import io.reactivex.disposables.CompositeDisposable;
import java.util.Collection;

@ff(path = "/wallpaper/special")
/* loaded from: classes2.dex */
public class WallpaperSpecialActivity extends BaseSkinActivity {
    public static final int dwg = 48;
    private CompositeDisposable cbp = new CompositeDisposable();
    private SwipeRefreshLayout ddP;
    private bmi dwj;
    private WallpaperSpecialAdapter dxG;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return bmh.l.common_recycleview;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        atr.XL().inject(this);
        eP(true);
        this.dwj = (bmi) com.mimikko.common.network.a.cl(this).create(bmi.class);
        this.dxG = new WallpaperSpecialAdapter(this);
        this.dxG.setLoadMoreView(new com.mimikko.wallpaper.view.a());
        this.ddP = (SwipeRefreshLayout) kf(bmh.i.swipe_refresh);
        this.ddP.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.mRecyclerView = (RecyclerView) kf(bmh.i.common_rcv);
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this, 1, false));
        this.mRecyclerView.setAdapter(this.dxG);
        this.mRecyclerView.addItemDecoration(new a(bgt.dip2px(this, 2.0f)));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.ddP.setRefreshing(true);
        this.dxG.co(this);
        this.dxG.setPreLoadNumber(2);
        ft(false);
    }

    private void ft(final boolean z) {
        com.mimikko.common.network.a.a(this.dwj.a(0, z ? this.dxG.getData().size() : 0, 48, true), new c<f<WallpaperCategory>>(this) { // from class: com.mimikko.wallpaper.activity.WallpaperSpecialActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                WallpaperSpecialActivity.this.cbp.add(XI());
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(f<WallpaperCategory> fVar) {
                if (!z) {
                    WallpaperSpecialActivity.this.dxG.clearAll();
                }
                WallpaperSpecialActivity.this.dxG.addData((Collection) fVar.getRows());
                if (WallpaperSpecialActivity.this.dxG.aut() == 0) {
                    WallpaperSpecialActivity.this.dxG.auv();
                } else if (fVar.getRows().size() < 48) {
                    WallpaperSpecialActivity.this.dxG.loadMoreEnd(true);
                } else {
                    WallpaperSpecialActivity.this.dxG.loadMoreComplete();
                }
                bmm.at(WallpaperSpecialActivity.this);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z2) {
                WallpaperSpecialActivity.this.ddP.setRefreshing(false);
                if (z2) {
                    return;
                }
                if (WallpaperSpecialActivity.this.dxG.aut() > 0) {
                    WallpaperSpecialActivity.this.dxG.loadMoreFail();
                } else {
                    WallpaperSpecialActivity.this.dxG.auu();
                }
            }
        });
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.dxG.a(new j() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSpecialActivity$OByjKe7eQp4QDYhxS1x_EiIGl7o
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                WallpaperSpecialActivity.this.aDf();
            }
        });
        this.dxG.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSpecialActivity$ptVV40dORfLEdIB2XMucJProZz4
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                WallpaperSpecialActivity.this.j(baseQuickAdapter, view, i);
            }
        });
        this.ddP.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSpecialActivity$II07KxAk4dJRPx4-c9KzzZ0pdYk
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                WallpaperSpecialActivity.this.axk();
            }
        });
        this.dxG.setOnLoadMoreListener(new BaseQuickAdapter.RequestLoadMoreListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSpecialActivity$YDOgkj4_R95niqY1poRbRo_Jrgk
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
            public final void onLoadMoreRequested() {
                WallpaperSpecialActivity.this.aAr();
            }
        }, this.mRecyclerView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aDf() {
        ft(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        WallpaperCategory wallpaperCategory = (WallpaperCategory) baseQuickAdapter.getData().get(i);
        atr.XL().eA("/wallpaper/list").Q("cid", wallpaperCategory.getId()).Q("cname", wallpaperCategory.getName()).Q(aub.bOS, wallpaperCategory.getUrl()).Q("ctype", WallpaperListActivity.dwt).cn(getContext());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void axk() {
        ft(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aAr() {
        ft(true);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (b.asG().fJ(this)) {
            return;
        }
        super.onBackPressed();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.cbp.clear();
    }

    private class a extends RecyclerView.ItemDecoration {
        private int cqo;

        public a(int i) {
            this.cqo = i;
        }

        @Override // android.support.v7.widget.RecyclerView.ItemDecoration
        public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
            rect.set(this.cqo, this.cqo, this.cqo, this.cqo);
        }
    }
}
