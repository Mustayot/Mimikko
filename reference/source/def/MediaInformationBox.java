/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tx
 * 原始类名 : MediaInformationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: MediaInformationBox.java */
/* loaded from: classes.dex */
public class MediaInformationBox extends AbstractContainerBox {
    public static final String TYPE = "minf";

    public tx() {
        super(TYPE);
    }

    public um CF() {
        for (sv svVar : Ch()) {
            if (svVar instanceof SampleTableBox) {
                return (um) svVar;
            }
        }
        return null;
    }

    public ss CG() {
        for (sv svVar : Ch()) {
            if (svVar instanceof AbstractMediaHeaderBox) {
                return (ss) svVar;
            }
        }
        return null;
    }
}
