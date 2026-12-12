package com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui;

import android.R;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentActivity;
import android.support.v4.content.ContextCompat;
import android.support.v4.widget.SwipeRefreshLayout;
import android.text.TextUtils;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.mimikko.common.bean.f;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.model.BanTabModel;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c;
import com.mimikko.mimikkoui.toolkit.widget.MTabLayout;
import com.mimikko.mimikkoui.ui_toolkit_library.widget.MToolbar;
import def.atf;
import def.bak;
import def.bal;
import def.bam;
import def.bgt;
import def.bhm;
import def.bhs;
import def.bht;
import def.bja;
import def.bjm;
import def.bjr;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import io.reactivex.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import skin.support.widget.g;

/* compiled from: FollowBangumiFragment.java */
/* loaded from: classes.dex */
public class d extends bjr<BanTabModel> implements c.d, g {
    private static final String TAG = "FollowBangumiFragment";
    private SwipeRefreshLayout cbm;
    private MTabLayout ciD;
    private bal cvK;
    private MToolbar cvU;
    private ViewGroup cvV;
    private TextView cvW;
    private View cvX;
    private boolean cvx;
    private List<com.mimikko.common.bean.a> cvB = new ArrayList();
    private List<String> cvS = new ArrayList();
    private boolean cvT = false;
    private boolean cqm = false;
    private SparseArray<c.InterfaceC0065c> cvy = new SparseArray<>(com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.cvf.length);

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.b
    public void refresh() {
    }

    public static d anj() {
        return new d();
    }

    @Override // def.bjr, def.bfw, android.support.v4.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.cvK = (bal) com.mimikko.common.network.a.cl(this.mContext).create(bal.class);
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    @Override // def.bjr, android.support.v4.app.Fragment
    public void onDestroy() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
        super.onDestroy();
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return bak.l.fragment_followed_bangumi_list;
    }

    @Override // def.bfx
    public int amT() {
        return bak.i.view_pager;
    }

    @Override // def.bfx
    public List<BanTabModel> amU() {
        List<BanTabModel> eJ = com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.eJ(this.mContext);
        BanTabModel banTabModel = new BanTabModel();
        banTabModel.title = "全部";
        banTabModel.weekDay = 0;
        eJ.add(0, banTabModel);
        return eJ;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.bfx
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public Fragment a(BanTabModel banTabModel) {
        return e.c(banTabModel);
    }

    @Override // android.support.v4.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (111 == i && i2 == -1 && intent != null) {
            bjm.d(TAG, "onActivityResult bangumiId=" + intent.getStringExtra("typeExtra"));
            this.cqm = true;
        }
    }

    @Override // def.bfw, android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        if (this.cqm && z && this.cRV && this.cRX) {
            this.cqm = false;
            and();
        }
        super.setUserVisibleHint(z);
    }

    @Override // def.bjr, def.bfw, android.support.v4.app.Fragment
    public void onViewCreated(@NonNull View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.cvU = (MToolbar) view.findViewById(bak.i.toolbar);
        this.cvU.setFitsSystemWindows(false);
        this.cvU.setPadding(0, bhm.fn(this.mContext), 0, 0);
        this.cvU.setTitle("在追新番");
        this.cvU.setNavigationIcon(bak.h.ic_setting_white_20dp);
        this.cvU.setNavigationOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$M-02o28NI8IeMXs6qYY1yHHV9_k
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                d.this.bx(view2);
            }
        });
        this.cvU.setMenuIcon(bak.h.ic_btn_share_20dp);
        this.cvU.setMenuOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$1ppgIQ3oltp9AyP-X93-iXz6q0M
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                d.this.bw(view2);
            }
        });
        ank();
        this.ciD = (MTabLayout) view.findViewById(bak.i.tab_layout);
        this.ciD.setupWithViewPager(this.bYc);
        aeq();
        this.cbm = (SwipeRefreshLayout) view.findViewById(bak.i.swipe_refresh);
        this.cbm.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.cbm.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$Cy3B_GpSdrK7_N6BkSw9xTm_gIE
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                d.this.and();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bx(View view) {
        dU(!this.cvT);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bw(View view) {
        amX();
    }

    private int amW() {
        int currentItem = this.bYc.getCurrentItem();
        if (currentItem < 0 || currentItem >= this.cRZ.size()) {
            return -1;
        }
        return ((BanTabModel) this.cRZ.get(currentItem)).weekDay;
    }

    private void amX() {
        c.InterfaceC0065c interfaceC0065c = this.cvy.get(amW());
        if (interfaceC0065c == null || getActivity() == null) {
            return;
        }
        com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.a(getActivity(), getString(bak.o.has_followed_bangumi), com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.cva, com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.cvc, interfaceC0065c.amQ());
    }

    private void ank() {
        this.cvU.setNavigationIcon(this.cvT ? bak.h.ic_btn_close_20dp : bak.h.ic_setting_white_20dp);
    }

    @Override // skin.support.widget.g
    public void aeq() {
        boolean avd = bja.auY().avd();
        this.ciD.setTabTextColors(ContextCompat.getColor(this.mContext, avd ? R.color.white : bak.f.textColorGrayDark), bja.auY().getSkinThemeColor());
        this.ciD.setSelectedTabIndicatorColor(bja.auY().getSkinThemeColor());
        this.ciD.setBackgroundColor(ContextCompat.getColor(this.mContext, !avd ? bak.f.contentBackgroundWhite : bak.f.contentBackgroundCustom));
        if (this.cvU != null) {
            int skinThemeColor = !bja.auY().avd() ? bja.auY().getSkinThemeColor() : -1;
            bhs.a(this.cvU.getHomeImageView(), skinThemeColor);
            bhs.a(this.cvU.getMenuImageView(), skinThemeColor);
        }
    }

    @Override // def.bfx, def.bfw
    /* renamed from: ahz, reason: merged with bridge method [inline-methods] */
    public void and() {
        if (getActivity() != null) {
            this.ciD.post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$GL3xGr4FcKxfhktO2UrMsKObB7Y
                @Override // java.lang.Runnable
                public final void run() {
                    d.this.ano();
                }
            });
        }
        this.cbm.setRefreshing(true);
        List<String> eH = com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.eH(this.mContext);
        bjm.d(TAG, "fetchData followedIds=" + eH);
        if (eH == null || eH.isEmpty()) {
            this.cvB.clear();
            amY();
        } else {
            com.mimikko.common.network.a.a(this.cvK.aQ(eH), new com.mimikko.common.network.c<f<com.mimikko.common.bean.a>>(this.mContext) { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.d.1
                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(f<com.mimikko.common.bean.a> fVar) {
                    if (fVar != null && fVar.getRows() != null) {
                        d.this.cvB.clear();
                        d.this.cvB.addAll(fVar.getRows());
                        d.this.aY(d.this.cvB);
                        d.this.amY();
                        return;
                    }
                    d.this.amZ();
                }

                @Override // com.mimikko.common.network.c
                public void cE(boolean z) {
                    super.cE(z);
                    if (z) {
                        return;
                    }
                    d.this.amZ();
                }
            }, agL());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ano() {
        bam.d(getActivity(), this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    @SuppressLint({"CheckResult"})
    public void aY(@NonNull List<com.mimikko.common.bean.a> list) {
        final Set<String> eI = com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.eI(this.mContext);
        Observable.fromIterable(list).filter(new Predicate() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$Obk0UYxg6gEBn-nccIgtbgU39K8
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean a;
                a = d.a(eI, (com.mimikko.common.bean.a) obj);
                return a;
            }
        }).doOnNext(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$jLMAOBNCyH9osg-kfHWgo_YajM0
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ((com.mimikko.common.bean.a) obj).cD(true);
            }
        }).subscribe();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(Set set, com.mimikko.common.bean.a aVar) throws Exception {
        return !set.contains(aVar.getId());
    }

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
    }

    private void aU(List<com.mimikko.common.bean.a> list) {
        int currentItem;
        if (!isDestroyed() && (currentItem = this.bYc.getCurrentItem()) >= 0 && currentItem < this.cRZ.size()) {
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

    private void j(List<com.mimikko.common.bean.a> list, int i) {
        c.InterfaceC0065c interfaceC0065c = this.cvy.get(i);
        if (interfaceC0065c != null) {
            interfaceC0065c.aS(list);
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
            c.InterfaceC0065c valueAt = this.cvy.valueAt(i);
            if (valueAt != null) {
                valueAt.amP();
            }
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.b
    public <T extends c.a> void a(int i, @NonNull T t) {
        this.cvy.put(i, (c.InterfaceC0065c) t);
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.b
    @NonNull
    public List<com.mimikko.common.bean.a> amQ() {
        return this.cvB;
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.b
    public boolean ana() {
        return this.cvx;
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.d
    public boolean ane() {
        return this.cvT;
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.d
    public void gG(@NonNull String str) {
        com.mimikko.common.bean.a aVar;
        Iterator<com.mimikko.common.bean.a> it = this.cvB.iterator();
        while (true) {
            if (!it.hasNext()) {
                aVar = null;
                break;
            } else {
                aVar = it.next();
                if (TextUtils.equals(str, aVar.getId())) {
                    break;
                }
            }
        }
        bjm.d(TAG, "toggleSelectStatus banItem is=" + aVar);
        if (aVar == null) {
            return;
        }
        if (this.cvS.contains(str)) {
            this.cvS.remove(str);
        } else {
            this.cvS.add(str);
        }
        k(this.cvS, 0);
        k(this.cvS, aVar.Xs() + 1);
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.d
    @NonNull
    public List<String> anf() {
        return this.cvS;
    }

    private void k(List<String> list, int i) {
        c.InterfaceC0065c interfaceC0065c = this.cvy.get(i);
        if (interfaceC0065c != null) {
            interfaceC0065c.aW(list);
        }
    }

    private void dU(boolean z) {
        boolean z2;
        if (this.cvT == z) {
            return;
        }
        this.cvT = z;
        if (z) {
            z2 = false;
        } else {
            z2 = !this.cvS.isEmpty();
            this.cvS.clear();
        }
        ank();
        anl();
        for (int i = 0; i < this.cvy.size(); i++) {
            c.InterfaceC0065c valueAt = this.cvy.valueAt(i);
            if (valueAt != null) {
                if (z2) {
                    valueAt.aW(this.cvS);
                }
                valueAt.ec(this.cvT);
            }
        }
    }

    private void anl() {
        FragmentActivity activity = getActivity();
        if (activity == null) {
            return;
        }
        if (this.cvV == null) {
            this.cvV = (ViewGroup) activity.findViewById(bak.i.ban_menu_delete_container);
            this.cvW = (TextView) this.cvV.findViewById(bak.i.delete_btn);
            ((ViewGroup) this.cvW.getParent()).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$OI9yEwWjpaz1oTUsdg-PhuwrvSI
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    d.this.by(view);
                }
            });
            this.cvX = activity.findViewById(bak.i.navigation);
            int skinThemeColor = bja.auY().getSkinThemeColor();
            this.cvW.setTextColor(skinThemeColor);
            bhs.a(this.cvW, skinThemeColor);
        }
        if (this.cvT) {
            this.cvV.setVisibility(0);
            this.cvV.setAlpha(0.0f);
            this.cvV.setTranslationY(bgt.dip2px(this.mContext, 48.0f));
            this.cvV.animate().alpha(1.0f).translationY(0.0f);
            this.cvX.animate().alpha(0.0f);
            return;
        }
        this.cvV.animate().alpha(0.0f).translationY(bgt.dip2px(this.mContext, 48.0f)).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$iCpBvk6v4JNF83HtYt92gvrxLEc
            @Override // java.lang.Runnable
            public final void run() {
                d.this.ann();
            }
        });
        this.cvX.setVisibility(0);
        this.cvX.animate().alpha(1.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void by(View view) {
        anm();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ann() {
        this.cvV.setVisibility(8);
    }

    @SuppressLint({"CheckResult"})
    private void anm() {
        if (this.cvS.isEmpty()) {
            bht.a(this.mContext, "未选择任何番剧");
        } else {
            com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.a(this.mContext, this.cvS, new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$uEG9Vl-O_UUaUQ5uWV3Jewr3E5A
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    d.this.ba((List) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ba(List list) throws Exception {
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIF, (Object) 2);
        dU(false);
    }

    @Override // def.bfv
    public boolean kR() {
        if (this.cvT) {
            dU(false);
            return true;
        }
        return super.kR();
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIF, XW = EventThread.MAIN_THREAD)
    @SuppressLint({"CheckResult"})
    public void lW(int i) {
        if (i == 2) {
            Observable.just(this.mContext.getApplicationContext()).map(new Function() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$Xpdn6osP2Ij4WLnHnUSChh4wEFs
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    return com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.eH((Context) obj);
                }
            }).compose(agL()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$d$rBi2xbfx2iK7R9dGn0peMsLe3bU
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    d.this.aZ((List) obj);
                }
            });
        } else if (this.cRW) {
            and();
        } else {
            this.cqm = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aZ(List list) throws Exception {
        Iterator<com.mimikko.common.bean.a> it = this.cvB.iterator();
        while (it.hasNext()) {
            if (!list.contains(it.next().getId())) {
                it.remove();
            }
        }
        aU(this.cvB);
    }
}
