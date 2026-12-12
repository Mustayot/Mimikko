/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bae
 * 原始类名 : TransitionEffectSwitcher
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bae.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.support.annotation.NonNull;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;

/* compiled from: TransitionEffectSwitcher.java */
/* loaded from: classes3.dex */
public class TransitionEffectSwitcher extends TransitionEffect {
    private static final int cuj = 0;
    private static final int cuk = 1;
    private static final int cul = 2;
    private static final int cum = 3;
    private static final int cun = 4;
    private static final int cuo = 5;
    private static final int cup = 6;
    private static final int cuq = 7;
    private static final int cus = 8;
    private static final int cut = 9;
    private static final int cuu = 10;
    private static final int cuv = 0;
    public static final float cuw;
    public static float cux;
    private boolean cuA = true;
    private int cuy;
    private azt cuz;
    private Context mContext;

    static {
        DisplayMetrics displayMetrics = Resources.getSystem().getDisplayMetrics();
        cuw = displayMetrics.density * 1280.0f;
        double pow = Math.pow(2.0d, displayMetrics.density);
        double d = displayMetrics.widthPixels;
        Double.isNaN(d);
        double d2 = pow * d;
        double d3 = displayMetrics.density;
        Double.isNaN(d3);
        cux = (float) (((d2 / d3) / 320.0d) * 1280.0d);
    }

    public bae(@NonNull Context context) {
        this.mContext = context;
        amJ();
    }

    public static SharedPreferences getPrefs(Context context) {
        return bjo.gI(context);
    }

    public boolean amJ() {
        int i = this.cuy;
        SharedPreferences prefs = getPrefs(this.mContext);
        this.cuA = prefs.getBoolean(com.mimikko.common.settings.b.bKP, false);
        this.cuy = prefs.getInt(com.mimikko.common.settings.b.bKO, 0);
        this.cuy = amK() ? this.cuy : 0;
        boolean z = i != this.cuy;
        if (z || this.cuz == null) {
            this.cuz = lT(this.cuy);
        }
        return z;
    }

    public final boolean amK() {
        return this.cuy >= 0 && this.cuy < 11;
    }

    public int lS(int i) {
        this.cuy = i;
        this.cuz = lT(i);
        return amL();
    }

    public int amL() {
        return this.cuy;
    }

    private azt lT(int i) {
        switch (i) {
            case 0:
                return new TransitionEffectClassic();
            case 1:
                return new TransitionEffectOvershoot();
            case 2:
                return new TransitionEffectCrossFade();
            case 3:
                return new TransitionEffectTumble();
            case 4:
                return new TransitionEffectCube();
            case 5:
                return new TransitionEffectLeftPage();
            case 6:
                return new TransitionEffectRightPage();
            case 7:
                return new TransitionEffectStack();
            case 8:
                return new TransitionEffectRotate();
            case 9:
                return new TransitionEffectEditingMode();
            case 10:
                return new TransitionEffectNoType();
            default:
                throw new RuntimeException("wrong Transition Effect Type " + i);
        }
    }

    @Override // def.azt
    public void a(float f, View view) {
        if (this.cuz != null) {
            this.cuz.a(f, view);
        }
    }

    @Override // def.azt
    public float amG() {
        if (this.cuz != null) {
            return this.cuz.amG();
        }
        return 0.0f;
    }

    @Override // def.azt
    public int amH() {
        if (this.cuz != null) {
            return this.cuz.amH();
        }
        return 0;
    }

    @Override // def.azt
    public void a(View view, ViewGroup viewGroup) {
        if (this.cuz != null) {
            this.cuz.a(view, viewGroup);
        }
    }

    public void eG(Context context) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        double pow = Math.pow(2.0d, displayMetrics.density);
        double d = displayMetrics.widthPixels;
        Double.isNaN(d);
        double d2 = pow * d;
        double d3 = displayMetrics.density;
        Double.isNaN(d3);
        cux = (float) (((d2 / d3) / 320.0d) * 1280.0d);
    }

    @Override // def.azt
    public boolean amI() {
        if (this.cuz != null) {
            return this.cuA;
        }
        return this.cuA;
    }
}
