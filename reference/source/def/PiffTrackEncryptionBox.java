/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aft
 * 原始类名 : PiffTrackEncryptionBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aft.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;

/* compiled from: PiffTrackEncryptionBox.java */
/* loaded from: classes3.dex */
public class PiffTrackEncryptionBox extends AbstractTrackEncryptionBox {
    private static final /* synthetic */ cfr.b aKo = null;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("PiffTrackEncryptionBox.java", aft.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getFlags", "com.googlecode.mp4parser.boxes.piff.PiffTrackEncryptionBox", "", "", "", "int"), 29);
    }

    public aft() {
        super(vc.TYPE);
    }

    @Override // def.aal
    public byte[] JA() {
        return new byte[]{-119, 116, -37, -50, 123, -25, 76, 81, -124, -7, 113, 72, -7, -120, 37, 84};
    }

    @Override // def.aan, def.tn
    public int getFlags() {
        aau.JG().a(chf.a(aKo, this, this));
        return 0;
    }
}
