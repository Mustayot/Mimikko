package com.mimikko.mimikkoui.feature_launcher_settings.ui.activity;

import android.annotation.SuppressLint;
import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.ViewGroup;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.bean.d;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.ErrorCode;
import com.mimikko.common.network.a;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.feature_launcher_settings.adapters.HelpListAdapter;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.HelpItemModel;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.HelpModel;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.HelpTypeModel;
import com.mimikko.mimikkoui.toolkit.widget.StaticRatioImageView;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.image.b;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import def.atr;
import def.axa;
import def.bja;
import def.bjm;
import def.ff;
import def.ib;
import def.is;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.disposables.CompositeDisposable;
import io.reactivex.functions.Action;
import io.reactivex.functions.BiFunction;
import io.reactivex.functions.Consumer;
import io.reactivex.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.List;

@ff(path = "/launcher_settings/help/main")
/* loaded from: classes.dex */
public class HelpActivity extends BaseSkinActivity {
    private static final String TAG = "HelpActivity";
    private axa cbk;
    private HelpModel cbl;
    private SwipeRefreshLayout cbm;
    private HelpListAdapter cbn;
    private StaticRatioImageView cbo;
    protected CompositeDisposable cbp = new CompositeDisposable();
    private c<com.mimikko.common.bean.c<HelpModel>> cbq = new c<com.mimikko.common.bean.c<HelpModel>>(this) { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.HelpActivity.1
        @Override // com.mimikko.common.network.c
        public void onStart() {
            HelpActivity.this.cbp.add(XI());
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(com.mimikko.common.bean.c<HelpModel> cVar) {
            if (cVar == null || cVar.getValue() == null) {
                return;
            }
            HelpActivity.this.cbl = cVar.getValue();
            if (HelpActivity.this.isDestroyed()) {
                return;
            }
            b.auE().a(HelpActivity.this, cVar.getValue().getInstructionPictureSource(), HelpActivity.this.cbo);
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            HelpActivity.this.cbp.remove(XI());
        }
    };
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_help;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        super.abY();
        this.cbo = new StaticRatioImageView(this);
        this.cbo.setRatio(0.5f);
        this.cbo.setLayoutParams(new ViewGroup.LayoutParams(-1, -2));
        this.cbm = (SwipeRefreshLayout) findViewById(b.i.swipe_refresh_layout);
        this.cbm.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.cbm.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$UkQD8-n13IqjydedkYFbGe1Spjc
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                HelpActivity.this.aer();
            }
        });
        this.mRecyclerView = (RecyclerView) findViewById(b.i.recycler_view);
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        this.mRecyclerView.addItemDecoration(new com.mimikko.mimikkoui.feature_launcher_settings.adapters.c(this));
        this.cbn = new HelpListAdapter();
        this.mRecyclerView.setAdapter(this.cbn);
        this.cbn.setHeaderView(this.cbo);
        this.cbn.a(new j() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$mOnJogodcT3mnCto_TFM91UezMQ
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                HelpActivity.this.acc();
            }
        });
        this.cbn.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$lCUpDdKvB0VCrQlaftzRNpvjdpM
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                HelpActivity.this.c(baseQuickAdapter, view, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acc() {
        this.cbm.setRefreshing(true);
        aer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        HelpItemModel item = this.cbn.getItem(i);
        if (item != null) {
            if (item.type == 2) {
                atr.XL().eA("/launcher_settings/help/list").Q("typeId", item.typeId).Q("title", item.title).jm(32768).cn(this);
            } else if (item.type == 1) {
                atr.XL().eA("/launcher_settings/question").Q("content", item.summary).Q("title", item.title).cn(this);
            }
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, skin.support.widget.g
    public void aeq() {
        super.aeq();
        if (this.cbn != null) {
            this.cbn.co(this);
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    @SuppressLint({"CheckResult"})
    public void aca() {
        this.cbk = (axa) a.cl(this).create(axa.class);
        this.cbm.setRefreshing(true);
        aer();
        b(b.m.text_feedback, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$cokpBsvJ3lWCKipdsqqSGjS6FWM
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HelpActivity.this.bb(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bb(View view) {
        atr.XL().eA("/user/feedback").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    @SuppressLint({"CheckResult"})
    public void aer() {
        this.cbp.add(Observable.zip(this.cbk.bj(0, 20), this.cbk.bk(0, 20), new BiFunction() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$mpEl0KNfPEX0Q1BZE7T2Du-inOQ
            @Override // io.reactivex.functions.BiFunction
            public final Object apply(Object obj, Object obj2) {
                List a;
                a = HelpActivity.this.a((d<f<HelpTypeModel>>) obj, (d<f<HelpModel>>) obj2);
                return a;
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$Uzw7ewC8WBRwP4lJK5m5OHrzHe0
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                HelpActivity.this.ao((List) obj);
            }
        }, new Consumer() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$WnufuI7vW0I5_mr77hRAXaDSy54
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                HelpActivity.this.p((Throwable) obj);
            }
        }, new Action() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$K5HcrzC8wf-AhFZRqM1rHxofKek
            @Override // io.reactivex.functions.Action
            public final void run() {
                HelpActivity.this.aes();
            }
        }));
        a.a(this.cbk.aec(), this.cbq);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ao(List list) throws Exception {
        bjm.d(TAG, "data=" + list);
        this.cbn.clearAll();
        this.cbn.addAll(list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void p(Throwable th) throws Exception {
        bjm.e(TAG, "error", th);
        if (this.cbn.aut() == 0) {
            this.cbn.auu();
        }
        this.cbm.setRefreshing(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aes() throws Exception {
        bjm.i(TAG, "load complete");
        this.cbm.setRefreshing(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<HelpItemModel> a(d<f<HelpTypeModel>> dVar, d<f<HelpModel>> dVar2) {
        if (b(dVar) || b(dVar2)) {
            return null;
        }
        List ve = ib.c(dVar.XB().getRows()).j(new is() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$7BuC9JuSrO0v67E-gMs_k1RIVSA
            @Override // def.is
            public final Object apply(Object obj) {
                HelpItemModel a;
                a = HelpActivity.a((HelpTypeModel) obj);
                return a;
            }
        }).ve();
        List ve2 = ib.c(dVar2.XB().getRows()).j(new is() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$n7nHPip8PYCLOpBw1XRXZLKi6ws
            @Override // def.is
            public final Object apply(Object obj) {
                HelpItemModel a;
                a = HelpActivity.a((HelpModel) obj);
                return a;
            }
        }).ve();
        ArrayList arrayList = new ArrayList();
        arrayList.add(HelpItemModel.asCategory("问题分类"));
        arrayList.addAll(ve);
        arrayList.add(HelpItemModel.asCategory("常见问题"));
        arrayList.addAll(ve2);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ HelpItemModel a(HelpTypeModel helpTypeModel) {
        return HelpItemModel.asCateItem(helpTypeModel.getHelpEntryTypeName(), helpTypeModel.getHelpEntryTypeId());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ HelpItemModel a(HelpModel helpModel) {
        return HelpItemModel.asItem(helpModel.getQuestion(), helpModel.getAnswer());
    }

    private <T> boolean b(d<f<T>> dVar) {
        if (dVar == null) {
            return true;
        }
        if (dVar.getCode() == 0) {
            return dVar.XB() == null || dVar.XB().getRows() == null;
        }
        ErrorCode.n(this, dVar.getCode());
        return true;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.cbo.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HelpActivity$AoH8HKRLJAHl0KULMyrmou9M8XQ
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HelpActivity.this.aO(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aO(View view) {
        if (this.cbl == null) {
            a.a(this.cbk.aec(), this.cbq);
        } else {
            atr.XL().eA("/launcher_settings/question").Q("content", this.cbl.getAnswer()).Q("title", this.cbl.getQuestion()).cn(this);
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.cbp.clear();
    }
}
