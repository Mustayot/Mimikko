/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.clh
 * 原始类名 : LocationAwareLogger
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/clh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: LocationAwareLogger.java */
/* loaded from: classes3.dex */
public interface LocationAwareLogger extends Logger {
    public static final int efn = 40;
    public static final int efo = 30;
    public static final int efp = 20;
    public static final int efq = 10;
    public static final int efr = 0;

    void a(ckn cknVar, String str, int i, String str2, Object[] objArr, Throwable th);
}
