package com.mimikko.mimikkoui.information_feature.function.news_search;

import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import android.widget.EditText;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.information_feature.beans.NewsModel;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.information_feature.function.news_search.a;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.g;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.mimikkoui.ui_toolkit_library.widget.MToolbar;
import def.atr;
import def.bgm;
import def.bgt;
import def.bgx;
import def.ff;
import java.util.List;

@ff(path = "/information/search")
/* loaded from: classes2.dex */
public class NewsSearchActivity extends MvpActivity<b> implements a.b {
    private static final String TAG = "NewsSearchActivity";
    private EditText ciP;
    private NewsSearchAdapter cjc;
    private String cjd;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: ahI, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return c.l.activity_news_search;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return c.l.common_search_toolbar_white;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.cvU.setCancelOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.information_feature.function.news_search.-$$Lambda$NewsSearchActivity$UvKjsXxUG7muNQNHz-5T4rSrgsI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NewsSearchActivity.this.aK(view);
            }
        });
        this.cvU.setSearchActionListener(new MToolbar.a() { // from class: com.mimikko.mimikkoui.information_feature.function.news_search.-$$Lambda$NewsSearchActivity$rs-uJ-XUwzzGjbTlzh87fqp5ZzE
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.widget.MToolbar.a
            public final void doSearch(String str) {
                NewsSearchActivity.this.gm(str);
            }
        });
        this.ciP = this.cvU.getSearchEditText();
        this.ciP.requestFocus();
        this.mRecyclerView = (RecyclerView) findViewById(c.i.recycler_view);
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        this.cjc = new NewsSearchAdapter(this);
        this.cjc.b(new g());
        this.mRecyclerView.setAdapter(this.cjc);
        this.mRecyclerView.addItemDecoration(new bgm(0, bgt.dip2px(this, 5.0f), true, false));
        this.cjc.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.mimikkoui.information_feature.function.news_search.-$$Lambda$NewsSearchActivity$s6ZozE-N5tQniLQQ7loynAhpW4U
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                NewsSearchActivity.this.e(baseQuickAdapter, view, i);
            }
        });
        this.cjc.setOnLoadMoreListener(new BaseQuickAdapter.RequestLoadMoreListener() { // from class: com.mimikko.mimikkoui.information_feature.function.news_search.-$$Lambda$NewsSearchActivity$8FunIzUWwU4BNyseDskWqKHhG6o
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
            public final void onLoadMoreRequested() {
                NewsSearchActivity.this.ahM();
            }
        }, this.mRecyclerView);
        this.cjc.a(new j() { // from class: com.mimikko.mimikkoui.information_feature.function.news_search.-$$Lambda$NewsSearchActivity$Ej6GQXdUcz_9UGi4GD0Hz0IBTwQ
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                NewsSearchActivity.this.ahJ();
            }
        });
        this.mRecyclerView.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.mimikko.mimikkoui.information_feature.function.news_search.NewsSearchActivity.1
            @Override // android.support.v7.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i) {
                if (i == 1) {
                    bgx.hide(NewsSearchActivity.this.mRecyclerView);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aK(View view) {
        bgx.hide(this.ciP);
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void gm(String str) {
        this.cjd = str;
        ahJ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        atr.XL().eA("/information/detail").Q(com.mimikko.mimikkoui.information_feature.b.chO, this.cjc.getItem(i).getNewsId()).cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ahM() {
        ((b) this.cYO).la(this.cjc.aut());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ahJ() {
        if (TextUtils.isEmpty(this.cjd)) {
            return;
        }
        this.cjc.clearAll();
        this.cjc.showLoading();
        ((b) this.cYO).doSearch(this.cjd);
        bgx.hide(this.ciP);
    }

    @Override // com.mimikko.mimikkoui.information_feature.function.news_search.a.b
    public void ar(List<NewsModel.NewsItemModel> list) {
        this.cjc.addAll(list);
    }

    @Override // com.mimikko.mimikkoui.information_feature.function.news_search.a.b
    public void ahK() {
        if (this.cjc.aut() > 0) {
            this.cjc.loadMoreFail();
        } else {
            this.cjc.auu();
        }
    }

    @Override // com.mimikko.mimikkoui.information_feature.function.news_search.a.b
    public void dt(boolean z) {
        if (z) {
            this.cjc.loadMoreComplete();
        } else if (this.cjc.aut() == 0) {
            this.cjc.auv();
        } else {
            this.cjc.loadMoreEnd();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, skin.support.widget.g
    public void aeq() {
        super.aeq();
        ahL();
    }

    private void ahL() {
        if (this.cjc != null) {
            this.cjc.co(this);
        }
    }
}
