/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xr
 * 原始类名 : ProxyCacheException
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: ProxyCacheException.java */
/* loaded from: classes.dex */
public class ProxyCacheException extends Exception {
    private static final String aQN = ". Version: 2.7.1";

    public xr(String str) {
        super(str + aQN);
    }

    public xr(String str, Throwable th) {
        super(str + aQN, th);
    }

    public xr(Throwable th) {
        super("No explanation error. Version: 2.7.1", th);
    }
}
