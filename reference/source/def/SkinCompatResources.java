/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.clw
 * 原始类名 : SkinCompatResources
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/clw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.AnyRes;
import android.support.v7.app.AppCompatDelegate;
import android.support.v7.content.res.AppCompatResources;
import android.text.TextUtils;
import android.util.TypedValue;
import def.SkinCompatManager;

/* compiled from: SkinCompatResources.java */
/* loaded from: classes3.dex */
public class SkinCompatResources {
    private static volatile clw egV;
    private String egW = "";
    private String egX = "";
    private boolean egY = true;
    private clo.c egs;
    private Resources mResources;

    private clw() {
    }

    public static clw bbK() {
        if (egV == null) {
            synchronized (clw.class) {
                if (egV == null) {
                    egV = new SkinCompatResources();
                }
            }
        }
        return egV;
    }

    public void reset() {
        b(clo.bbb().bbd().get(-1));
    }

    public void b(clo.c cVar) {
        this.mResources = clo.bbb().getContext().getResources();
        this.egW = "";
        this.egX = "";
        this.egs = cVar;
        this.egY = true;
        cly.bbP().bbJ();
        clu.bbI().bbJ();
    }

    public void a(Resources resources, String str, String str2, clo.c cVar) {
        if (resources == null || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            b(cVar);
            return;
        }
        this.mResources = resources;
        this.egW = str;
        this.egX = str2;
        this.egs = cVar;
        this.egY = false;
        cly.bbP().bbJ();
        clu.bbI().bbJ();
    }

    public Resources bbL() {
        return this.mResources;
    }

    public String bbM() {
        return this.egW;
    }

    public boolean bbN() {
        return this.egY;
    }

    @Deprecated
    public int getColor(int i) {
        return getColor(clo.bbb().getContext(), i);
    }

    @Deprecated
    public Drawable getDrawable(int i) {
        return getDrawable(clo.bbb().getContext(), i);
    }

    @Deprecated
    public ColorStateList getColorStateList(int i) {
        return getColorStateList(clo.bbb().getContext(), i);
    }

    private int am(Context context, int i) {
        try {
            String h = this.egs != null ? this.egs.h(context, this.egX, i) : null;
            if (TextUtils.isEmpty(h)) {
                h = context.getResources().getResourceEntryName(i);
            }
            return this.mResources.getIdentifier(h, context.getResources().getResourceTypeName(i), this.egW);
        } catch (Exception unused) {
            return 0;
        }
    }

    private int an(Context context, int i) {
        int am;
        ColorStateList i2;
        ColorStateList colorStateList;
        if (!cly.bbP().bbS() && (colorStateList = cly.bbP().getColorStateList(i)) != null) {
            return colorStateList.getDefaultColor();
        }
        if (this.egs != null && (i2 = this.egs.i(context, this.egX, i)) != null) {
            return i2.getDefaultColor();
        }
        if (!this.egY && (am = am(context, i)) != 0) {
            return this.mResources.getColor(am);
        }
        return context.getResources().getColor(i);
    }

    private ColorStateList ao(Context context, int i) {
        int am;
        ColorStateList j;
        ColorStateList colorStateList;
        if (!cly.bbP().bbS() && (colorStateList = cly.bbP().getColorStateList(i)) != null) {
            return colorStateList;
        }
        if (this.egs != null && (j = this.egs.j(context, this.egX, i)) != null) {
            return j;
        }
        if (!this.egY && (am = am(context, i)) != 0) {
            return this.mResources.getColorStateList(am);
        }
        return context.getResources().getColorStateList(i);
    }

    private Drawable ap(Context context, int i) {
        int am;
        Drawable k;
        Drawable drawable;
        ColorStateList colorStateList;
        if (!cly.bbP().bbS() && (colorStateList = cly.bbP().getColorStateList(i)) != null) {
            return new ColorDrawable(colorStateList.getDefaultColor());
        }
        if (!cly.bbP().bbT() && (drawable = cly.bbP().getDrawable(i)) != null) {
            return drawable;
        }
        if (this.egs != null && (k = this.egs.k(context, this.egX, i)) != null) {
            return k;
        }
        if (!this.egY && (am = am(context, i)) != 0) {
            return this.mResources.getDrawable(am);
        }
        return context.getResources().getDrawable(i);
    }

    private Drawable aq(Context context, int i) {
        Drawable k;
        Drawable drawable;
        ColorStateList colorStateList;
        if (AppCompatDelegate.isCompatVectorFromResourcesEnabled()) {
            if (!this.egY) {
                try {
                    return clu.bbI().getDrawable(context, i);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            if (cly.bbP().bbS() || (colorStateList = cly.bbP().getColorStateList(i)) == null) {
                return (cly.bbP().bbT() || (drawable = cly.bbP().getDrawable(i)) == null) ? (this.egs == null || (k = this.egs.k(context, this.egX, i)) == null) ? AppCompatResources.getDrawable(context, i) : k : drawable;
            }
            return new ColorDrawable(colorStateList.getDefaultColor());
        }
        return ap(context, i);
    }

    private XmlResourceParser ar(Context context, int i) {
        int am;
        if (!this.egY && (am = am(context, i)) != 0) {
            return this.mResources.getXml(am);
        }
        return context.getResources().getXml(i);
    }

    private void a(Context context, @AnyRes int i, TypedValue typedValue, boolean z) {
        int am;
        if (!this.egY && (am = am(context, i)) != 0) {
            this.mResources.getValue(am, typedValue, z);
        } else {
            context.getResources().getValue(i, typedValue, z);
        }
    }

    public static int getColor(Context context, int i) {
        return bbK().an(context, i);
    }

    public static ColorStateList getColorStateList(Context context, int i) {
        return bbK().ao(context, i);
    }

    public static Drawable getDrawable(Context context, int i) {
        return bbK().ap(context, i);
    }

    public static Drawable as(Context context, int i) {
        return bbK().aq(context, i);
    }

    public static XmlResourceParser at(Context context, int i) {
        return bbK().ar(context, i);
    }

    public static void b(Context context, @AnyRes int i, TypedValue typedValue, boolean z) {
        bbK().a(context, i, typedValue, z);
    }
}
