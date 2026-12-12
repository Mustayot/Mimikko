package com.mimikko.wallpaper.activity;

import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Rect;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.SwitchCompat;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.utils.e;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.b;
import com.mimikko.mimikkoui.toolkit.widget.SwitchButton;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.wallpaper.adapters.WallpaperSettingRandomAdapter;
import com.mimikko.wallpaper.adapters.WallpaperSettingWeeklyAdapter;
import com.mimikko.wallpaper.beans.PositionWallpaper;
import def.ati;
import def.aux;
import def.bbt;
import def.bfz;
import def.bgq;
import def.bgt;
import def.bgw;
import def.bhk;
import def.bhs;
import def.bim;
import def.bjm;
import def.bmh;
import def.bmm;
import def.bmo;
import def.ff;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.disposables.Disposable;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import io.reactivex.schedulers.Schedulers;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

@ff(path = "/wallpaper/setting")
/* loaded from: classes2.dex */
public class WallpaperSettingActivity extends BaseSkinActivity {
    private static final String TAG = "WallpaperSettingActivity";
    public static boolean dxn = bmo.dxn;
    private static final long dxo = 200;
    private ImageView dxA;
    private Disposable dxB;
    private RelativeLayout dxC;
    private SwitchButton dxD;
    private SwitchButton dxE;
    private String[] dxp = {"周一", "周二", "周三", "周四", "周五", "周六", "周日"};
    private WallpaperSettingWeeklyAdapter dxq;
    private WallpaperSettingRandomAdapter dxr;
    private TextView dxs;
    private TextView dxt;
    private TextView dxu;
    private LinearLayout dxv;
    private LinearLayout dxw;
    private RecyclerView dxx;
    private RecyclerView dxy;
    private ImageView dxz;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return bmh.l.activity_wallpaper_setting;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dxs.setTextColor(ContextCompat.getColor(this, bmh.f.textColorWhite_custom));
        this.dxt.setTextColor(ContextCompat.getColor(this, bmh.f.textColorWhite_custom));
        this.dxu.setTextColor(ContextCompat.getColor(this, bmh.f.textColorWhite_custom));
        this.dxv.setBackgroundColor(ContextCompat.getColor(this, bmh.f.contentBackgroundWhite_custom));
        this.dxw.setBackgroundColor(ContextCompat.getColor(this, bmh.f.contentBackgroundWhite_custom));
        bhs.a(this.dxD, i, false);
        bhs.a(this.dxE, i, false);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        this.dxs = (TextView) findViewById(bmh.i.localwall).findViewById(bmh.i.label);
        this.dxt = (TextView) findViewById(bmh.i.open_weekly_tip);
        this.dxu = (TextView) findViewById(bmh.i.open_random_tip);
        this.dxs.setTextColor(ContextCompat.getColor(this, bmh.f.textColorBlackTint));
        this.dxt.setTextColor(ContextCompat.getColor(this, bmh.f.textColorBlackTint));
        this.dxu.setTextColor(ContextCompat.getColor(this, bmh.f.textColorBlackTint));
        this.dxv = (LinearLayout) findViewById(bmh.i.my_wallpaper_pannel);
        this.dxw = (LinearLayout) findViewById(bmh.i.wallpaper_setting_open);
        this.dxD = (SwitchButton) findViewById(bmh.i.random_wallswitch);
        this.dxE = (SwitchButton) findViewById(bmh.i.weekly_wallswitch);
        this.dxx = (RecyclerView) findViewById(bmh.i.weekly_recyclerview);
        this.dxy = (RecyclerView) findViewById(bmh.i.random_recyclerview);
        e.k(this);
        this.dxx.setLayoutManager(new LinearLayoutManager(this, 0, false));
        this.dxy.setLayoutManager(new LinearLayoutManager(this, 0, false));
        this.dxq = new WallpaperSettingWeeklyAdapter(this);
        this.dxr = new WallpaperSettingRandomAdapter(this);
        this.dxx.setAdapter(this.dxq);
        this.dxy.setAdapter(this.dxr);
        this.dxx.addItemDecoration(new a(bgt.dip2px(this, 4.0f)));
        this.dxy.addItemDecoration(new a(bgt.dip2px(this, 4.0f)));
        this.dxz = (ImageView) findViewById(bmh.i.image_weekly_tip);
        this.dxA = (ImageView) findViewById(bmh.i.image_random_tip);
        this.dxC = (RelativeLayout) findViewById(bmh.i.random_switcharea);
        boolean hA = bmo.hA(this);
        this.dxE.setChecked(hA);
        this.dxx.setVisibility(hA ? 0 : 8);
        boolean z = dxn && bmo.hB(this);
        this.dxD.setChecked(z);
        this.dxy.setVisibility(z ? 0 : 8);
        if (!dxn) {
            this.dxA.setEnabled(false);
            this.dxD.setEnabled(false);
            this.dxC.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$CzBICrIuctXd0EauL1T6gGXzPfQ
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WallpaperSettingActivity.this.aK(view);
                }
            });
        }
        getWindow().getDecorView().post(new Runnable() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$oVKVCKKeN3TXuO0uYsyuUCXvEIs
            @Override // java.lang.Runnable
            public final void run() {
                WallpaperSettingActivity.this.acb();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aK(View view) {
        lM(getString(bmh.p.scroll_wallpaper_not_enable_tip));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acb() {
        bmm.av(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        aDm();
        aDn();
    }

    private void aDm() {
        ArrayList arrayList = new ArrayList();
        List<String> hC = bmo.hC(this);
        for (int i = 0; i < 7; i++) {
            arrayList.add(new PositionWallpaper(this.dxp[i], hC.get(i)));
        }
        this.dxq.addData((Collection) arrayList);
    }

    private void aDn() {
        ArrayList arrayList = new ArrayList();
        List<String> hD = bmo.hD(this);
        for (int i = 0; i < 7; i++) {
            arrayList.add(new PositionWallpaper(Integer.toString(i), hD.get(i)));
        }
        this.dxr.addData((Collection) arrayList);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        kf(bmh.i.localwall).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$NQSqapGUaGl4Cs04ccWo6ZIpYEI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WallpaperSettingActivity.this.aU(view);
            }
        });
        this.dxE.setOnCheckedChangeListener(new SwitchButton.a() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$fZjncZ1ZNABn2V64iwHyvfuHyoo
            @Override // com.mimikko.mimikkoui.toolkit.widget.SwitchButton.a
            public final void onCheckedChanged(SwitchButton switchButton, boolean z) {
                WallpaperSettingActivity.this.c(switchButton, z);
            }
        });
        this.dxD.setOnCheckedChangeListener(new SwitchButton.a() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$ShEUJQXuRDJoLbcZD34eqIcOhd0
            @Override // com.mimikko.mimikkoui.toolkit.widget.SwitchButton.a
            public final void onCheckedChanged(SwitchButton switchButton, boolean z) {
                WallpaperSettingActivity.this.b(switchButton, z);
            }
        });
        this.dxq.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$oojqw06VDWgAw3jbHiRF26ayYug
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemChildClickListener
            public final void onItemChildClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                WallpaperSettingActivity.this.n(baseQuickAdapter, view, i);
            }
        });
        this.dxr.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$oJ2IdVf7lWCJs5zjYPgI0ZIwENU
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemChildClickListener
            public final void onItemChildClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                WallpaperSettingActivity.this.t(baseQuickAdapter, view, i);
            }
        });
        this.dxz.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$kJnZsMnKwj-35se_G59mbQTYjxs
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WallpaperSettingActivity.this.aP(view);
            }
        });
        this.dxA.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$NhlrdkgLHVZkj46Ea8EbRfXRN30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WallpaperSettingActivity.this.aO(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.APP_GALLERY");
        try {
            List<ResolveInfo> queryIntentActivities = getPackageManager().queryIntentActivities(intent, 0);
            if (queryIntentActivities.size() <= 1) {
                startActivity(intent);
            } else {
                String str = queryIntentActivities.get(0).activityInfo.packageName;
                Intent intent2 = new Intent("android.intent.action.MAIN");
                intent2.addCategory("android.intent.category.LAUNCHER");
                intent2.setPackage(str);
                startActivity(intent2);
            }
        } catch (Exception e) {
            bjm.e(TAG, "startActivityThrowable", e);
            Intent intent3 = new Intent("android.intent.action.VIEW");
            intent3.setType(aux.bSd);
            startActivity(intent3);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(SwitchButton switchButton, boolean z) {
        if (dxn) {
            fG(z);
        } else if (z) {
            this.dxx.setVisibility(0);
            bmo.r(this, true);
        } else {
            this.dxx.setVisibility(8);
            bmo.r(this, false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(SwitchButton switchButton, boolean z) {
        if (dxn) {
            fH(z);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void n(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        if (view.getId() == bmh.i.weekclear) {
            String str = bmo.hC(this).get(i);
            bmo.W(this, i);
            if (!bmo.at(this, str)) {
                bgw.deleteFile(str);
            }
            this.dxq.setData(i, new PositionWallpaper(this.dxp[i], ""));
            return;
        }
        px(i + 12310);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void t(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        if (view.getId() == bmh.i.weekclear) {
            String str = bmo.hD(this).get(i);
            bmo.X(this, i);
            if (!bmo.at(this, str)) {
                bgw.deleteFile(str);
            }
            this.dxr.setData(i, new PositionWallpaper(this.dxp[i], ""));
            return;
        }
        px(i + 22310);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aP(View view) {
        lM(getString(bmh.p.wallpaper_weekly_tip));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aO(View view) {
        lM(getString(bmh.p.wallpaper_random_tip));
    }

    @Override // com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
    }

    private void lM(String str) {
        new bfz.a(this).nM(bmh.p.wallpaper_tip).n(str).b(bmh.p.wallpaper_i_see, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void px(int i) {
        ((bbt) ((bbt) b.O(this).aqk().ep(true).hp("选择壁纸")).my(i)).start();
    }

    private void fG(boolean z) {
        this.dxx.setVisibility(z ? 0 : 8);
        bmo.r(this, z);
        if (z && this.dxD.isChecked()) {
            this.dxD.setChecked(false);
            this.dxy.setVisibility(z ? 8 : 0);
            bmo.s(this, false);
        }
    }

    private void fH(boolean z) {
        this.dxy.setVisibility(z ? 0 : 8);
        bmo.s(this, z);
        if (z && this.dxE.isChecked()) {
            this.dxE.setChecked(!z);
            this.dxx.setVisibility(z ? 8 : 0);
            bmo.r(this, !z);
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            return;
        }
        super.onBackPressed();
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        ArrayList<AlbumFile> k;
        if (intent == null || (k = b.k(intent)) == null || k.size() <= 0) {
            return;
        }
        int i3 = i / 10;
        final boolean z = i3 == 1231;
        final boolean z2 = i3 == 2231;
        if (z || z2) {
            final int i4 = i % 10;
            final String path = k.get(0).getPath();
            final String str = bgw.ga(this) + File.separator + ati.bJE;
            this.dxB = Observable.just(path).filter(new Predicate() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$WG0znp86GSfGpHqoLDcTEObrn8A
                @Override // io.reactivex.functions.Predicate
                public final boolean test(Object obj) {
                    boolean ih;
                    ih = bgw.ih((String) obj);
                    return ih;
                }
            }).map(new Function() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$t08xrUI5a5ra73o7icZcyl4LrR0
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    String n;
                    n = WallpaperSettingActivity.this.n(str, path, (String) obj);
                    return n;
                }
            }).filter(new Predicate() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$m9qWDCfq6oVJXE-9dfc9SWtipBw
                @Override // io.reactivex.functions.Predicate
                public final boolean test(Object obj) {
                    boolean lN;
                    lN = WallpaperSettingActivity.lN((String) obj);
                    return lN;
                }
            }).map(new Function() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    PositionWallpaper a2;
                    a2 = WallpaperSettingActivity.this.a(z, i4, z2, (String) obj);
                    return a2;
                }
            }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    WallpaperSettingActivity.this.a(z, i4, z2, (PositionWallpaper) obj);
                }
            }, new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperSettingActivity$VVvUxMsFXRqD90uzNRX5EDbKIK8
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    WallpaperSettingActivity.K((Throwable) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ String n(String str, String str2, String str3) throws Exception {
        String str4 = bgw.hw(bgw.getName(str3)) + ".webp";
        String str5 = str + File.separator + str4;
        if (bgw.ii(str5)) {
            return str5;
        }
        return bgw.a(bgq.b(BitmapFactory.decodeFile(str2), bhk.gl(this), bhk.gm(this)), str, str4, Bitmap.CompressFormat.WEBP);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean lN(String str) throws Exception {
        return !TextUtils.isEmpty(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ PositionWallpaper a(boolean z, int i, boolean z2, String str) throws Exception {
        String str2;
        if (z) {
            String str3 = bmo.hC(this).get(i);
            bmo.c(this, i, str);
            if (!bmo.at(this, str3)) {
                bgw.deleteFile(str3);
            }
            str2 = this.dxp[i];
        } else if (z2) {
            String str4 = bmo.hD(this).get(i);
            bmo.d(this, i, str);
            if (!bmo.at(this, str4)) {
                bgw.deleteFile(str4);
            }
            str2 = Integer.toString(i);
        } else {
            str2 = null;
        }
        return new PositionWallpaper(str2, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(boolean z, int i, boolean z2, PositionWallpaper positionWallpaper) throws Exception {
        if (z) {
            this.dxq.setData(i, positionWallpaper);
        } else if (z2) {
            this.dxr.setData(i, positionWallpaper);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void K(Throwable th) throws Exception {
        bjm.e(TAG, th);
        th.printStackTrace();
    }

    private void b(SwitchCompat switchCompat, int i) {
        ColorStateList hz = bim.hz(i);
        ColorStateList hA = bim.hA(i);
        switchCompat.setThumbTintList(hz);
        switchCompat.setTrackTintList(hA);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        if (this.dxB != null) {
            this.dxB.dispose();
        }
        super.onDestroy();
    }

    public class a extends RecyclerView.ItemDecoration {
        private int cqo;

        a(int i) {
            this.cqo = i;
        }

        @Override // android.support.v7.widget.RecyclerView.ItemDecoration
        public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
            rect.left = this.cqo;
        }
    }
}
