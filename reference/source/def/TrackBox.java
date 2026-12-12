/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ux
 * 原始类名 : TrackBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ux.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: TrackBox.java */
/* loaded from: classes.dex */
public class TrackBox extends AbstractContainerBox {
    public static final String TYPE = "trak";
    private um aMx;

    public ux() {
        super(TYPE);
    }

    public uy DI() {
        for (sv svVar : Ch()) {
            if (svVar instanceof TrackHeaderBox) {
                return (uy) svVar;
            }
        }
        return null;
    }

    public um CF() {
        tx CA;
        if (this.aMx != null) {
            return this.aMx;
        }
        tv DJ = DJ();
        if (DJ == null || (CA = DJ.CA()) == null) {
            return null;
        }
        this.aMx = CA.CF();
        return this.aMx;
    }

    public tv DJ() {
        for (sv svVar : Ch()) {
            if (svVar instanceof MediaBox) {
                return (tv) svVar;
            }
        }
        return null;
    }

    @Override // def.aao, def.tb
    public void F(List<sv> list) {
        super.F(list);
        this.aMx = null;
    }
}
