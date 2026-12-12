package com.mimikko.mimikkoui.feature_launcher_settings.ui.activity;

import android.content.Context;
import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.a;
import com.mimikko.mimikkoui.feature_launcher_settings.adapters.HelpListAdapter;
import com.mimikko.mimikkoui.feature_launcher_settings.adapters.c;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.HelpItemModel;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.HelpModel;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.HelpListActivity;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import def.atr;
import def.axa;
import def.bja;
import def.bjm;
import def.fc;
import def.ff;
import def.ib;
import def.is;
import io.reactivex.disposables.CompositeDisposable;
import java.util.List;

@ff(path = "/launcher_settings/help/list")
/* loaded from: classes.dex */
public class HelpListActivity extends BaseSkinActivity {
    private static final String TAG = "HelpListActivity";
    public static final int cbs = 20;
    private axa cbk;
    private SwipeRefreshLayout cbm;
    private HelpListAdapter cbn;
    protected CompositeDisposable cbp = new CompositeDisposable();
    private RecyclerView mRecyclerView;

    @fc
    String title;

    @fc
    String typeId;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return true;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_help_list;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        super.abY();
        atr.XL().inject(this);
        this.cbm = (SwipeRefreshLayout) findViewById(b.i.swipe_refresh_layout);
        this.cbm.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.mRecyclerView = (RecyclerView) findViewById(b.i.recycler_view);
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        this.mRecyclerView.addItemDecoration(new c(this));
        this.cbn = new HelpListAdapter();
        this.mRecyclerView.setAdapter(this.cbn);
        this.cbn.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpListActivity$zC80Ow0sIqXeYpV-Fh0PavedYFA
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                HelpListActivity.this.d(baseQuickAdapter, view, i);
            }
        });
        this.cbm.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpListActivity$AeaQgjVR9_lu7a-WxiCaNH67tMc
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                HelpListActivity.this.acb();
            }
        });
        this.cbn.a(new j() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpListActivity$zm0w2zQwYoYm5fo4lK1wFV9nfII
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                HelpListActivity.this.aeu();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        HelpItemModel item = this.cbn.getItem(i);
        if (item == null || item.type != 1) {
            return;
        }
        atr.XL().eA("/launcher_settings/question").Q("content", item.summary).Q("title", item.title).cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acb() {
        kr(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aeu() {
        kr(0);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, skin.support.widget.g
    public void aeq() {
        super.aeq();
        if (this.cbn != null) {
            this.cbn.co(this);
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        super.aca();
        setTitle(this.title);
        eP(true);
        this.cbk = (axa) a.cl(this).create(axa.class);
        kr(0);
    }

    /* renamed from: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.HelpListActivity$1, reason: invalid class name */
    class AnonymousClass1 extends com.mimikko.common.network.c<f<HelpModel>> {
        final /* synthetic */ int mt;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, int i) {
            super(context);
            this.mt = i;
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            HelpListActivity.this.cbp.add(XI());
            HelpListActivity.this.cbm.setEnabled(false);
            HelpListActivity.this.cbm.setRefreshing(true);
            bjm.d(HelpListActivity.TAG, "onStart ");
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(f<HelpModel> fVar) {
            if (fVar == null || fVar.getRows() == null) {
                HelpListActivity.this.aet();
                return;
            }
            List ve = ib.c(fVar.getRows()).j(new is() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpListActivity$1$iByyq3tikwekYMoYcUES29l9o48
                @Override // def.is
                public final Object apply(Object obj) {
                    HelpItemModel b;
                    b = HelpListActivity.AnonymousClass1.b((HelpModel) obj);
                    return b;
                }
            }).ve();
            if (this.mt == 0) {
                HelpListActivity.this.cbn.clearAll();
            }
            if (HelpListActivity.this.cbn.aut() != 0) {
                HelpListActivity.this.cbn.addAll(ve);
            } else {
                ve.add(0, HelpItemModel.asCategory(HelpListActivity.this.title));
                HelpListActivity.this.cbn.addAll(ve);
            }
            if (ve.size() < 20) {
                HelpListActivity.this.cbn.loadMoreEnd();
            } else {
                HelpListActivity.this.cbn.loadMoreComplete();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static /* synthetic */ HelpItemModel b(HelpModel helpModel) {
            return HelpItemModel.asItem(helpModel.getQuestion(), helpModel.getAnswer());
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            bjm.d(HelpListActivity.TAG, "onEnd success=" + z);
            HelpListActivity.this.cbp.remove(XI());
            super.cE(z);
            if (!z) {
                HelpListActivity.this.aet();
            }
            HelpListActivity.this.cbm.setEnabled(true);
            HelpListActivity.this.cbm.setRefreshing(false);
        }
    }

    private void kr(int i) {
        a.a(this.cbk.e(this.typeId, i > 0 ? i - 1 : i, 20), new AnonymousClass1(this, i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aet() {
        bjm.e(TAG, "loadError...");
        if (this.cbn.aut() != 0) {
            this.cbn.loadMoreFail();
        } else {
            this.cbn.auu();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.cbp.clear();
    }
}
