/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tv
 * 原始类名 : MediaBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: MediaBox.java */
/* loaded from: classes.dex */
public class MediaBox extends AbstractContainerBox {
    public static final String TYPE = "mdia";

    public tv() {
        super(TYPE);
    }

    public tx CA() {
        for (sv svVar : Ch()) {
            if (svVar instanceof MediaInformationBox) {
                return (tx) svVar;
            }
        }
        return null;
    }

    public tw CB() {
        for (sv svVar : Ch()) {
            if (svVar instanceof MediaHeaderBox) {
                return (tw) svVar;
            }
        }
        return null;
    }

    public tp CC() {
        for (sv svVar : Ch()) {
            if (svVar instanceof HandlerBox) {
                return (tp) svVar;
            }
        }
        return null;
    }
}
