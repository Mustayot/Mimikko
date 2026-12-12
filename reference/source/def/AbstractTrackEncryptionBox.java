/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.acd
 * 原始类名 : AbstractTrackEncryptionBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/acd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;
import java.util.UUID;

/* compiled from: AbstractTrackEncryptionBox.java */
/* loaded from: classes3.dex */
public abstract class AbstractTrackEncryptionBox extends AbstractFullBox {
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    int bhr;
    int bhs;
    byte[] bht;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AbstractTrackEncryptionBox.java", acd.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultAlgorithmId", "com.googlecode.mp4parser.boxes.AbstractTrackEncryptionBox", "", "", "", "int"), 24);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultAlgorithmId", "com.googlecode.mp4parser.boxes.AbstractTrackEncryptionBox", "int", "defaultAlgorithmId", "", "void"), 28);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultIvSize", "com.googlecode.mp4parser.boxes.AbstractTrackEncryptionBox", "", "", "", "int"), 32);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultIvSize", "com.googlecode.mp4parser.boxes.AbstractTrackEncryptionBox", "int", "defaultIvSize", "", "void"), 36);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getDefault_KID", "com.googlecode.mp4parser.boxes.AbstractTrackEncryptionBox", "", "", "", "java.util.UUID"), 40);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setDefault_KID", "com.googlecode.mp4parser.boxes.AbstractTrackEncryptionBox", "java.util.UUID", vc.TYPE, "", "void"), 46);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "equals", "com.googlecode.mp4parser.boxes.AbstractTrackEncryptionBox", "java.lang.Object", "o", "", "boolean"), 76);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "hashCode", "com.googlecode.mp4parser.boxes.AbstractTrackEncryptionBox", "", "", "", "int"), 90);
    }

    @Override // def.aal
    protected long BS() {
        return 24L;
    }

    protected acd(String str) {
        super(str);
    }

    public int KS() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bhr;
    }

    public void fG(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.bhr = i;
    }

    public int KT() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bhs;
    }

    public void fH(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.bhs = i;
    }

    public UUID KU() {
        aau.JG().a(chf.a(aKs, this, this));
        ByteBuffer wrap = ByteBuffer.wrap(this.bht);
        wrap.order(ByteOrder.BIG_ENDIAN);
        return new UUID(wrap.getLong(), wrap.getLong());
    }

    public void a(UUID uuid) {
        aau.JG().a(chf.a(aKt, this, this, uuid));
        ByteBuffer wrap = ByteBuffer.wrap(new byte[16]);
        wrap.putLong(uuid.getMostSignificantBits());
        wrap.putLong(uuid.getLeastSignificantBits());
        this.bht = wrap.array();
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.bhr = sm.o(byteBuffer);
        this.bhs = sm.r(byteBuffer);
        this.bht = new byte[16];
        byteBuffer.get(this.bht);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.c(byteBuffer, this.bhr);
        so.f(byteBuffer, this.bhs);
        byteBuffer.put(this.bht);
    }

    public boolean equals(Object obj) {
        aau.JG().a(chf.a(aKu, this, this, obj));
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        acd acdVar = (acd) obj;
        return this.bhr == acdVar.bhr && this.bhs == acdVar.bhs && Arrays.equals(this.bht, acdVar.bht);
    }

    public int hashCode() {
        aau.JG().a(chf.a(aKA, this, this));
        return (((this.bhr * 31) + this.bhs) * 31) + (this.bht != null ? Arrays.hashCode(this.bht) : 0);
    }
}
