package com.mimikko.user.function.feedback.list;

import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.DefaultItemAnimator;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.user.b;
import com.mimikko.user.c;
import def.atr;
import def.bgl;
import def.bgm;
import def.bht;
import def.bja;
import def.blo;
import def.ff;
import java.util.ArrayList;
import java.util.List;

@ff(path = c.dlu)
/* loaded from: classes2.dex */
public class FeedbackListActivity extends BaseSkinActivity {
    private static final String TAG = "FeedbackListActivity";
    private SwipeRefreshLayout ddP;
    private blo dmn;
    private FeedbackListAdapter doY;
    private RecyclerView mRecyclerView;
    private final int doW = 10;
    private int doX = 0;
    private int page = 0;
    private List<a> doZ = new ArrayList();
    private boolean dpa = false;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_feedback_list;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.mRecyclerView = (RecyclerView) findViewById(b.i.rlv_feedback_list);
        this.ddP = (SwipeRefreshLayout) findViewById(b.i.feedback_list_layout_refresh);
        this.ddP.setColorSchemeColors(bja.auY().getSkinThemeColor());
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dmn = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
        this.mRecyclerView.setHasFixedSize(true);
        int dimensionPixelOffset = getResources().getDimensionPixelOffset(b.g.common_padding);
        this.mRecyclerView.addItemDecoration(new bgm(dimensionPixelOffset, dimensionPixelOffset, true, false));
        this.mRecyclerView.setItemAnimator(new DefaultItemAnimator());
        this.doY = new FeedbackListAdapter(this.doZ);
        this.doY.a(new j() { // from class: com.mimikko.user.function.feedback.list.-$$Lambda$FeedbackListActivity$X0g9EFbmlYsXlXrQ16k4grCvejA
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                FeedbackListActivity.this.aAt();
            }
        });
        this.mRecyclerView.setAdapter(this.doY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aAt() {
        ft(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aAs() {
        ft(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.ddP.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.user.function.feedback.list.-$$Lambda$FeedbackListActivity$ZNOGRUYD1OEZX_h9ioz7jmLlMtk
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                FeedbackListActivity.this.aAs();
            }
        });
        this.doY.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.user.function.feedback.list.-$$Lambda$FeedbackListActivity$8a2KN8ABTInT0EzfbD-ozP7CIxc
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                FeedbackListActivity.this.o(baseQuickAdapter, view, i);
            }
        });
        this.doY.setOnLoadMoreListener(new BaseQuickAdapter.RequestLoadMoreListener() { // from class: com.mimikko.user.function.feedback.list.-$$Lambda$FeedbackListActivity$MLZr4qcnU_UYXOGpBgsWn2Qv6BY
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
            public final void onLoadMoreRequested() {
                FeedbackListActivity.this.aAr();
            }
        }, this.mRecyclerView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void o(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        a item;
        if (this.dpa || (item = this.doY.getItem(i)) == null) {
            return;
        }
        a(item);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aAr() {
        ft(false);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, skin.support.widget.g
    public void aeq() {
        super.aeq();
        if (this.doY != null) {
            this.doY.co(this);
        }
    }

    @Override // com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        ft(true);
    }

    private void ft(boolean z) {
        if (this.dpa) {
            return;
        }
        fu(z);
    }

    private void fu(final boolean z) {
        if (z && !this.ddP.isRefreshing()) {
            this.ddP.setRefreshing(true);
        }
        this.page = z ? 0 : 1 + this.page;
        bgl.d(TAG, " requestData isRefresh = " + z + " page = " + this.page);
        com.mimikko.common.network.a.a(this.dmn.cg(this.page, 10), new com.mimikko.common.network.c<b<a>>(this) { // from class: com.mimikko.user.function.feedback.list.FeedbackListActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                FeedbackListActivity.this.dpa = true;
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(b<a> bVar) {
                FeedbackListActivity.this.doX = bVar.dpi;
                bgl.d(FeedbackListActivity.TAG, " requestFeedbackList onSuccess = " + bVar.content + " totalItem = " + FeedbackListActivity.this.doX);
                if (bVar == null || bVar.content == null) {
                    FeedbackListActivity.this.aAq();
                    return;
                }
                if (z) {
                    FeedbackListActivity.this.doZ.clear();
                }
                FeedbackListActivity.this.doZ.addAll(bVar.content);
                FeedbackListActivity.this.arB();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z2) {
                bgl.d(FeedbackListActivity.TAG, " requestFeedbackList onEnd success = " + z2 + " list size = " + FeedbackListActivity.this.doZ.size());
                if (!z2) {
                    FeedbackListActivity.this.aAq();
                    bht.a(FeedbackListActivity.this.getContext(), "阁下,加载出错了呢");
                }
                FeedbackListActivity.this.dpa = false;
            }
        }, agL());
    }

    public void arB() {
        if (this.ddP.isRefreshing()) {
            this.ddP.setRefreshing(false);
        }
        if (this.doZ.size() < this.doX) {
            this.doY.loadMoreComplete();
        } else if (this.doY.aut() == 0) {
            this.doY.auv();
        } else {
            this.doY.loadMoreEnd();
        }
        this.doY.notifyDataSetChanged();
    }

    public void aAq() {
        if (this.ddP.isRefreshing()) {
            this.ddP.setRefreshing(false);
        }
        if (this.doY.aut() == 0) {
            this.doY.auu();
        } else {
            this.doY.loadMoreFail();
        }
    }

    private void a(a aVar) {
        if (aVar == null) {
            return;
        }
        bgl.d(TAG, " toDetail = " + aVar.toString());
        atr.XL().eA("/user/feedback_detail").p(c.dlx, aVar.dnE).g(c.dly, aVar.dpe != null && TextUtils.equals(aVar.dpe.toUpperCase(), c.dlB)).cn(this);
    }
}
