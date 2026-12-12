/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqe
 * 原始类名 : ClassLoaderFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqe.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import java.util.HashMap;
import java.util.Map;

/* compiled from: ClassLoaderFactory.java */
/* loaded from: classes3.dex */
public final class ClassLoaderFactory {
    private static final aqe bCJ = new ClassLoaderFactory();
    private final Map<String, aqd> b = new HashMap();

    private aqe() {
    }

    public static aqe VM() {
        return bCJ;
    }

    final synchronized aqd e(Context context, ast astVar) throws Exception {
        boolean z;
        aqd aqdVar;
        if (astVar != null) {
            try {
                if (!TextUtils.isEmpty(astVar.b()) && !TextUtils.isEmpty(astVar.a())) {
                    z = true;
                    if (z || context == null) {
                        throw new Exception("sdkInfo or context referance is null");
                    }
                    String a = astVar.a();
                    aqdVar = this.b.get(a);
                    if (aqdVar == null) {
                        try {
                            aqi aqiVar = new DynamicClassLoader(context.getApplicationContext(), astVar, true);
                            try {
                                this.b.put(a, aqiVar);
                                aqj.f(context, astVar);
                            } catch (Throwable unused) {
                            }
                            aqdVar = aqiVar;
                        } catch (Throwable unused2) {
                        }
                    }
                }
            } catch (Throwable th) {
                throw th;
            }
        }
        z = false;
        if (z) {
        }
        throw new Exception("sdkInfo or context referance is null");
        return aqdVar;
    }
}
