/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.acv
 * 原始类名 : AppleGPSCoordinatesBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/acv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AppleGPSCoordinatesBox.java */
/* loaded from: classes3.dex */
public class AppleGPSCoordinatesBox extends AbstractBox {
    public static final String TYPE = "©xyz";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final int bhX = 5575;
    String bhY;
    int bhZ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AppleGPSCoordinatesBox.java", acv.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getValue", "com.googlecode.mp4parser.boxes.apple.AppleGPSCoordinatesBox", "", "", "", "java.lang.String"), 22);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setValue", "com.googlecode.mp4parser.boxes.apple.AppleGPSCoordinatesBox", "java.lang.String", "iso6709String", "", "void"), 26);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.apple.AppleGPSCoordinatesBox", "", "", "", "java.lang.String"), 52);
    }

    public acv() {
        super(TYPE);
        this.bhZ = bhX;
    }

    public String getValue() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bhY;
    }

    public void setValue(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.bhZ = bhX;
        this.bhY = str;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.bhY) + 4;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.putShort((short) this.bhY.length());
        byteBuffer.putShort((short) this.bhZ);
        byteBuffer.put(sr.bi(this.bhY));
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        int i = byteBuffer.getShort();
        this.bhZ = byteBuffer.getShort();
        byte[] bArr = new byte[i];
        byteBuffer.get(bArr);
        this.bhY = sr.y(bArr);
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "AppleGPSCoordinatesBox[" + this.bhY + "]";
    }
}
