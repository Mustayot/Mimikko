package com.mimikko.user.function.skin;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.drawable.BitmapDrawable;
import android.util.Log;
import com.mimikko.common.bean.SkinInfo;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.user.b;
import com.mimikko.user.beans.UserInformation;
import com.mimikko.user.enums.ThemeType;
import com.mimikko.user.function.skin.a;
import com.mimikko.user.theme.ThemeInfo;
import com.mimikko.user.theme.a;
import def.bec;
import def.bed;
import def.bee;
import def.bgl;
import def.bgw;
import def.bhk;
import def.bht;
import def.bhx;
import def.big;
import def.bja;
import def.bjl;
import io.reactivex.Observable;
import io.reactivex.Observer;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.schedulers.Schedulers;
import java.util.ArrayList;

/* compiled from: CustomSkinPresenter.java */
/* loaded from: classes2.dex */
public class b extends big<a.b> implements a.InterfaceC0101a {
    private static final String TAG = b.class.getCanonicalName();
    private static final int dtm = 0;
    private static final int dtn = 25;
    Observer<com.mimikko.common.bean.d<com.mimikko.common.bean.c<UserInformation>>> dtp;
    private Bitmap dtq;
    private Bitmap mBitmap;
    private final int dto = 3;
    private Canvas clC = new Canvas();
    private Paint paint = new Paint();
    private boolean dtr = false;
    private int dts = 0;

    public b() {
        this.paint.setAntiAlias(true);
    }

    @Override // com.mimikko.user.function.skin.a.InterfaceC0101a
    public void init() {
        aBX();
        aBY();
    }

    @Override // com.mimikko.user.function.skin.a.InterfaceC0101a
    public void a(Bitmap bitmap, int i, int i2, int i3, boolean z) {
        if (i3 == 0) {
            ((a.b) this.cWJ).fB(((a.b) this.cWJ).getContext().getString(b.q.msg_not_seleted_theme_color));
            return;
        }
        if (((a.b) this.cWJ).aBT()) {
            ((a.b) this.cWJ).fB(((a.b) this.cWJ).getContext().getString(b.q.is_use_skin));
            return;
        }
        ((a.b) this.cWJ).aBS();
        if (!bja.auY().d(((a.b) this.cWJ).getContext(), this.mBitmap)) {
            ((a.b) this.cWJ).fB(((a.b) this.cWJ).getContext().getString(b.q.msg_change_skin_fail));
            aBW();
            return;
        }
        final Context applicationContext = ((a.b) this.cWJ).getContext().getApplicationContext();
        final ThemeInfo themeInfo = new ThemeInfo(ThemeType.CUSTOM.id, i2, i, bja.auY().gD(((a.b) this.cWJ).getContext()), i3);
        if (!com.mimikko.common.b.Xq()) {
            com.mimikko.user.theme.a.a(applicationContext, themeInfo);
            aBW();
            bjl.avl().avm();
        } else {
            try {
                com.mimikko.user.theme.a.a(((a.b) this.cWJ).getContext(), themeInfo, new a.InterfaceC0105a() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$xKI_Hpa0TlzdO0Ut56oSW_DFesI
                    @Override // com.mimikko.user.theme.a.InterfaceC0105a
                    public final void onResult(boolean z2) {
                        b.this.a(applicationContext, themeInfo, z2);
                    }
                });
            } catch (Exception e) {
                e.printStackTrace();
                bht.ad(applicationContext, applicationContext.getString(b.q.msg_change_skin_fail));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Context context, ThemeInfo themeInfo, boolean z) {
        bht.ad(context, context.getString(z ? b.q.msg_change_skin_success : b.q.msg_change_skin_fail));
        com.mimikko.user.theme.a.a(context, themeInfo);
        aBW();
        bjl.avl().avm();
    }

    private void aBW() {
        if (this.cWJ != 0) {
            ((a.b) this.cWJ).aBU();
        }
    }

    @Override // com.mimikko.user.function.skin.a.InterfaceC0101a
    @SuppressLint({"CheckResult"})
    public void pl(int i) {
        if (this.mBitmap == null || this.dtq == null) {
            return;
        }
        int i2 = (int) (i * 0.1f);
        if (!pm(i2)) {
            Log.e(TAG, "radius had not been change.");
        } else {
            this.dts = i2;
            Observable.just(Integer.valueOf(this.dts)).map(new Function() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$mZ6npJ1D1GBtqtfM-robgTgolXo
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    BitmapDrawable q;
                    q = b.this.q((Integer) obj);
                    return q;
                }
            }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$gyYH_g7lyNliKH2FHJNOfZ5QLww
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.this.a((BitmapDrawable) obj);
                }
            }, new Consumer() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$hnMdtKnzf1WChnx1D324lrYRCSk
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ((Throwable) obj).printStackTrace();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ BitmapDrawable q(Integer num) throws Exception {
        return new BitmapDrawable(((a.b) this.cWJ).getContext().getResources(), bhx.a(((a.b) this.cWJ).getContext(), c(this.mBitmap, this.dtq), num.intValue(), bja.auY().oh(num.intValue())));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(BitmapDrawable bitmapDrawable) throws Exception {
        ((a.b) this.cWJ).setBackgroundDrawable(bitmapDrawable);
    }

    @Override // com.mimikko.user.function.skin.a.InterfaceC0101a
    public void aBV() {
        if (this.cWJ == 0) {
            return;
        }
        bee.a(((a.b) this.cWJ).getContext(), new bed<ArrayList<AlbumFile>>() { // from class: com.mimikko.user.function.skin.b.1
            @Override // def.bed
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public void i(int i, ArrayList<AlbumFile> arrayList) {
                if (b.this.cWJ == null || arrayList.size() <= 0) {
                    return;
                }
                bec.a((Activity) ((a.b) b.this.cWJ).getContext(), arrayList.get(0).getPath(), bhk.gl(((a.b) b.this.cWJ).getContext()), bhk.gm(((a.b) b.this.cWJ).getContext()), bhk.gl(((a.b) b.this.cWJ).getContext()), bhk.gm(((a.b) b.this.cWJ).getContext()));
            }

            @Override // def.bed
            public void onCancel(int i, String str) {
                if (!b.this.dtr || b.this.cWJ == null) {
                    return;
                }
                ((a.b) b.this.cWJ).onFinish();
            }
        });
    }

    @Override // com.mimikko.user.function.skin.a.InterfaceC0101a
    @SuppressLint({"CheckResult"})
    public void u(Intent intent) {
        final String p = bec.p(intent);
        final Context applicationContext = ((a.b) this.cWJ).getContext().getApplicationContext();
        if (bgw.ii(p)) {
            Observable.just(p).map(new Function() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$n1filDssxs1aDsO-UBvmDysjtG4
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    Bitmap ao;
                    ao = b.ao(applicationContext, (String) obj);
                    return ao;
                }
            }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$feAHGSChfFUfDFiqZkoE1bKvuKg
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.this.d(p, (Bitmap) obj);
                }
            }, new Consumer() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$B4GpdB4GlFvwT_4Ji6VEVksYvIU
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ((Throwable) obj).printStackTrace();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Bitmap ao(Context context, String str) throws Exception {
        return bja.auY().ag(context, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(String str, Bitmap bitmap) throws Exception {
        bgw.deleteFile(str);
        O(bitmap);
    }

    @Override // def.big, def.bih
    public void onDestroy() {
        if (this.mBitmap != null && !this.mBitmap.isRecycled()) {
            ((a.b) this.cWJ).aBR();
            this.mBitmap = null;
        }
        if (this.dtq != null && !this.dtq.isRecycled()) {
            this.dtq = null;
        }
        super.onDestroy();
    }

    private void aBX() {
        SkinInfo ave = bja.auY().ave();
        this.dts = 0;
        ((a.b) this.cWJ).ph(ave.getSkinAlpha());
        ((a.b) this.cWJ).pi(ave.getSkinFuzzy());
        ((a.b) this.cWJ).setThemeColor(ave.getSkinThemeColor());
    }

    @SuppressLint({"CheckResult"})
    private void aBY() {
        final Context applicationContext = ((a.b) this.cWJ).getContext().getApplicationContext();
        String avc = bja.auY().avc();
        if (avc == null) {
            this.dtr = true;
            aBV();
            bgl.e(TAG, "checkHasPicture skinUrl is null ");
            return;
        }
        Observable.just(avc).map(new Function() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$r30vP3SHg-AB-MDtiRlZsh9Pysg
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Bitmap an;
                an = b.an(applicationContext, (String) obj);
                return an;
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$xF6C511zKTV9uGzMFePK1IR1oUU
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                b.this.O((Bitmap) obj);
            }
        }, new Consumer() { // from class: com.mimikko.user.function.skin.-$$Lambda$b$AHXbf6DAru-o3hEkYR5YSzXzhO8
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                b.this.F((Throwable) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Bitmap an(Context context, String str) throws Exception {
        return bja.auY().ag(context, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void F(Throwable th) throws Exception {
        this.dtr = true;
        aBV();
        th.printStackTrace();
    }

    /* renamed from: L, reason: merged with bridge method [inline-methods] */
    public void O(Bitmap bitmap) {
        if (this.cWJ == 0) {
            return;
        }
        M(bitmap);
        N(bitmap);
        this.dts = 0;
        ((a.b) this.cWJ).pj(((a.b) this.cWJ).aBP());
        ((a.b) this.cWJ).pk(((a.b) this.cWJ).aBQ());
    }

    private void M(Bitmap bitmap) {
        this.mBitmap = bitmap;
        this.dtq = Bitmap.createBitmap(this.mBitmap.getWidth(), this.mBitmap.getHeight(), Bitmap.Config.ARGB_8888);
    }

    private void N(Bitmap bitmap) {
        if (bitmap == null && this.cWJ == 0) {
            return;
        }
        ((a.b) this.cWJ).setBackgroundDrawable(new BitmapDrawable(((a.b) this.cWJ).getContext().getResources(), bitmap));
    }

    private Bitmap c(Bitmap bitmap, Bitmap bitmap2) {
        this.clC.setBitmap(bitmap2);
        this.clC.drawColor(0, PorterDuff.Mode.CLEAR);
        this.clC.drawBitmap(bitmap, 0.0f, 0.0f, this.paint);
        this.clC.setBitmap(null);
        return bitmap2;
    }

    private boolean pm(int i) {
        return (this.dts != i && (i == 0 || i == 25)) || (Math.abs(this.dts - i) > 3);
    }
}
