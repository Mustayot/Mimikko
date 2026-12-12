/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.uf
 * 原始类名 : ProgressiveDownloadInformationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/uf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Collections;
import java.util.LinkedList;
import java.util.List;

/* compiled from: ProgressiveDownloadInformationBox.java */
/* loaded from: classes.dex */
public class ProgressiveDownloadInformationBox extends AbstractFullBox {
    public static final String TYPE = "pdin";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    List<a> aDZ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ProgressiveDownloadInformationBox.java", uf.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.coremedia.iso.boxes.ProgressiveDownloadInformationBox", "", "", "", "java.util.List"), 38);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.coremedia.iso.boxes.ProgressiveDownloadInformationBox", "java.util.List", "entries", "", "void"), 42);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.ProgressiveDownloadInformationBox", "", "", "", "java.lang.String"), 112);
    }

    public uf() {
        super(TYPE);
        this.aDZ = Collections.emptyList();
    }

    @Override // def.aal
    protected long BS() {
        return (this.aDZ.size() * 8) + 4;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        for (a aVar : this.aDZ) {
            so.b(byteBuffer, aVar.CX());
            so.b(byteBuffer, aVar.CY());
        }
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aDZ;
    }

    public void D(List<a> list) {
        aau.JG().a(chf.a(aKp, this, this, list));
        this.aDZ = list;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aDZ = new LinkedList();
        while (byteBuffer.remaining() >= 8) {
            this.aDZ.add(new R(sm.n(byteBuffer), sm.n(byteBuffer)));
        }
    }

    /* compiled from: ProgressiveDownloadInformationBox.java */
    public static class R {
        long aLZ;
        long initialDelay;

        public a(long j, long j2) {
            this.aLZ = j;
            this.initialDelay = j2;
        }

        public long CX() {
            return this.aLZ;
        }

        public void ak(long j) {
            this.aLZ = j;
        }

        public long CY() {
            return this.initialDelay;
        }

        public void al(long j) {
            this.initialDelay = j;
        }

        public String toString() {
            return "Entry{rate=" + this.aLZ + ", initialDelay=" + this.initialDelay + '}';
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.initialDelay == aVar.initialDelay && this.aLZ == aVar.aLZ;
        }

        public int hashCode() {
            return (((int) (this.aLZ ^ (this.aLZ >>> 32))) * 31) + ((int) (this.initialDelay ^ (this.initialDelay >>> 32)));
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "ProgressiveDownloadInfoBox{entries=" + this.aDZ + '}';
    }
}
