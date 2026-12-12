/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cle
 * 原始类名 : StaticLoggerBinder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cle.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: StaticLoggerBinder.java */
/* loaded from: classes3.dex */
public class StaticLoggerBinder implements LoggerFactoryBinder {
    private static final cle efY = new StaticLoggerBinder();
    public static String efZ = "1.6.99";
    private static final String ega = cld.class.getName();
    private final cki egb = new AndroidLoggerFactory();

    public static cle baR() {
        return efY;
    }

    private cle() {
    }

    @Override // def.cli
    public cki baS() {
        return this.egb;
    }

    @Override // def.cli
    public String baT() {
        return ega;
    }
}
