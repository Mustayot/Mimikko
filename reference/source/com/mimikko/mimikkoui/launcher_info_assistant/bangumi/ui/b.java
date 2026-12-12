package com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui;

import android.R;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.app.Fragment;
import android.support.v4.content.ContextCompat;
import android.support.v4.widget.SwipeRefreshLayout;
import android.util.SparseArray;
import android.view.View;
import android.widget.TextView;
import com.mimikko.common.bean.f;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.BangumiCenterActivity;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.model.BanTabModel;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c;
import com.mimikko.mimikkoui.toolkit.widget.MTabLayout;
import com.mimikko.mimikkoui.ui_toolkit_library.widget.MToolbar;
import def.atf;
import def.atr;
import def.bak;
import def.bal;
import def.bam;
import def.bgo;
import def.bgt;
import def.bhe;
import def.bhm;
import def.bhs;
import def.bja;
import def.bjm;
import def.bjr;
import io.reactivex.Observable;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Predicate;
import java.util.ArrayList;
import java.util.List;
import skin.support.widget.g;

/* compiled from: AllBangumiFragment.java */
/* loaded from: classes.dex */
public class b extends bjr<BanTabModel> implements c.b, g {
    private static final String TAG = "AllBangumiListFragment";
    private SwipeRefreshLayout cbm;
    MTabLayout ciD;
    private bal cvA;
    private TextView cvC;
    private boolean cvD;
    MToolbar cvw;
    private boolean cvx = false;
    private SparseArray<c.a> cvy = new SparseArray<>(com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.cvf.length);
    private List<String> cvz = new ArrayList();
    private List<com.mimikko.common.bean.a> cvB = new ArrayList();

    public static b amS() {
        return new b();
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return bak.l.fragment_all_bangumi_list;
    }

    @Override // def.bjr, def.bfv, android.support.v4.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
    }

    @Override // android.support.v4.app.Fragment
    @Nullable
    public Context getContext() {
        return this.mContext;
    }

    @Override // def.bfx
    public int amT() {
        return bak.i.view_pager;
    }

    @Override // def.bfx
    public List<BanTabModel> amU() {
        return com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.eJ(this.mContext);
    }

    @Override // def.bjr, def.bfw, android.support.v4.app.Fragment
    public void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        this.cvA = (bal) com.mimikko.common.network.a.cl(this.mContext).create(bal.class);
        amV();
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    @Override // def.bjr, android.support.v4.app.Fragment
    public void onDestroy() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
        super.onDestroy();
    }

    private void amV() {
        List<String> eH = com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.eH(this.mContext);
        if (eH != null) {
            this.cvz.clear();
            this.cvz.addAll(eH);
        }
    }

    @Override // def.bjr, def.bfw, android.support.v4.app.Fragment
    public void onViewCreated(View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        bjm.d(TAG, "onViewCreated...");
        this.cvw = (MToolbar) view.findViewById(bak.i.toolbar);
        this.cvw.setPadding(0, bhm.fn(this.mContext), 0, 0);
        Drawable drawable = bgo.getDrawable(this.mContext, bak.h.ic_btn_share_20dp);
        int gu = bhm.gu(this.mContext) - (bgt.dip2px(this.mContext, 16.0f) * 2);
        drawable.setBounds(0, 0, gu, gu);
        this.cvw.getCancelTextView().setCompoundDrawables(drawable, null, null, null);
        this.cvw.getCancelTextView().setPadding(0, 0, bgt.dip2px(this.mContext, 6.0f), 0);
        this.cvw.getCancelTextView().setText((CharSequence) null);
        this.cvw.getCancelTextView().setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$b$hatG0sozdP7fIksd2kEUQhTngAg
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                b.this.bx(view2);
            }
        });
        this.cvC = this.cvw.getSearchEditText();
        this.cvC.setInputType(0);
        this.cvC.setCursorVisible(false);
        this.cvC.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$b$7Dw6ytiKs5O7RBpRLWmHay16BfU
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                b.this.bw(view2);
            }
        });
        this.ciD = (MTabLayout) view.findViewById(bak.i.tab_layout);
        this.ciD.setupWithViewPager(this.bYc);
        aeq();
        this.bYc.setCurrentItem(com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.amM(), false);
        this.cbm = (SwipeRefreshLayout) view.findViewById(bak.i.swipe_refresh);
        this.cbm.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.cbm.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$b$vbWKokhKypL7GhmYBKHLjl063xc
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                b.this.and();
            }
        });
        this.cbm.setRefreshing(true);
        and();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bx(View view) {
        amX();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bw(View view) {
        atr.XL().eA("/bangumi/search").cn(getActivity());
    }

    private int amW() {
        int currentItem = this.bYc.getCurrentItem();
        if (currentItem < 0 || currentItem >= this.cRZ.size()) {
            return -1;
        }
        return ((BanTabModel) this.cRZ.get(currentItem)).weekDay;
    }

    private void amX() {
        c.a aVar = this.cvy.get(amW());
        if (aVar == null || getActivity() == null) {
            return;
        }
        com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.a(getActivity(), getString(bak.o.all_bangumi), com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.cuZ, com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.cvb, aVar.amQ());
    }

    @Override // android.support.v4.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (111 == i && i2 == -1 && intent != null) {
            bjm.d(TAG, "onActivityResult bangumiId=" + intent.getStringExtra("typeExtra"));
            amV();
            aU(amQ());
        }
    }

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.ciD == null) {
            return;
        }
        boolean avd = bja.auY().avd();
        MTabLayout mTabLayout = this.ciD;
        Context context = this.mContext;
        int i = R.color.white;
        mTabLayout.setTabTextColors(ContextCompat.getColor(context, avd ? R.color.white : bak.f.textColorGrayDark), bja.auY().getSkinThemeColor());
        this.ciD.setSelectedTabIndicatorColor(bja.auY().getSkinThemeColor());
        this.ciD.setBackgroundColor(ContextCompat.getColor(this.mContext, !avd ? bak.f.contentBackgroundWhite : bak.f.contentBackgroundCustom));
        boolean z = !bja.auY().avd();
        if (this.cvw != null) {
            Context context2 = this.mContext;
            if (z) {
                i = bak.f.textColorGray;
            }
            bhs.a(this.cvC, ContextCompat.getColor(context2, i));
            bhs.a(this.cvw.getCancelTextView(), z ? bja.auY().getSkinThemeColor() : -1);
        }
    }

    /* renamed from: aer, reason: merged with bridge method [inline-methods] */
    public void and() {
        com.mimikko.common.network.a.a(this.cvA.acX(), new com.mimikko.common.network.c<f<com.mimikko.common.bean.a>>(this.mContext) { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.b.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(f<com.mimikko.common.bean.a> fVar) {
                if (fVar != null && fVar.getRows() != null) {
                    b.this.cvB.clear();
                    b.this.cvB.addAll(fVar.getRows());
                    b.this.amY();
                    return;
                }
                b.this.amZ();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                if (z) {
                    return;
                }
                b.this.amZ();
            }
        }, agL());
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.bfx
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public Fragment a(BanTabModel banTabModel) {
        bjm.d(TAG, "createFragment..banTabModel=" + banTabModel);
        return a.a(banTabModel);
    }

    @SuppressLint({"CheckResult"})
    public void amY() {
        if (isDestroyed()) {
            return;
        }
        bjm.d(TAG, "onLoadSuccess...");
        this.cvx = false;
        this.cbm.setRefreshing(false);
        int currentItem = this.bYc.getCurrentItem();
        if (currentItem < 0 || currentItem >= this.cRZ.size()) {
            return;
        }
        aU(amQ());
        if (this.cvD) {
            return;
        }
        this.cvD = true;
        anb();
    }

    @SuppressLint({"CheckResult"})
    private void aU(List<com.mimikko.common.bean.a> list) {
        int currentItem;
        if (!isDestroyed() && (currentItem = this.bYc.getCurrentItem()) >= 0 && currentItem < this.cRZ.size()) {
            Observable.fromIterable(list).filter(new Predicate() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$PLNeP997B4UmAWKsglcOn2lEyp0
                @Override // io.reactivex.functions.Predicate
                public final boolean test(Object obj) {
                    return bhe.nonNull((com.mimikko.common.bean.a) obj);
                }
            }).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$b$AALmpdhFjnPncaSQsYtr7qcybNY
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.this.d((com.mimikko.common.bean.a) obj);
                }
            });
            BanTabModel banTabModel = (BanTabModel) this.cRZ.get(currentItem);
            j(list, banTabModel.weekDay);
            for (int i = 0; i < this.cvy.size(); i++) {
                int keyAt = this.cvy.keyAt(i);
                if (keyAt != banTabModel.weekDay) {
                    j(list, keyAt);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(com.mimikko.common.bean.a aVar) throws Exception {
        aVar.cC(this.cvz.contains(aVar.getId()));
    }

    private void j(List<com.mimikko.common.bean.a> list, int i) {
        c.a aVar = this.cvy.get(i);
        if (aVar != null) {
            aVar.aS(list);
        }
    }

    public void amZ() {
        if (isDestroyed()) {
            return;
        }
        bjm.d(TAG, "onLoadFailure...");
        this.cvx = true;
        this.cbm.setRefreshing(false);
        for (int i = 0; i < this.cvy.size(); i++) {
            c.a valueAt = this.cvy.valueAt(i);
            if (valueAt != null) {
                valueAt.amP();
            }
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.b
    public void a(int i, @NonNull c.a aVar) {
        this.cvy.put(i, aVar);
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.b
    @NonNull
    public List<com.mimikko.common.bean.a> amQ() {
        return this.cvB;
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.b
    public void refresh() {
        for (int i = 0; i < this.cvy.size(); i++) {
            c.a valueAt = this.cvy.valueAt(i);
            if (valueAt != null) {
                valueAt.amO();
            }
        }
        this.cbm.setRefreshing(true);
        and();
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.b
    public boolean ana() {
        return this.cvx;
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIF, XW = EventThread.MAIN_THREAD)
    public void lW(int i) {
        amV();
        aU(amQ());
    }

    private void anb() {
        if (getView() == null) {
            return;
        }
        if ((getActivity() instanceof BangumiCenterActivity) && ((BangumiCenterActivity) getActivity()).getCurrentItem() != 0) {
            ((BangumiCenterActivity) getActivity()).setCurrentItem(0);
        }
        getView().post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$b$EhMQeilacnKTWzfc72RaoLxCEyY
            @Override // java.lang.Runnable
            public final void run() {
                b.this.anc();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void anc() {
        int currentItem;
        if (isDestroyed() || getActivity() == null || (currentItem = this.bYc.getCurrentItem()) < 0 || currentItem >= this.cRZ.size()) {
            return;
        }
        c.a aVar = this.cvy.get(((BanTabModel) this.cRZ.get(currentItem)).weekDay);
        if (aVar instanceof a) {
            bam.a(getActivity(), (a) aVar);
        }
    }
}
