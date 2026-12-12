/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pw
 * 原始类名 : UnitTranscoder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: UnitTranscoder.java */
/* loaded from: classes.dex */
public class UnitTranscoder<Z> implements ResourceTranscoder<Z, Z> {
    private static final pw<?> aGJ = new UnitTranscoder<>();

    @Override // def.pu
    @Nullable
    public com.bumptech.glide.load.engine.t<Z> a(@NonNull com.bumptech.glide.load.engine.t<Z> tVar, @NonNull com.bumptech.glide.load.g gVar) {
        return tVar;
    }

    public static <Z> pu<Z, Z> zO() {
        return aGJ;
    }
}
