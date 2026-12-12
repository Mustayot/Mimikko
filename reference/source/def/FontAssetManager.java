/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ax
 * 原始类名 : FontAssetManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ax.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.res.AssetManager;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;
import android.util.Log;
import android.view.View;
import java.util.HashMap;
import java.util.Map;

/* compiled from: FontAssetManager.java */
/* loaded from: classes3.dex */
public class FontAssetManager {
    private final AssetManager hW;

    @Nullable
    private com.airbnb.lottie.c hX;
    private final bh<String> hT = new MutablePair<>();
    private final Map<bh<String>, Typeface> hU = new HashMap();
    private final Map<String, Typeface> hV = new HashMap();
    private String hY = ".ttf";

    public ax(Drawable.Callback callback, @Nullable com.airbnb.lottie.c cVar) {
        this.hX = cVar;
        if (!(callback instanceof View)) {
            Log.w(com.airbnb.lottie.e.TAG, "LottieDrawable must be inside of a view for images to work.");
            this.hW = null;
        } else {
            this.hW = ((View) callback).getContext().getAssets();
        }
    }

    public void a(@Nullable com.airbnb.lottie.c cVar) {
        this.hX = cVar;
    }

    public void y(String str) {
        this.hY = str;
    }

    public Typeface j(String str, String str2) {
        this.hT.set(str, str2);
        Typeface typeface = this.hU.get(this.hT);
        if (typeface != null) {
            return typeface;
        }
        Typeface a = a(z(str), str2);
        this.hU.put(this.hT, a);
        return a;
    }

    private Typeface z(String str) {
        String m;
        Typeface typeface = this.hV.get(str);
        if (typeface != null) {
            return typeface;
        }
        Typeface l = this.hX != null ? this.hX.l(str) : null;
        if (this.hX != null && l == null && (m = this.hX.m(str)) != null) {
            l = Typeface.createFromAsset(this.hW, m);
        }
        if (l == null) {
            l = Typeface.createFromAsset(this.hW, "fonts/" + str + this.hY);
        }
        this.hV.put(str, l);
        return l;
    }

    private Typeface a(Typeface typeface, String str) {
        boolean contains = str.contains("Italic");
        boolean contains2 = str.contains("Bold");
        int i = (contains && contains2) ? 3 : contains ? 2 : contains2 ? 1 : 0;
        return typeface.getStyle() == i ? typeface : Typeface.create(typeface, i);
    }
}
