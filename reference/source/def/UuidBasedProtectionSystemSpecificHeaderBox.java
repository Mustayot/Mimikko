/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afx
 * 原始类名 : UuidBasedProtectionSystemSpecificHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.UUID;

/* compiled from: UuidBasedProtectionSystemSpecificHeaderBox.java */
/* loaded from: classes3.dex */
public class UuidBasedProtectionSystemSpecificHeaderBox extends AbstractFullBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    public static byte[] bmc;
    UUID bmd;
    afu bme;

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("UuidBasedProtectionSystemSpecificHeaderBox.java", afx.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getSystemId", "com.googlecode.mp4parser.boxes.piff.UuidBasedProtectionSystemSpecificHeaderBox", "", "", "", "java.util.UUID"), 67);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setSystemId", "com.googlecode.mp4parser.boxes.piff.UuidBasedProtectionSystemSpecificHeaderBox", "java.util.UUID", "systemId", "", "void"), 71);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getSystemIdString", "com.googlecode.mp4parser.boxes.piff.UuidBasedProtectionSystemSpecificHeaderBox", "", "", "", "java.lang.String"), 75);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getProtectionSpecificHeader", "com.googlecode.mp4parser.boxes.piff.UuidBasedProtectionSystemSpecificHeaderBox", "", "", "", "com.googlecode.mp4parser.boxes.piff.ProtectionSpecificHeader"), 79);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getProtectionSpecificHeaderString", "com.googlecode.mp4parser.boxes.piff.UuidBasedProtectionSystemSpecificHeaderBox", "", "", "", "java.lang.String"), 83);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setProtectionSpecificHeader", "com.googlecode.mp4parser.boxes.piff.UuidBasedProtectionSystemSpecificHeaderBox", "com.googlecode.mp4parser.boxes.piff.ProtectionSpecificHeader", "protectionSpecificHeader", "", "void"), 87);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.piff.UuidBasedProtectionSystemSpecificHeaderBox", "", "", "", "java.lang.String"), 92);
    }

    static {
        BT();
        bmc = new byte[]{-48, -118, 79, 24, com.umeng.commonsdk.proguard.ar.n, -13, 74, -126, -74, -56, 50, -40, -85, -95, -125, -45};
    }

    public afx() {
        super(vc.TYPE, bmc);
    }

    @Override // def.aal
    protected long BS() {
        return this.bme.getData().limit() + 24;
    }

    @Override // def.aal
    public byte[] JA() {
        return bmc;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.a(byteBuffer, this.bmd.getMostSignificantBits());
        so.a(byteBuffer, this.bmd.getLeastSignificantBits());
        ByteBuffer data = this.bme.getData();
        data.rewind();
        so.b(byteBuffer, data.limit());
        byteBuffer.put(data);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        byte[] bArr = new byte[16];
        byteBuffer.get(bArr);
        this.bmd = ahh.O(bArr);
        agv.bA(sm.n(byteBuffer));
        this.bme = afu.a(this.bmd, byteBuffer);
    }

    public UUID NP() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bmd;
    }

    public void c(UUID uuid) {
        aau.JG().a(chf.a(aKp, this, this, uuid));
        this.bmd = uuid;
    }

    public String NT() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bmd.toString();
    }

    public afu NU() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.bme;
    }

    public String NV() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bme.toString();
    }

    public void a(afu afuVar) {
        aau.JG().a(chf.a(aKt, this, this, afuVar));
        this.bme = afuVar;
    }

    public String toString() {
        aau.JG().a(chf.a(aKu, this, this));
        return "UuidBasedProtectionSystemSpecificHeaderBox{systemId=" + this.bmd.toString() + ", dataSize=" + this.bme.getData().limit() + '}';
    }
}
