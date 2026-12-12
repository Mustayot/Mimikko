package com.mimikko.mimikkoui.information_feature.function.news;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentManager;
import android.support.v4.app.FragmentPagerAdapter;
import android.support.v4.content.ContextCompat;
import android.support.v4.view.ViewPager;
import android.text.TextUtils;
import android.view.View;
import com.mimikko.mimikkoui.information_feature.beans.TabModel;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.information_feature.function.news.b;
import com.mimikko.mimikkoui.toolkit.widget.MTabLayout;
import com.trello.rxlifecycle2.android.FragmentEvent;
import def.axy;
import def.aya;
import def.bgl;
import def.bgw;
import def.bja;
import def.bjo;
import def.bjq;
import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import def.zx;
import java.util.ArrayList;
import java.util.List;
import kotlin.an;
import kotlin.collections.t;
import kotlin.s;

/* compiled from: AllNewsTypesFragment.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\b\u0018\u0000  2\u00020\u0001:\u0002 !B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u000e\u001a\u00020\u000fH\u0016J\b\u0010\u0010\u001a\u00020\u0011H\u0014J\b\u0010\u0012\u001a\u00020\u000fH\u0002J\u0012\u0010\u0013\u001a\u00020\u000f2\b\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0016J\u001a\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u00182\b\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0014J\u000e\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00070\u001aH\u0002J\u0016\u0010\u001b\u001a\u00020\u000f2\f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00070\u001aH\u0002J\u0010\u0010\u001d\u001a\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u0004H\u0016J\b\u0010\u001f\u001a\u00020\u000fH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000¨\u0006\""}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/news/AllNewsTypesFragment;", "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/fragments/RxBasePageFragment;", "()V", "mHasLocalInfo", "", "mRowsBeanList", "", "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;", "mSharePreference", "Landroid/content/SharedPreferences;", "mTabLayout", "Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;", "mViewPager", "Landroid/support/v4/view/ViewPager;", "fetchData", "", "getLayoutId", "", "initThemeColor", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onViewInitiated", "view", "Landroid/view/View;", "readNewsTypeFromLocal", "", "saveNewsTypeToLocal", "list", "setUserVisibleHint", "isVisibleToUser", "updateLocalNewTabInfo", "Companion", "NewsTabFragmentPageAdapter", "information_feature_release"}, k = 1)
/* loaded from: classes2.dex */
public final class a extends bjq {

    @cka
    public static final String TAG = "AllNewsTypesFragment";

    @cka
    public static final String ciF = "news_type_json";
    public static final C0055a ciG = new C0055a(null);
    private ViewPager bYc;
    private List<TabModel.RowsBean> ciB = new ArrayList();
    private boolean ciC = true;
    private MTabLayout ciD;
    private SharedPreferences ciE;

    @cka
    public static final /* synthetic */ ViewPager c(a aVar) {
        ViewPager viewPager = aVar.bYc;
        if (viewPager == null) {
            bzs.nd("mViewPager");
        }
        return viewPager;
    }

    /* compiled from: AllNewsTypesFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0006"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/news/AllNewsTypesFragment$Companion;", "", "()V", "NEWS_TYPE_KEY", "", "TAG", "information_feature_release"}, k = 1)
    /* renamed from: com.mimikko.mimikkoui.information_feature.function.news.a$a, reason: collision with other inner class name */
    public static final class C0055a {
        private C0055a() {
        }

        public /* synthetic */ C0055a(bzf bzfVar) {
            this();
        }
    }

    @Override // def.bfw
    public void ahz() {
        bgl.d(TAG, " in fetchData...");
        List<TabModel.RowsBean> ahC = ahC();
        this.ciB.clear();
        this.ciB.addAll(ahC);
        this.ciC = !this.ciB.isEmpty();
        if (this.ciC) {
            ViewPager viewPager = this.bYc;
            if (viewPager == null) {
                bzs.nd("mViewPager");
            }
            FragmentManager fragmentManager = getFragmentManager();
            if (fragmentManager == null) {
                bzs.aPe();
            }
            bzs.f(fragmentManager, "fragmentManager!!");
            viewPager.setAdapter(new b(fragmentManager, this.ciB));
        }
        ahB();
    }

    @Override // def.bfw, android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        View view;
        super.setUserVisibleHint(z);
        if (!z || (view = getView()) == null) {
            return;
        }
        view.post(new d());
    }

    /* compiled from: AllNewsTypesFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    static final class d implements Runnable {
        d() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            Context context = a.this.getContext();
            if (context == null) {
                throw new an("null cannot be cast to non-null type android.app.Activity");
            }
            aya.b((Activity) context, a.this);
        }
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return c.l.fragment_common_type_news;
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onCreate(@ckb Bundle bundle) {
        super.onCreate(bundle);
        SharedPreferences gI = bjo.gI(getContext());
        bzs.f(gI, "PreferenceUtils.getNormalPreferences(context)");
        this.ciE = gI;
    }

    @Override // def.bfw
    protected void a(@cka View view, @ckb Bundle bundle) {
        bzs.j(view, "view");
        super.a(view, bundle);
        View findViewById = view.findViewById(c.i.news_common_type_view_page);
        bzs.f(findViewById, "view.findViewById(R.id.news_common_type_view_page)");
        this.bYc = (ViewPager) findViewById;
        View findViewById2 = view.findViewById(c.i.news_common_type_tab_layout);
        bzs.f(findViewById2, "view.findViewById(R.id.n…s_common_type_tab_layout)");
        this.ciD = (MTabLayout) findViewById2;
        MTabLayout mTabLayout = this.ciD;
        if (mTabLayout == null) {
            bzs.nd("mTabLayout");
        }
        ViewPager viewPager = this.bYc;
        if (viewPager == null) {
            bzs.nd("mViewPager");
        }
        mTabLayout.setupWithViewPager(viewPager);
        ahA();
    }

    private final void ahA() {
        int i;
        bja auY = bja.auY();
        bzs.f(auY, "SkinManager.getInstance()");
        boolean avd = auY.avd();
        Context context = getContext();
        if (context == null) {
            bzs.aPe();
        }
        if (avd) {
            i = c.f.contentBackgroundWhite_custom;
        } else {
            i = c.f.contentBackgroundWhite;
        }
        int color = ContextCompat.getColor(context, i);
        MTabLayout mTabLayout = this.ciD;
        if (mTabLayout == null) {
            bzs.nd("mTabLayout");
        }
        mTabLayout.setBackgroundColor(color);
        int i2 = avd ? R.color.white : c.f.textColorGrayDark;
        MTabLayout mTabLayout2 = this.ciD;
        if (mTabLayout2 == null) {
            bzs.nd("mTabLayout");
        }
        int color2 = ContextCompat.getColor(this.mContext, i2);
        bja auY2 = bja.auY();
        bzs.f(auY2, "SkinManager.getInstance()");
        mTabLayout2.setTabTextColors(color2, auY2.getSkinThemeColor());
        MTabLayout mTabLayout3 = this.ciD;
        if (mTabLayout3 == null) {
            bzs.nd("mTabLayout");
        }
        bja auY3 = bja.auY();
        bzs.f(auY3, "SkinManager.getInstance()");
        mTabLayout3.setSelectedTabIndicatorColor(auY3.getSkinThemeColor());
    }

    /* compiled from: AllNewsTypesFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0016¨\u0006\u0006"}, aMD = {"com/mimikko/mimikkoui/information_feature/function/news/AllNewsTypesFragment$updateLocalNewTabInfo$allNewsObserver$1", "Lcom/mimikko/common/network/BaseObserver;", "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;", "onSuccess", "", "data", "information_feature_release"}, k = 1)
    public static final class e extends com.mimikko.common.network.c<TabModel> {
        e(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(@ckb TabModel tabModel) {
            if (tabModel == null || tabModel.getRows().size() == 0) {
                return;
            }
            List<TabModel.RowsBean> rows = tabModel.getRows();
            bzs.f(rows, "data.rows");
            List<TabModel.RowsBean> list = rows;
            ArrayList arrayList = new ArrayList(t.a(list, 10));
            for (TabModel.RowsBean rowsBean : list) {
                TabModel.RowsBean rowsBean2 = new TabModel.RowsBean();
                bzs.f(rowsBean, "it");
                rowsBean2.setCreationDate(rowsBean.getCreationDate());
                rowsBean2.setNewsTypeId(rowsBean.getNewsTypeId());
                rowsBean2.setNewsTypeName(rowsBean.getNewsTypeName());
                arrayList.add(rowsBean2);
            }
            ArrayList arrayList2 = arrayList;
            if (!bzs.n(a.this.ciB, arrayList2)) {
                bgl.d(a.TAG, "updateLocalNewTabInfo new tabs has changed: old=" + a.this.ciB + ", new=" + arrayList2);
                a.this.ciB.clear();
                a.this.ciB.addAll(arrayList2);
                a.this.aq(arrayList2);
            }
            if (a.this.ciC) {
                return;
            }
            ViewPager c = a.c(a.this);
            FragmentManager fragmentManager = a.this.getFragmentManager();
            if (fragmentManager == null) {
                bzs.aPe();
            }
            bzs.f(fragmentManager, "fragmentManager!!");
            c.setAdapter(new b(fragmentManager, a.this.ciB));
        }
    }

    private final void ahB() {
        axy axyVar = (axy) com.mimikko.common.network.a.cl(getContext()).create(axy.class);
        com.mimikko.common.network.a.a(axyVar.bo(0, 10), new e(getContext()), az(FragmentEvent.DESTROY));
    }

    private final List<TabModel.RowsBean> ahC() {
        SharedPreferences sharedPreferences = this.ciE;
        if (sharedPreferences == null) {
            bzs.nd("mSharePreference");
        }
        String string = sharedPreferences.getString(ciF, null);
        if (TextUtils.isEmpty(string)) {
            string = bgw.I(this.mContext, c.n.news_type);
        }
        Object c2 = new com.google.gson.e().c(string, new c().fb());
        bzs.f(c2, "Gson().fromJson(json, type)");
        return (List) c2;
    }

    /* compiled from: AllNewsTypesFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00020\u0001¨\u0006\u0004"}, aMD = {"com/mimikko/mimikkoui/information_feature/function/news/AllNewsTypesFragment$readNewsTypeFromLocal$type$1", "Lcom/google/gson/reflect/TypeToken;", "Ljava/util/ArrayList;", "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;", "information_feature_release"}, k = 1)
    public static final class c extends zx<ArrayList<TabModel.RowsBean>> {
        c() {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void aq(List<? extends TabModel.RowsBean> list) {
        String W = new com.google.gson.e().W(list);
        SharedPreferences sharedPreferences = this.ciE;
        if (sharedPreferences == null) {
            bzs.nd("mSharePreference");
        }
        sharedPreferences.edit().putString(ciF, W).apply();
    }

    /* compiled from: AllNewsTypesFragment.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\r\n\u0000\u0018\u00002\u00020\u0001B\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0002\u0010\u0007J\b\u0010\f\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\rH\u0016J\u0012\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0010\u001a\u00020\rH\u0016R.\u0010\b\u001a\"\u0012\f\u0012\n \n*\u0004\u0018\u00010\u00060\u00060\tj\u0010\u0012\f\u0012\n \n*\u0004\u0018\u00010\u00060\u0006`\u000bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0013"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/news/AllNewsTypesFragment$NewsTabFragmentPageAdapter;", "Landroid/support/v4/app/FragmentPagerAdapter;", "fragmentManager", "Landroid/support/v4/app/FragmentManager;", "data", "", "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;", "(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V", "mData", "Ljava/util/ArrayList;", "kotlin.jvm.PlatformType", "Lkotlin/collections/ArrayList;", "getCount", "", "getItem", "Landroid/support/v4/app/Fragment;", "position", "getPageTitle", "", "information_feature_release"}, k = 1)
    public static final class b extends FragmentPagerAdapter {
        private final ArrayList<TabModel.RowsBean> ciH;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b(@cka FragmentManager fragmentManager, @cka List<? extends TabModel.RowsBean> list) {
            super(fragmentManager);
            bzs.j(fragmentManager, "fragmentManager");
            bzs.j(list, "data");
            this.ciH = new ArrayList<>(list);
        }

        @Override // android.support.v4.app.FragmentPagerAdapter
        @cka
        public Fragment getItem(int i) {
            b.a aVar = com.mimikko.mimikkoui.information_feature.function.news.b.ciN;
            TabModel.RowsBean rowsBean = this.ciH.get(i);
            bzs.f(rowsBean, "mData[position]");
            String newsTypeId = rowsBean.getNewsTypeId();
            bzs.f(newsTypeId, "mData[position].newsTypeId");
            return aVar.gk(newsTypeId);
        }

        @Override // android.support.v4.view.PagerAdapter
        public int getCount() {
            return this.ciH.size();
        }

        @Override // android.support.v4.view.PagerAdapter
        @ckb
        public CharSequence getPageTitle(int i) {
            TabModel.RowsBean rowsBean = this.ciH.get(i);
            bzs.f(rowsBean, "mData[position]");
            return rowsBean.getNewsTypeName();
        }
    }
}
