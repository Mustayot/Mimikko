/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.acq
 * 原始类名 : AppleCoverBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/acq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AppleCoverBox.java */
/* loaded from: classes3.dex */
public class AppleCoverBox extends AppleDataBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final int bhQ = 13;
    private static final int bhR = 14;
    private byte[] data;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AppleCoverBox.java", acq.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getCoverData", "com.googlecode.mp4parser.boxes.apple.AppleCoverBox", "", "", "", "[B"), 21);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setJpg", "com.googlecode.mp4parser.boxes.apple.AppleCoverBox", "[B", "data", "", "void"), 25);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setPng", "com.googlecode.mp4parser.boxes.apple.AppleCoverBox", "[B", "data", "", "void"), 29);
    }

    public acq() {
        super("covr", 1);
    }

    public byte[] Lq() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.data;
    }

    public void J(byte[] bArr) {
        aau.JG().a(chf.a(aKp, this, this, bArr));
        j(bArr, 13);
    }

    public void K(byte[] bArr) {
        aau.JG().a(chf.a(aKq, this, this, bArr));
        j(bArr, 14);
    }

    @Override // def.acr
    protected byte[] Lr() {
        return this.data;
    }

    @Override // def.acr
    protected void S(ByteBuffer byteBuffer) {
        this.data = new byte[byteBuffer.limit()];
        byteBuffer.get(this.data);
    }

    @Override // def.acr
    protected int Ls() {
        return this.data.length;
    }

    private void j(byte[] bArr, int i) {
        this.data = bArr;
        this.bhS = i;
    }
}
