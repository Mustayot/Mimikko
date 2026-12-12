/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ael
 * 原始类名 : AssetInformationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ael.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AssetInformationBox.java */
/* loaded from: classes3.dex */
public class AssetInformationBox extends AbstractFullBox {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String TYPE = "ainf";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    String bjb;
    String bjc;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AssetInformationBox.java", ael.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getApid", "com.googlecode.mp4parser.boxes.dece.AssetInformationBox", "", "", "", "java.lang.String"), avd.bTW);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setApid", "com.googlecode.mp4parser.boxes.dece.AssetInformationBox", "java.lang.String", "apid", "", "void"), 135);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getProfileVersion", "com.googlecode.mp4parser.boxes.dece.AssetInformationBox", "", "", "", "java.lang.String"), 139);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setProfileVersion", "com.googlecode.mp4parser.boxes.dece.AssetInformationBox", "java.lang.String", "profileVersion", "", "void"), 143);
    }

    /* compiled from: AssetInformationBox.java */
    public static class R {
        public String bjd;
        public String bje;
        public String bjf;

        public a(String str, String str2, String str3) {
            this.bjd = str;
            this.bje = str2;
            this.bjf = str3;
        }

        public String toString() {
            return "{namespace='" + this.bjd + "', profileLevelIdc='" + this.bje + "', assetId='" + this.bjf + "'}";
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.bjf.equals(aVar.bjf) && this.bjd.equals(aVar.bjd) && this.bje.equals(aVar.bje);
        }

        public int hashCode() {
            return (((this.bjd.hashCode() * 31) + this.bje.hashCode()) * 31) + this.bjf.hashCode();
        }

        public int getSize() {
            return sr.bl(this.bjd) + 3 + sr.bl(this.bje) + sr.bl(this.bjf);
        }
    }

    public ael() {
        super(TYPE);
        this.bjb = "";
        this.bjc = "0000";
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.bjb) + 9;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        if (getVersion() == 0) {
            byteBuffer.put(sr.bi(this.bjc), 0, 4);
            byteBuffer.put(sr.bi(this.bjb));
            byteBuffer.put((byte) 0);
        } else {
            throw new RuntimeException("Unknown ainf version " + getVersion());
        }
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.bjc = sm.a(byteBuffer, 4);
        this.bjb = sm.s(byteBuffer);
    }

    public String Mt() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bjb;
    }

    public void cJ(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.bjb = str;
    }

    public String Mu() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bjc;
    }

    public void cK(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.bjc = str;
    }

    @aaw
    public boolean isHidden() {
        return (getFlags() & 1) == 1;
    }

    @aaw
    public void setHidden(boolean z) {
        int flags = getFlags();
        if (isHidden() ^ z) {
            if (z) {
                setFlags(flags | 1);
            } else {
                setFlags(16777214 & flags);
            }
        }
    }
}
