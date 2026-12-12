/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.va
 * 原始类名 : TrackReferenceTypeBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/va.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TrackReferenceTypeBox.java */
/* loaded from: classes.dex */
public class TrackReferenceTypeBox extends AbstractBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    public static final String aMD = "hint";
    public static final String aME = "cdsc";
    private long[] aMF;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrackReferenceTypeBox.java", va.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getTrackIds", "com.coremedia.iso.boxes.TrackReferenceTypeBox", "", "", "", "[J"), 40);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.TrackReferenceTypeBox", "", "", "", "java.lang.String"), 65);
    }

    public va(String str) {
        super(str);
    }

    public long[] DQ() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMF;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        int remaining = byteBuffer.remaining() / 4;
        this.aMF = new long[remaining];
        for (int i = 0; i < remaining; i++) {
            this.aMF[i] = sm.n(byteBuffer);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        for (long j : this.aMF) {
            so.b(byteBuffer, j);
        }
    }

    @Override // def.aal
    protected long BS() {
        return this.aMF.length * 4;
    }

    public String toString() {
        aau.JG().a(chf.a(aKp, this, this));
        StringBuilder sb = new StringBuilder();
        sb.append("TrackReferenceTypeBox[type=");
        sb.append(getType());
        for (int i = 0; i < this.aMF.length; i++) {
            sb.append(";trackId");
            sb.append(i);
            sb.append("=");
            sb.append(this.aMF[i]);
        }
        sb.append("]");
        return sb.toString();
    }
}
