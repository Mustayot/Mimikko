/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bja
 * 原始类名 : SkinManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bja.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Application;
import android.content.Context;
import android.graphics.Bitmap;
import com.mimikko.common.bean.SkinInfo;

/* compiled from: SkinManager.java */
/* loaded from: classes3.dex */
public class SkinManager implements ISkinLoad, bje {
    private static final String TAG = "SkinManager";
    private static volatile bja cXB = null;
    public static final int cXC = 51;
    public static final int cXD = 5;
    public static final int cXE = 3;
    public static final String cXF = "skin_picture.webp";
    private bjb cXx = bjb.avj();
    private biz cXG = biz.auV();

    public float oh(int i) {
        if (i <= 6) {
            return 1.0f;
        }
        if (i > 6 && i <= 12) {
            return 0.8f;
        }
        if (i > 12 && i <= 18) {
            return 0.6f;
        }
        if (i <= 18 || i > 21) {
            return i > 21 ? 0.2f : 1.0f;
        }
        return 0.4f;
    }

    public static bja auY() {
        if (cXB == null) {
            synchronized (bja.class) {
                if (cXB == null) {
                    cXB = new SkinManager();
                }
            }
        }
        return cXB;
    }

    private bja() {
    }

    public void b(Application application) {
        bjm.d(TAG, "init color=#" + Integer.toHexString(getSkinThemeColor()));
        clo.g(application).a(new SkinMaterialViewInflater()).a(new SkinConstraintViewInflater()).a(new skin.support.app.b()).a(new SkinCompatViewInflater()).gS(false).gT(false).gR(false).bbk();
        clo.bbb().a(new CustomSkinStrategy());
        gB(application);
        bjm.d(TAG, "init color=#" + Integer.toHexString(getSkinThemeColor()));
    }

    public void a(bjg bjgVar) {
        this.cXx.a(bjgVar);
    }

    public void b(bjg bjgVar) {
        this.cXx.b(bjgVar);
    }

    @Override // def.bje
    public Bitmap auZ() {
        return this.cXx.auZ();
    }

    @Override // def.bje
    public void I(Bitmap bitmap) {
        this.cXx.I(bitmap);
    }

    @Override // def.bje
    public String ava() {
        return this.cXx.ava();
    }

    @Override // def.bje
    public String gA(Context context) {
        return this.cXx.gA(context);
    }

    @Override // def.bje
    public int getSkinAlpha() {
        return this.cXx.getSkinAlpha();
    }

    @Override // def.bje
    public int getSkinFuzzy() {
        return this.cXx.getSkinFuzzy();
    }

    @Override // def.bje
    public int getSkinThemeColor() {
        return this.cXx.getSkinThemeColor();
    }

    @Override // def.bje
    public int avb() {
        return this.cXx.avb();
    }

    @Override // def.bje
    public String avc() {
        return this.cXx.avc();
    }

    @Override // def.bje
    public boolean avd() {
        return this.cXx.avd();
    }

    @Override // def.bje
    public SkinInfo ave() {
        return this.cXx.ave();
    }

    @Override // def.bje
    public void avf() {
        this.cXx.avf();
    }

    @Override // def.bje
    public void a(SkinInfo skinInfo) {
        this.cXx.a(skinInfo);
    }

    @Override // def.bje
    public boolean avg() {
        return this.cXx.avg();
    }

    @Override // def.bje
    public boolean b(int i, int i2, int i3, int i4, String str) {
        return this.cXx.b(i, i2, i3, i4, str);
    }

    public void gB(Context context) {
        this.cXx.a(context, (bjh) null);
    }

    @Override // def.bje
    public void a(Context context, bjh bjhVar) {
        this.cXx.a(context, bjhVar);
    }

    @Override // def.bje
    public Bitmap ag(Context context, String str) {
        return this.cXx.ag(context, str);
    }

    @Override // def.bje
    public Bitmap c(Context context, Bitmap bitmap) {
        return this.cXx.c(context, bitmap);
    }

    @Override // def.bje
    public Bitmap a(Context context, int i, Bitmap bitmap) {
        return this.cXx.a(context, i, bitmap);
    }

    @Override // def.bje
    public boolean d(Context context, Bitmap bitmap) {
        return this.cXx.d(context, bitmap);
    }

    @Override // def.bje
    public int avh() {
        return this.cXx.avh();
    }

    @Override // def.bje
    public boolean gC(Context context) {
        return this.cXx.gC(context);
    }

    @Override // def.bjd
    public void gz(Context context) {
        this.cXG.gz(context);
    }

    @Override // def.bjd
    public void a(Context context, String str, bji bjiVar) {
        this.cXG.a(context, str, bjiVar);
    }

    @Override // def.bjd
    public void b(Context context, String str, bji bjiVar) {
        this.cXG.b(context, str, bjiVar);
    }

    @Override // def.bjd
    public void c(Context context, String str, bji bjiVar) {
        this.cXG.c(context, str, bjiVar);
    }

    public void a(Context context, int i, int i2, int i3, String str) {
        a(context, i, i2, i3, str, null);
    }

    @Override // def.bjd
    public void a(Context context, int i, int i2, int i3, String str, bji bjiVar) {
        this.cXG.a(context, i, i2, i3, str, bjiVar);
    }

    @Override // def.bjd
    public void a(Context context, int i, int i2, int i3, String str, Bitmap bitmap, bji bjiVar) {
        this.cXG.a(context, i, i2, i3, str, bitmap, bjiVar);
    }

    public String gD(Context context) {
        if (bgw.ii(gA(context))) {
            return gA(context);
        }
        return ava();
    }

    public skin.support.app.e avi() {
        for (skin.support.app.e eVar : clo.bbb().bbe()) {
            if (eVar.getClass().getName().equals(biy.class.getName())) {
                return eVar;
            }
        }
        return null;
    }
}
