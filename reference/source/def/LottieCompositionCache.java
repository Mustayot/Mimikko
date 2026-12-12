/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bg
 * 原始类名 : LottieCompositionCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import android.support.annotation.RestrictTo;
import android.support.annotation.VisibleForTesting;
import android.support.v4.util.LruCache;

/* compiled from: LottieCompositionCache.java */
@RestrictTo({RestrictTo.Scope.LIBRARY})
/* loaded from: classes3.dex */
public class LottieCompositionCache {
    private static final int iA = 10;
    private static final bg iB = new LottieCompositionCache();
    private final LruCache<String, com.airbnb.lottie.f> iC = new LruCache<>(10485760);

    public static bg cA() {
        return iB;
    }

    @VisibleForTesting
    bg() {
    }

    @Nullable
    public com.airbnb.lottie.f D(@Nullable String str) {
        if (str == null) {
            return null;
        }
        return this.iC.get(str);
    }

    public void a(@Nullable String str, com.airbnb.lottie.f fVar) {
        if (str == null) {
            return;
        }
        this.iC.put(str, fVar);
    }
}
