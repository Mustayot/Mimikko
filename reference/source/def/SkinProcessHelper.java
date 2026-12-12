/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bjb
 * 原始类名 : SkinProcessHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bjb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.text.TextUtils;
import android.util.Log;
import com.mimikko.common.bean.SkinInfo;
import def.R;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.android.schedulers.AndroidSchedulers;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.schedulers.Schedulers;
import java.io.File;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;

/* compiled from: SkinProcessHelper.java */
/* loaded from: classes3.dex */
public class SkinProcessHelper implements ISkinProcess {
    private static final String TAG = bjb.class.getCanonicalName();
    private static bjb cXH;
    private Bitmap cXJ;
    private SkinInfo cXI = null;
    private CopyOnWriteArrayList<bjg> cXK = null;

    private bjb() {
        avf();
    }

    public static bjb avj() {
        if (cXH == null) {
            synchronized (bjb.class) {
                if (cXH == null) {
                    cXH = new SkinProcessHelper();
                }
            }
        }
        return cXH;
    }

    @Override // def.bje
    public Bitmap auZ() {
        return this.cXJ;
    }

    @Override // def.bje
    public void I(Bitmap bitmap) {
        this.cXJ = bitmap;
    }

    @Override // def.bje
    public String ava() {
        return bgw.e(bgw.asm(), ati.bJB, bja.cXF);
    }

    @Override // def.bje
    public String gA(Context context) {
        return new File(gE(context), bja.cXF).getAbsolutePath();
    }

    @Override // def.bje
    public int getSkinAlpha() {
        return this.cXI.getSkinAlpha();
    }

    @Override // def.bje
    public int getSkinFuzzy() {
        return this.cXI.getSkinFuzzy();
    }

    @Override // def.bje
    public int getSkinThemeColor() {
        return avd() ? this.cXI.getSkinThemeColor() : Color.parseColor("#f7657c");
    }

    @Override // def.bje
    public int avb() {
        return this.cXI.getSkinType();
    }

    @Override // def.bje
    public String avc() {
        return this.cXI.getSkinImgUrl();
    }

    @Override // def.bje
    public boolean avd() {
        return avb() == 5;
    }

    @Override // def.bje
    public SkinInfo ave() {
        return this.cXI;
    }

    @Override // def.bje
    public void avf() {
        bhr.ix("getSkinInfo");
        this.cXI = com.mimikko.common.b.Xp();
        bhr.end("getSkinInfo");
        bgl.d(TAG, "updataSkinAttrs...");
        if (this.cXK != null) {
            Iterator<bjg> it = this.cXK.iterator();
            while (it.hasNext()) {
                it.next().onSkinChanged();
            }
        }
    }

    @Override // def.bje
    public void a(SkinInfo skinInfo) {
        this.cXI = skinInfo;
    }

    @Override // def.bje
    public boolean avg() {
        return b(getSkinThemeColor(), getSkinFuzzy(), getSkinAlpha(), 3, avc());
    }

    @Override // def.bje
    public boolean b(int i, int i2, int i3, int i4, String str) {
        if (!com.mimikko.common.b.a(i, i2, i3, i4, str)) {
            return false;
        }
        avf();
        return true;
    }

    @Override // def.bje
    public void a(final Context context, final bjh bjhVar) {
        if (avd()) {
            String avc = avc();
            if (TextUtils.isEmpty(avc)) {
                Log.e(TAG, "in preloadSkinImageByCustom skinUrl is empty.");
            } else {
                Observable.just(avc).map(new Function() { // from class: def.-$$Lambda$bjb$MtEgg7KJbzIy8m27xS8AHtXzb3A
                    @Override // io.reactivex.functions.Function
                    public final Object apply(Object obj) {
                        Bitmap ah;
                        ah = bjb.this.ah(context, (String) obj);
                        return ah;
                    }
                }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: def.-$$Lambda$bjb$hNbac2swIqmGyOBIiBwmlGgJMVI
                    @Override // io.reactivex.functions.Consumer
                    public final void accept(Object obj) {
                        bjb.this.a(bjhVar, (Bitmap) obj);
                    }
                }, new Consumer() { // from class: def.-$$Lambda$bjb$1aJpOjL-9krW3fOmIeaKONc76i4
                    @Override // io.reactivex.functions.Consumer
                    public final void accept(Object obj) {
                        bjb.a(bjh.this, (Throwable) obj);
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Bitmap ah(Context context, String str) throws Exception {
        return c(context, ag(context, str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(bjh bjhVar, Bitmap bitmap) throws Exception {
        this.cXJ = bitmap;
        if (bjhVar == null || this.cXJ == null) {
            return;
        }
        bjhVar.H(bitmap);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(bjh bjhVar, Throwable th) throws Exception {
        if (bjhVar != null) {
            bjhVar.iA(th.getLocalizedMessage());
        }
        th.printStackTrace();
        Log.e(TAG, "in preloadSkinImageByCustom RxJava error." + th.getMessage());
    }

    @Override // def.bje
    public Bitmap ag(Context context, String str) {
        return com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().af(context, str);
    }

    @Override // def.bje
    public Bitmap c(Context context, Bitmap bitmap) {
        if (bitmap == null) {
            return null;
        }
        int skinFuzzy = (int) (getSkinFuzzy() * 0.1f);
        return b(context, getSkinAlpha() + 51, bhx.a(context, bitmap, skinFuzzy, bja.auY().oh(skinFuzzy)));
    }

    @Override // def.bje
    public Bitmap a(Context context, int i, Bitmap bitmap) {
        return b(context, i + 51, bitmap);
    }

    @Override // def.bje
    public boolean d(Context context, Bitmap bitmap) {
        if (bgw.ii(gA(context))) {
            bgw.deleteFile(gA(context));
            if (bgw.ii(ava())) {
                bgw.deleteFile(ava());
            }
        }
        return bgw.a(bitmap, gE(context), bja.cXF) != null;
    }

    @Override // def.bje
    public int avh() {
        return getSkinThemeColor() - Integer.valueOf("141e00", 16).intValue();
    }

    @Override // def.bje
    public boolean gC(Context context) {
        return !TextUtils.isEmpty(cmp.bcm().bcn()) && cmp.bcm().bco() == 100;
    }

    private Bitmap b(Context context, int i, Bitmap bitmap) {
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint = new Paint(1);
        paint.setColor(context.getResources().getColor(bic.f.skin_bg_shader_color));
        paint.setAlpha(i);
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, (Paint) null);
        canvas.drawRect(0.0f, 0.0f, createBitmap.getWidth(), createBitmap.getHeight(), paint);
        return createBitmap;
    }

    public static String gE(Context context) {
        return bgw.e(bgw.ga(context), ati.bJC);
    }

    public void a(bjg bjgVar) {
        if (this.cXK == null) {
            this.cXK = new CopyOnWriteArrayList<>();
        }
        if (this.cXK.contains(bjgVar)) {
            return;
        }
        this.cXK.add(bjgVar);
        bjgVar.onSkinChanged();
    }

    public void b(bjg bjgVar) {
        if (this.cXK != null) {
            this.cXK.remove(bjgVar);
        }
    }
}
