/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bnj
 * 原始类名 : ProtectionSystemSpecificHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bnj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;

/* compiled from: ProtectionSystemSpecificHeaderBox.java */
/* loaded from: classes3.dex */
public class ProtectionSystemSpecificHeaderBox extends AbstractFullBox {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String TYPE = "pssh";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    public static byte[] dzM;
    public static byte[] dzN;
    byte[] content;
    byte[] dzO;
    List<UUID> dzP;

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ProtectionSystemSpecificHeaderBox.java", bnj.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getKeyIds", "com.mp4parser.iso23001.part7.ProtectionSystemSpecificHeaderBox", "", "", "", "java.util.List"), 43);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setKeyIds", "com.mp4parser.iso23001.part7.ProtectionSystemSpecificHeaderBox", "java.util.List", "keyIds", "", "void"), 47);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getSystemId", "com.mp4parser.iso23001.part7.ProtectionSystemSpecificHeaderBox", "", "", "", "[B"), 54);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setSystemId", "com.mp4parser.iso23001.part7.ProtectionSystemSpecificHeaderBox", "[B", "systemId", "", "void"), 58);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getContent", "com.mp4parser.iso23001.part7.ProtectionSystemSpecificHeaderBox", "", "", "", "[B"), 63);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setContent", "com.mp4parser.iso23001.part7.ProtectionSystemSpecificHeaderBox", "[B", "content", "", "void"), 67);
    }

    static {
        BT();
        dzM = ahh.d(UUID.fromString("A2B55680-6F43-11E0-9A3F-0002A5D5C51B"));
        dzN = ahh.d(UUID.fromString("9A04F079-9840-4286-AB92-E65BE0885F95"));
    }

    public List<UUID> aEG() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.dzP;
    }

    public void bM(List<UUID> list) {
        aau.JG().a(chf.a(aKp, this, this, list));
        this.dzP = list;
    }

    public byte[] aEH() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.dzO;
    }

    public void ac(byte[] bArr) {
        aau.JG().a(chf.a(aKr, this, this, bArr));
        this.dzO = bArr;
    }

    public byte[] aEI() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.content;
    }

    public void ad(byte[] bArr) {
        aau.JG().a(chf.a(aKt, this, this, bArr));
        this.content = bArr;
    }

    public bnj() {
        super(TYPE);
        this.dzP = new ArrayList();
    }

    @Override // def.aal
    protected long BS() {
        long length = this.content.length + 24;
        return getVersion() > 0 ? length + 4 + (this.dzP.size() * 16) : length;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.put(this.dzO, 0, 16);
        if (getVersion() > 0) {
            so.b(byteBuffer, this.dzP.size());
            Iterator<UUID> it = this.dzP.iterator();
            while (it.hasNext()) {
                byteBuffer.put(ahh.d(it.next()));
            }
        }
        so.b(byteBuffer, this.content.length);
        byteBuffer.put(this.content);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.dzO = new byte[16];
        byteBuffer.get(this.dzO);
        if (getVersion() > 0) {
            int bA = agv.bA(sm.n(byteBuffer));
            while (true) {
                int i = bA - 1;
                if (bA <= 0) {
                    break;
                }
                byte[] bArr = new byte[16];
                byteBuffer.get(bArr);
                this.dzP.add(ahh.O(bArr));
                bA = i;
            }
        }
        sm.n(byteBuffer);
        this.content = new byte[byteBuffer.remaining()];
        byteBuffer.get(this.content);
    }
}
