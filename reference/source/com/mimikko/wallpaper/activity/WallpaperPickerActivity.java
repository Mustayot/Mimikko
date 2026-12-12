package com.mimikko.wallpaper.activity;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Build;
import android.os.Handler;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import android.widget.TextView;
import android.widget.Toast;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.wallpaper.adapters.WallpaperPickerAdapter;
import com.mimikko.wallpaper.beans.Wallpaper;
import com.mimikko.wallpaper.view.PickerRecycleView;
import com.tbruyelle.rxpermissions2.b;
import def.ahz;
import def.ati;
import def.atp;
import def.atr;
import def.bgq;
import def.bgw;
import def.bhk;
import def.bhm;
import def.bjm;
import def.bmh;
import def.bmo;
import def.fc;
import def.ff;
import github.hellocsl.layoutmanager.gallery.GalleryLayoutManager;
import io.reactivex.Observable;
import io.reactivex.ObservableEmitter;
import io.reactivex.ObservableOnSubscribe;
import io.reactivex.Observer;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.disposables.CompositeDisposable;
import io.reactivex.disposables.Disposable;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import io.reactivex.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.concurrent.TimeUnit;

@ff(path = "/wallpaper/picker")
/* loaded from: classes2.dex */
public class WallpaperPickerActivity extends BaseSkinActivity {
    private static final String TAG = "WallpaperPickerActivity";
    public ArrayList<Wallpaper> dwE;
    private PickerRecycleView dwF;
    private GalleryLayoutManager dwG;
    private TextView dwH;
    private b dwI;
    private WallpaperPickerAdapter dwJ;
    private boolean dwK;
    private boolean dwL;
    private int dwO;
    private Disposable dwP;
    private Disposable dwQ;
    private Disposable dwR;
    private Disposable dwS;
    private Disposable dwT;
    private Disposable dwU;
    private Disposable dwV;
    private Handler handler;

    @fc(name = "position")
    public int position;
    private int[] dwM = {bmh.p.wallpaper_downloading_1, bmh.p.wallpaper_downloading_2, bmh.p.wallpaper_downloading_3};
    private int[] dwN = {bmh.p.wallpaper_setting_1, bmh.p.wallpaper_setting_2, bmh.p.wallpaper_setting_3};
    private CompositeDisposable dwW = new CompositeDisposable();

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return 0;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected boolean avs() {
        return true;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return bmh.l.activity_wallpaper_picker;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        avt();
        bhm.ac(this);
        bhm.ad(this);
        atr.XL().inject(this);
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setNavigationBarColor(ContextCompat.getColor(this, bmh.f.wp_navigation_bar_color));
        }
        this.dwF = (PickerRecycleView) kf(bmh.i.switcher);
        this.dwF.scrollToPosition(this.position);
        this.dwI = new b(this);
        this.dwG = new GalleryLayoutManager(0);
        this.dwG.a(new a());
        this.dwH = (TextView) kf(bmh.i.hint_text);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dwE = getIntent().getParcelableArrayListExtra("data_list");
        this.dwJ = new WallpaperPickerAdapter(this, this.dwE);
        this.dwF.setAdapter(this.dwJ);
        this.dwG.b(this.dwF, this.position);
        aDj();
        this.handler = new Handler();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.dwF.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.mimikko.wallpaper.activity.WallpaperPickerActivity.1
            @Override // android.support.v7.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i) {
                Context context = WallpaperPickerActivity.this.getContext();
                if ((context instanceof Activity) && ((Activity) context).isDestroyed()) {
                    return;
                }
                if (i == 0 || i == 1) {
                    com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().gx(WallpaperPickerActivity.this.getContext());
                } else {
                    com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().gy(WallpaperPickerActivity.this.getContext());
                }
            }
        });
        this.dwQ = ahz.af(kf(bmh.i.share_textview)).throttleFirst(500L, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).filter(new Predicate() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$kUGuhmSKHo08ZviGsQX3-QWTGQU
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean aT;
                aT = WallpaperPickerActivity.this.aT(obj);
                return aT;
            }
        }).compose(this.dwI.o("android.permission.ACCESS_NETWORK_STATE")).map(new Function() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$mr5QSARhlYYM6V0N9JFLarsIEBU
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Wallpaper l;
                l = WallpaperPickerActivity.this.l((Boolean) obj);
                return l;
            }
        }).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$n9EQ38c4Op95RsiO6p4q7iPnZfg
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                WallpaperPickerActivity.this.c((Wallpaper) obj);
            }
        }, $$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY.INSTANCE);
        this.dwW.add(this.dwQ);
        this.dwR = ahz.af(kf(bmh.i.download_picker_textview)).throttleFirst(500L, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).filter(new Predicate() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$MyG3xkLcFZdV0opzmeSEfvZpfSs
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean bl;
                bl = WallpaperPickerActivity.this.bl(obj);
                return bl;
            }
        }).compose(this.dwI.o("android.permission.WRITE_EXTERNAL_STORAGE")).map(new Function() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$vjSyY2JUtlz9dMK9JomYipp_I_c
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Wallpaper k;
                k = WallpaperPickerActivity.this.k((Boolean) obj);
                return k;
            }
        }).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$6i3QoE9_nFTxe9sI5SVvdsAu63s
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                WallpaperPickerActivity.this.b((Wallpaper) obj);
            }
        }, new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$egsoPf1rQZil7YGNvc3daEUWzec
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                WallpaperPickerActivity.this.J((Throwable) obj);
            }
        });
        this.dwW.add(this.dwR);
        this.dwS = ahz.af(kf(bmh.i.set_wallpaper_textview)).throttleFirst(500L, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).filter(new Predicate() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$HB8AztmUmQBpiLQFLcz88wAxW5Q
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean bk;
                bk = WallpaperPickerActivity.this.bk(obj);
                return bk;
            }
        }).compose(this.dwI.o("android.permission.WRITE_EXTERNAL_STORAGE", "android.permission.SET_WALLPAPER")).map(new Function() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$x6n7SXL0N-IgacvGXV2DWXI7ERU
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Wallpaper j;
                j = WallpaperPickerActivity.this.j((Boolean) obj);
                return j;
            }
        }).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$FjqIWMn0jWDamAEWJqbVZLoT_aU
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                WallpaperPickerActivity.this.a((Wallpaper) obj);
            }
        }, new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$ic-7uMmUAVzMll_r0FSD7O89L6k
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                WallpaperPickerActivity.this.I((Throwable) obj);
            }
        });
        this.dwG.a(new GalleryLayoutManager.d() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$QclsokfXFS80qlI2bfhUMYHP9bk
            @Override // github.hellocsl.layoutmanager.gallery.GalleryLayoutManager.d
            public final void onItemSelected(RecyclerView recyclerView, View view, int i) {
                WallpaperPickerActivity.this.a(recyclerView, view, i);
            }
        });
        this.dwW.add(this.dwS);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean aT(Object obj) throws Exception {
        return this.dwF.getScrollState() == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Wallpaper l(Boolean bool) throws Exception {
        if (bool.booleanValue()) {
            return this.dwJ.getItem(this.position);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(Wallpaper wallpaper) throws Exception {
        if (!bgw.ii(bmo.lP(wallpaper.getId()))) {
            kf(bmh.i.download_picker_textview).performClick();
            this.dwL = true;
        } else {
            atr.XL().eA("/share/main").Q("imagePath", bmo.lP(wallpaper.getId())).cn(this);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean bl(Object obj) throws Exception {
        return this.dwF.getScrollState() == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Wallpaper k(Boolean bool) throws Exception {
        if (bool.booleanValue()) {
            return this.dwJ.getItem(this.position);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(final Wallpaper wallpaper) throws Exception {
        this.dwP = Observable.interval(100L, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$uNHBgu_QYZY3mRSZr_Hu70Qkn0A
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                WallpaperPickerActivity.this.g((Long) obj);
            }
        });
        this.dwW.add(this.dwP);
        bmo.a(getContext(), wallpaper).observeOn(AndroidSchedulers.mainThread()).subscribe(new Observer<String>() { // from class: com.mimikko.wallpaper.activity.WallpaperPickerActivity.2
            @Override // io.reactivex.Observer
            public void onError(Throwable th) {
            }

            @Override // io.reactivex.Observer
            public void onSubscribe(Disposable disposable) {
                WallpaperPickerActivity.this.dwW.add(disposable);
            }

            @Override // io.reactivex.Observer
            /* renamed from: lK, reason: merged with bridge method [inline-methods] */
            public void onNext(String str) {
                WallpaperPickerActivity.this.r(str, true);
            }

            @Override // io.reactivex.Observer
            public void onComplete() {
                if (WallpaperPickerActivity.this.dwL) {
                    WallpaperPickerActivity.this.dwL = false;
                    atr.XL().eA("/share/main").Q("imagePath", bmo.lP(wallpaper.getId())).cn(WallpaperPickerActivity.this);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void g(Long l) throws Exception {
        this.dwO %= 3;
        this.dwH.setVisibility(0);
        this.dwH.setText(getString(this.dwM[this.dwO]));
        this.dwO++;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void J(Throwable th) throws Exception {
        Toast.makeText(getContext(), bmh.p.dowload_failed, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean bk(Object obj) throws Exception {
        return this.dwF.getScrollState() == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Wallpaper j(Boolean bool) throws Exception {
        if (bool.booleanValue()) {
            return this.dwJ.getItem(this.position);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Wallpaper wallpaper) throws Exception {
        bjm.d(TAG, "---RxView.clicks  subscribe---");
        if (!this.dwK) {
            this.dwP = Observable.interval(100L, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$AwHajQWW6qBgCjdNXeCq2IyiyEY
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    WallpaperPickerActivity.this.f((Long) obj);
                }
            });
            this.dwW.add(this.dwP);
            bmo.a(getContext(), wallpaper).observeOn(Schedulers.io()).doOnNext(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$meYma43csmmVp3z9YJpwRG4OW7M
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    WallpaperPickerActivity.this.lJ((String) obj);
                }
            }).observeOn(AndroidSchedulers.mainThread()).subscribe(new Observer<String>() { // from class: com.mimikko.wallpaper.activity.WallpaperPickerActivity.3
                @Override // io.reactivex.Observer
                public void onComplete() {
                }

                @Override // io.reactivex.Observer
                public void onSubscribe(Disposable disposable) {
                    WallpaperPickerActivity.this.dwW.add(disposable);
                }

                @Override // io.reactivex.Observer
                /* renamed from: lK, reason: merged with bridge method [inline-methods] */
                public void onNext(String str) {
                    WallpaperPickerActivity.this.r(str, false);
                }

                @Override // io.reactivex.Observer
                public void onError(Throwable th) {
                    WallpaperPickerActivity.this.dwH.setText(bmh.p.setting_failed);
                }
            });
        } else {
            if (wallpaper.getId().equals(bgw.hw(bgw.getName(bmo.hx(this))))) {
                J(getString(bmh.p.success_setting), 1000);
                return;
            }
            this.dwP = Observable.interval(100L, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$LIA25W5FqQO9QAlmFFnGToDBJjY
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    WallpaperPickerActivity.this.e((Long) obj);
                }
            });
            this.dwW.add(this.dwP);
            this.dwV = Observable.just(bmo.e(wallpaper)).observeOn(Schedulers.io()).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$E7EPblDZi54gC22i55RDe7ExzpU
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    WallpaperPickerActivity.this.lH((String) obj);
                }
            });
            this.dwW.add(this.dwV);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(Long l) throws Exception {
        bjm.e(TAG, "---interval---");
        this.dwO %= 3;
        this.dwH.setVisibility(0);
        this.dwH.setText(getString(this.dwM[this.dwO]));
        this.dwO++;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lJ(String str) throws Exception {
        bjm.d(TAG, "---doOnNext ---");
        if (TextUtils.isEmpty(str)) {
            return;
        }
        lH(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e(Long l) throws Exception {
        bjm.e(TAG, "---interval---");
        this.dwO %= 3;
        this.dwH.setVisibility(0);
        this.dwH.setText(getString(this.dwN[this.dwO]));
        this.dwO++;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void I(Throwable th) throws Exception {
        Toast.makeText(getContext(), bmh.p.setting_failed, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(RecyclerView recyclerView, View view, int i) {
        this.position = i;
        aDj();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.dwW.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void r(final String str, final boolean z) {
        this.dwO = 0;
        this.dwT = Observable.just(str).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$zQgRzRoIcsNGN4hdKfhB3gSJSP8
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                WallpaperPickerActivity.this.b(z, str, (String) obj);
            }
        }, $$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY.INSTANCE);
        this.dwW.add(this.dwT);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(boolean z, String str, String str2) throws Exception {
        aDj();
        if (z) {
            if (TextUtils.isEmpty(str)) {
                bjm.d(TAG, "---download_failed ---");
                J(getString(bmh.p.download_failed_short_tip), 500);
            } else {
                bjm.d(TAG, "---download_success_to ---");
                J(getString(bmh.p.download_success_to) + ati.bJA, 500);
            }
        }
        this.dwJ.notifyItemChanged(this.position);
    }

    private void J(String str, int i) {
        this.dwP.dispose();
        this.dwH.setText(str);
        this.dwH.setVisibility(0);
        this.handler.postDelayed(new Runnable() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$ulZ4bT9jIvg3oHA2DQ-SCdNDEjY
            @Override // java.lang.Runnable
            public final void run() {
                WallpaperPickerActivity.this.aDk();
            }
        }, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aDk() {
        this.dwH.setVisibility(8);
    }

    public void lH(final String str) {
        this.dwU = Observable.create(new ObservableOnSubscribe() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$LjSHHK3WQ10RKrRHB7JtkIN96mM
            @Override // io.reactivex.ObservableOnSubscribe
            public final void subscribe(ObservableEmitter observableEmitter) {
                WallpaperPickerActivity.this.a(str, observableEmitter);
            }
        }).filter(new Predicate() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$JBuADQxkfwTzQ_LBQN7LfiXFqFo
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean av;
                av = WallpaperPickerActivity.av(str, (String) obj);
                return av;
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.wallpaper.activity.-$$Lambda$WallpaperPickerActivity$tG7k2yU3GExpK0Wal0nq7InXn9Y
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                WallpaperPickerActivity.this.lI((String) obj);
            }
        }, $$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY.INSTANCE);
        this.dwW.add(this.dwU);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(String str, ObservableEmitter observableEmitter) throws Exception {
        String str2 = bgw.hw(bgw.getName(str)) + ".webp";
        String str3 = bgw.ga(this) + atp.bKk + ati.bJE + atp.bKk + str2;
        if (!bgw.ii(str3)) {
            observableEmitter.onNext(bgw.a(bgq.b(BitmapFactory.decodeFile(str), bhk.gl(this), bhk.gm(this)), bgw.ga(this) + atp.bKk + ati.bJE, str2, Bitmap.CompressFormat.WEBP));
            return;
        }
        observableEmitter.onNext(str3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean av(String str, String str2) throws Exception {
        return !TextUtils.isEmpty(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lI(String str) throws Exception {
        bjm.d(TAG, "---setAsWallpaper subscribeOn ---");
        boolean hw = bmo.hw(this);
        String hx = hw ? "" : bmo.hx(this);
        if (bmo.f(getContext(), str, false)) {
            if (!hw && bgw.deleteFile(hx)) {
                bgw.Y(this, hx);
            }
            J(getString(bmh.p.success_setting), 1000);
            return;
        }
        J(getString(bmh.p.falied_setting), 1000);
    }

    private void aDj() {
        Wallpaper item = this.dwJ.getItem(this.position);
        if (item != null) {
            this.dwK = bgw.ii(bmo.e(item));
            try {
                ((TextView) kf(bmh.i.download_picker_textview)).setText(getString(this.dwK ? bmh.p.wallpaper_downloaded : bmh.p.wallpaper_download));
                kf(bmh.i.download_picker_textview).setClickable(!this.dwK);
            } catch (Exception unused) {
                bjm.e(TAG, "pls don't close list when scroll!!!");
            }
        }
    }

    public class a implements GalleryLayoutManager.c {
        public a() {
        }

        @Override // github.hellocsl.layoutmanager.gallery.GalleryLayoutManager.c
        public void a(GalleryLayoutManager galleryLayoutManager, View view, float f) {
            view.setPivotX(view.getWidth() / 2.0f);
            view.setPivotY(view.getHeight() / 2.0f);
            float abs = 1.0f - (Math.abs(f) * 0.3f);
            float abs2 = 1.0f - (Math.abs(f) * 0.3f);
            view.setScaleX(abs);
            view.setScaleY(abs);
            view.setAlpha(abs2);
        }
    }
}
