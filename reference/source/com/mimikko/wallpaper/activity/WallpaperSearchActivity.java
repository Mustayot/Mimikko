package com.mimikko.wallpaper.activity;

import android.content.Context;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.google.android.flexbox.FlexboxLayout;
import com.mimikko.common.bean.b;
import com.mimikko.common.bean.d;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.a;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.wallpaper.activity.WallpaperSearchActivity;
import com.mimikko.wallpaper.adapters.WallpaperSearchHistoryAdapter;
import def.atr;
import def.bja;
import def.bmh;
import def.bmi;
import def.bmj;
import def.bml;
import def.bmo;
import def.ff;
import def.ib;
import def.ij;
import io.reactivex.Observable;
import io.reactivex.disposables.CompositeDisposable;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@ff(path = "/wallpaper/search")
/* loaded from: classes2.dex */
public class WallpaperSearchActivity extends BaseSkinActivity {
    private CompositeDisposable cbp = new CompositeDisposable();
    private EditText ciP;
    private View dwZ;
    private bmi dwj;
    private TextView dxa;
    private LinearLayout dxb;
    private List<String> dxc;
    private WallpaperSearchHistoryAdapter dxd;
    private FlexboxLayout dxe;
    private List<String> dxf;
    private c<f<b>> dxg;
    private boolean flag;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return bmh.l.activity_new_wallpaper_search;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return bmh.l.common_search_toolbar;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        ((ImageView) this.dwZ.findViewById(bmh.i.delete)).setColorFilter(i4);
        ((TextView) this.dwZ.findViewById(bmh.i.text_hint)).setTextColor(i4);
        this.dxa.setTextColor(ContextCompat.getColor(this, bmh.f.white));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        fF(false);
        this.dxc = bmo.hE(this);
        this.ciP.setText("");
        this.dxd.setNewData(this.dxc);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (this.mRecyclerView.getVisibility() == 0) {
            fF(false);
        } else {
            super.onBackPressed();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, skin.support.widget.g
    public void aeq() {
        super.aeq();
    }

    /* renamed from: com.mimikko.wallpaper.activity.WallpaperSearchActivity$1, reason: invalid class name */
    class AnonymousClass1 extends c<f<b>> {
        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
        }

        AnonymousClass1(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            WallpaperSearchActivity.this.cbp.add(XI());
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(f<b> fVar) {
            WallpaperSearchActivity.this.dxf = new ArrayList();
            if (fVar.getRows() != null) {
                ib.c(fVar.getRows()).f(new ij() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchActivity$1$fZFxq5Ye8lyBks3_w7ylB9n9TyQ
                    @Override // def.ij
                    public final void accept(Object obj) {
                        WallpaperSearchActivity.AnonymousClass1.this.a((b) obj);
                    }
                });
            }
            Collections.reverse(WallpaperSearchActivity.this.dxf);
            bja auY = bja.auY();
            if (auY.avd()) {
                bmj.a(WallpaperSearchActivity.this, WallpaperSearchActivity.this.dxf, WallpaperSearchActivity.this.dxe, auY.getSkinThemeColor());
            } else {
                bmj.a(WallpaperSearchActivity.this, WallpaperSearchActivity.this.dxf, WallpaperSearchActivity.this.dxe, ContextCompat.getColor(WallpaperSearchActivity.this, bmh.f.colorPrimary));
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(b bVar) {
            WallpaperSearchActivity.this.dxf.add(bVar.Xz());
        }
    }

    private void aDl() {
        this.dxg = new AnonymousClass1(this);
    }

    private void f(Observable<d<f<b>>> observable) {
        a.a(observable, this.dxg);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dxb = (LinearLayout) kf(bmh.i.search_root);
        this.dxe = (FlexboxLayout) kf(bmh.i.hotRecyclerView);
        this.mRecyclerView = (RecyclerView) kf(bmh.i.search_history_recycler_view);
        this.dxa = (TextView) kf(bmh.i.hot_key_hint);
        this.ciP = this.cvU.getSearchEditText();
        this.ciP.setHint(bmh.p.wallpaper_search);
        d(this.ciP);
        this.dxd = new WallpaperSearchHistoryAdapter(this, this.dxc);
        this.dwZ = LayoutInflater.from(this).inflate(bmh.l.item_wallpaper_history_foot, (ViewGroup) null, false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.gravity = 1;
        layoutParams.setMargins(0, 20, 0, 0);
        this.dwZ.setLayoutParams(layoutParams);
        this.dwZ.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchActivity$1f-aucSFDZWP-RU-Af52nKRJxgo
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WallpaperSearchActivity.this.aK(view);
            }
        });
        this.dxd.addFooterView(this.dwZ);
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        this.mRecyclerView.setAdapter(this.dxd);
        this.dwj = (bmi) a.cl(this).create(bmi.class);
        aDl();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aK(View view) {
        bmo.hF(this);
        this.dxd.notifyDataSetChanged();
        this.dxc.clear();
        fF(false);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        f(this.dwj.bz(0, 8));
        bml.hv(this);
        this.dxc = bmo.hE(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        finish();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.cvU.setCancelOnClickListener(new View.OnClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchActivity$iQ6Wr3ZkRygnI_IJEs9o8gFRpEo
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WallpaperSearchActivity.this.aL(view);
            }
        });
        this.ciP.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchActivity$jzy7ykHu7eVqmlPJYzrguGMYjrM
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                boolean c;
                c = WallpaperSearchActivity.this.c(textView, i, keyEvent);
                return c;
            }
        });
        this.ciP.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchActivity$r0WXHT9Agts__p0k9GevI_fSb2w
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WallpaperSearchActivity.this.aT(view);
            }
        });
        this.dxd.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSearchActivity$DRjBQKl1OllA4ZQ_qbQlDbf348M
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemChildClickListener
            public final void onItemChildClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                WallpaperSearchActivity.this.s(baseQuickAdapter, view, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean c(TextView textView, int i, KeyEvent keyEvent) {
        if (i == 3) {
            lL(this.ciP.getText().toString().trim());
        }
        this.flag = true;
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aT(View view) {
        if (this.flag) {
            this.flag = false;
        } else if (this.dxc.size() > 0) {
            this.dxc = bmo.hE(this);
            fF(true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void s(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        if (view.getId() == bmh.i.clean_area) {
            bmo.Y(this, i);
            baseQuickAdapter.remove(i);
            if (baseQuickAdapter.getData().size() == 0) {
                this.dwZ.setVisibility(8);
                this.dxb.setVisibility(0);
                return;
            }
            return;
        }
        String str = this.dxc.get(i);
        bmo.Y(this, i);
        lL(str);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.cbp.clear();
    }

    private void fF(boolean z) {
        if (z) {
            this.mRecyclerView.setVisibility(0);
            this.dxb.setVisibility(8);
        } else {
            this.mRecyclerView.setVisibility(8);
            this.dxb.setVisibility(0);
        }
    }

    private void lL(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        bmo.au(this, str);
        this.dxd.notifyDataSetChanged();
        atr.XL().eA("/wallpaper/searchresult").Q("keyword", str).cn(this);
    }

    private void d(EditText editText) {
        editText.setFocusable(true);
        editText.setFocusableInTouchMode(true);
        editText.requestFocus();
        getWindow().setSoftInputMode(4);
    }
}
