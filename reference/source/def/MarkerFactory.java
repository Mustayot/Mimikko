/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cko
 * 原始类名 : MarkerFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cko.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: MarkerFactory.java */
/* loaded from: classes3.dex */
public class MarkerFactory {
    static ckj efm;

    private cko() {
    }

    private static ckj bay() throws NoClassDefFoundError {
        try {
            return clg.baX().baY();
        } catch (NoSuchMethodError unused) {
            return clg.egd.baY();
        }
    }

    static {
        try {
            efm = bay();
        } catch (Exception e) {
            clb.l("Unexpected failure while binding MarkerFactory", e);
        } catch (NoClassDefFoundError unused) {
            efm = new BasicMarkerFactory();
        }
    }

    public static ckn pH(String str) {
        return efm.pH(str);
    }

    public static ckn pK(String str) {
        return efm.pK(str);
    }

    public static ckj baz() {
        return efm;
    }
}
