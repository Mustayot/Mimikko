/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aua
 * 原始类名 : ILive2dHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aua.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.io.InputStream;

/* compiled from: ILive2dHelper.java */
/* loaded from: classes3.dex */
public interface ILive2dHelper {
    InputStream D(InputStream inputStream);

    void c(@NonNull Context context, String str, boolean z);

    void d(@NonNull Context context, long j);

    String eQ(String str);

    String eR(@Nullable String str);

    Context getAppContext();
}
