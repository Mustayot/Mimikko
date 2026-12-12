/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gu
 * 原始类名 : FolderBadgeInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: FolderBadgeInfo.java */
/* loaded from: classes3.dex */
public class FolderBadgeInfo extends BadgeInfo {
    private static final int RY = 0;
    private int RZ;

    @Override // def.gs
    public int oH() {
        return 0;
    }

    public gu() {
        super(null);
    }

    public void b(gs gsVar) {
        if (gsVar == null) {
            return;
        }
        this.RZ += gsVar.oG().size();
        this.RZ = com.android.launcher3.bf.c(this.RZ, 0, gs.Rz);
    }

    public void c(gs gsVar) {
        if (gsVar == null) {
            return;
        }
        this.RZ -= gsVar.oG().size();
        this.RZ = com.android.launcher3.bf.c(this.RZ, 0, gs.Rz);
    }

    public boolean hd() {
        return this.RZ > 0;
    }
}
