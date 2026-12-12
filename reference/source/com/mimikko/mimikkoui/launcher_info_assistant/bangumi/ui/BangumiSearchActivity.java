package com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui;

import android.content.res.Resources;
import android.support.annotation.NonNull;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.google.android.flexbox.FlexboxLayout;
import com.mimikko.common.bean.f;
import com.mimikko.common.ui.search_history.SearchHistoryView;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.g;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.mimikkoui.ui_toolkit_library.widget.MToolbar;
import def.bak;
import def.bal;
import def.bgm;
import def.bgt;
import def.bgx;
import def.bhs;
import def.bja;
import def.bjm;
import def.ff;
import io.reactivex.Observable;
import io.reactivex.functions.Function;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

@ff(path = "/bangumi/search")
/* loaded from: classes2.dex */
public class BangumiSearchActivity extends BaseSkinActivity implements BaseQuickAdapter.OnItemClickListener {
    private static final String TAG = "BangumiSearchActivity";
    private static final int cjg = 10;
    public static final int cvI = 10;
    private EditText ciP;
    private String cjd;
    private BangumiListAdapter cvJ;
    private bal cvK;
    private ViewGroup cvL;
    private SearchHistoryView cvM;
    private List<String> cvN = new ArrayList();
    private boolean cvO = false;
    private ViewGroup cvP;
    private FlexboxLayout cvQ;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return bak.l.activity_bangumi_search;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return bak.l.common_search_toolbar_white;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        super.abY();
        this.ciP = this.cvU.getSearchEditText();
        this.cvL = (ViewGroup) findViewById(bak.i.main);
        Resources resources = getResources();
        this.mRecyclerView = (RecyclerView) findViewById(bak.i.recycler_view);
        this.mRecyclerView.setLayoutManager(new GridLayoutManager(this, 2));
        this.mRecyclerView.addItemDecoration(new bgm(resources.getDimensionPixelOffset(bak.g.bangumi_list_padding_item_h), resources.getDimensionPixelOffset(bak.g.bangumi_list_padding_item_v)));
        this.mRecyclerView.setPadding(resources.getDimensionPixelOffset(bak.g.bangumi_list_padding_h), resources.getDimensionPixelOffset(bak.g.bangumi_list_padding_item_v), resources.getDimensionPixelOffset(bak.g.bangumi_list_padding_h), 0);
        this.cvJ = new BangumiListAdapter(this);
        this.mRecyclerView.setAdapter(this.cvJ);
        this.cvJ.b(new g());
        this.cvJ.a(new j() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$BangumiSearchActivity$5My_Vb4jXB7Ul8QF3bw-_p3HouM
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                BangumiSearchActivity.this.ahJ();
            }
        });
        this.cvJ.setOnLoadMoreListener(new BaseQuickAdapter.RequestLoadMoreListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$BangumiSearchActivity$8gmTAIdgNrpDhrCjK3-rymXnqQo
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.RequestLoadMoreListener
            public final void onLoadMoreRequested() {
                BangumiSearchActivity.this.acc();
            }
        }, this.mRecyclerView);
        this.cvJ.setOnItemClickListener(this);
        this.cvP = (ViewGroup) LayoutInflater.from(this).inflate(bak.l.item_hot_history_keys, (ViewGroup) this.mRecyclerView, false);
        this.cvQ = (FlexboxLayout) this.cvP.findViewById(bak.i.flex_box);
        this.cvJ.setHeaderView(this.cvP);
        ahL();
        this.cvK = (bal) com.mimikko.common.network.a.cl(this).create(bal.class);
        this.cvN.addAll(com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.eK(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acc() {
        A(this.cjd, this.cvJ.aut());
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (ang()) {
            ani();
        } else {
            super.onBackPressed();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        super.acf();
        this.cvU.setCancelOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$BangumiSearchActivity$SYyUbKMYAyWOZGLDvM9wQxAdeWo
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BangumiSearchActivity.this.aL(view);
            }
        });
        this.cvU.setSearchActionListener(new MToolbar.a() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$BangumiSearchActivity$oz7E4DxHt-sesVHL1BVCp8NAADM
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.widget.MToolbar.a
            public final void doSearch(String str) {
                BangumiSearchActivity.this.gI(str);
            }
        });
        this.ciP.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$BangumiSearchActivity$pCAvgvQ1kobFjUT-dZJtFmH8xqA
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                BangumiSearchActivity.this.f(view, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        bgx.hide(this.ciP);
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void gI(String str) {
        ahJ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(View view, boolean z) {
        if (z) {
            anh();
        } else {
            ani();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        super.aca();
        com.mimikko.common.network.a.a(this.cvK.bz(0, 10), new com.mimikko.common.network.c<f<com.mimikko.common.bean.b>>(this) { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.BangumiSearchActivity.1
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(f<com.mimikko.common.bean.b> fVar) {
                if (fVar == null || fVar.getRows() == null) {
                    return;
                }
                bjm.d(BangumiSearchActivity.TAG, "getHotKeywordsList data=" + fVar.getRows());
                BangumiSearchActivity.this.aX((List<String>) Observable.fromIterable(fVar.getRows()).map(new Function() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$YfN1mnD4nGw8OB41K196vegcjbQ
                    @Override // io.reactivex.functions.Function
                    public final Object apply(Object obj) {
                        return ((com.mimikko.common.bean.b) obj).Xz();
                    }
                }).toList().blockingGet());
            }
        }, agL());
    }

    private TextView gH(@NonNull final String str) {
        TextView textView = (TextView) LayoutInflater.from(this).inflate(bak.l.item_ban_hot_key_text, (ViewGroup) this.cvQ, false);
        textView.setText(str);
        bhs.x(textView, bja.auY().getSkinThemeColor());
        textView.setTextColor(bja.auY().getSkinThemeColor());
        FlexboxLayout.LayoutParams layoutParams = new FlexboxLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = bgt.dip2px(this, 16.0f);
        layoutParams.leftMargin = bgt.dip2px(this, 6.0f);
        layoutParams.rightMargin = layoutParams.leftMargin;
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$BangumiSearchActivity$GTErmzlSmr6vYlJdxFgBUAKPxEU
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BangumiSearchActivity.this.b(str, view);
            }
        });
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(String str, View view) {
        this.ciP.setText(str);
        this.ciP.setSelection(str.length());
        ahJ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aX(@NonNull List<String> list) {
        if (this.cvQ == null || this.cvP == null) {
            return;
        }
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            this.cvQ.addView(gH(it.next()));
        }
    }

    private boolean ang() {
        return this.cvM != null && this.cvM.getVisibility() == 0;
    }

    public void anh() {
        if (this.cvN.isEmpty()) {
            return;
        }
        if (this.cvM == null) {
            this.cvM = new SearchHistoryView(this);
            this.cvL.addView(this.cvM, new ViewGroup.LayoutParams(-1, -2));
            this.cvM.setOnItemClickListener(new SearchHistoryView.a() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.BangumiSearchActivity.2
                @Override // com.mimikko.common.ui.search_history.SearchHistoryView.a
                public void eB(String str) {
                    BangumiSearchActivity.this.ciP.setText(str);
                    BangumiSearchActivity.this.ciP.setSelection(str.length());
                    BangumiSearchActivity.this.ahJ();
                }

                @Override // com.mimikko.common.ui.search_history.SearchHistoryView.a
                public void eC(String str) {
                    BangumiSearchActivity.this.cvN.remove(str);
                    BangumiSearchActivity.this.cvM.setHistory(BangumiSearchActivity.this.cvN);
                }

                @Override // com.mimikko.common.ui.search_history.SearchHistoryView.a
                public void XO() {
                    BangumiSearchActivity.this.ani();
                    BangumiSearchActivity.this.cvN.clear();
                }
            });
        }
        if (!this.cvN.isEmpty()) {
            this.cvM.setHistory(this.cvN);
            this.cvM.setVisibility(0);
            if (this.cvP != null) {
                this.cvP.setVisibility(8);
            }
            this.mRecyclerView.setVisibility(8);
            return;
        }
        ani();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ani() {
        if (this.cvM == null) {
            return;
        }
        this.cvM.setVisibility(8);
        if (this.cvP != null) {
            this.cvP.setVisibility(0);
        }
        this.mRecyclerView.setVisibility(0);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        if (this.cvO) {
            com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.h(this, this.cvN);
        }
        super.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ahJ() {
        this.cjd = this.ciP.getText().toString().trim();
        ani();
        if (TextUtils.isEmpty(this.cjd)) {
            return;
        }
        if (this.cvP != null) {
            this.cvJ.removeHeaderView(this.cvP);
            this.cvP = null;
            this.cvQ = null;
        }
        this.ciP.clearFocus();
        this.cvJ.clearAll();
        this.cvJ.showLoading();
        A(this.cjd, 0);
        bgx.hide(this.ciP);
        if (this.cvN.contains(this.cjd)) {
            this.cvN.remove(this.cjd);
        }
        this.cvN.add(0, this.cjd);
        while (this.cvN.size() > 10) {
            this.cvN.remove(this.cvN.size() - 1);
        }
        this.cvO = true;
    }

    public void A(@NonNull String str, int i) {
        com.mimikko.common.network.a.a(this.cvK.f(str, i, 10), new com.mimikko.common.network.c<f<com.mimikko.common.bean.a>>(this) { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.BangumiSearchActivity.3
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(f<com.mimikko.common.bean.a> fVar) {
                if (fVar == null || fVar.getRows() == null) {
                    BangumiSearchActivity.this.ahK();
                } else {
                    BangumiSearchActivity.this.ar(fVar.getRows());
                    BangumiSearchActivity.this.dt(fVar.getRows().size() >= 10);
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                bjm.d(BangumiSearchActivity.TAG, "doSearch... onEnd success=" + z);
                if (z) {
                    return;
                }
                BangumiSearchActivity.this.ahK();
            }
        }, agL());
    }

    public void ar(List<com.mimikko.common.bean.a> list) {
        this.cvJ.addAll(list);
    }

    public void ahK() {
        if (this.cvJ.aut() > 0) {
            this.cvJ.loadMoreFail();
        } else {
            this.cvJ.auu();
        }
    }

    public void dt(boolean z) {
        if (z) {
            this.cvJ.loadMoreComplete();
        } else if (this.cvJ.aut() == 0) {
            this.cvJ.auv();
        } else {
            this.cvJ.loadMoreEnd();
        }
    }

    private void ahL() {
        if (this.cvJ != null) {
            this.cvJ.co(this);
        }
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
    public void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        com.mimikko.common.bean.a item = this.cvJ.getItem(i);
        if (item == null) {
            return;
        }
        com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.h(this, item.getSource(), item.getUrl());
    }
}
