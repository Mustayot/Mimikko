/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.uj
 * 原始类名 : SampleDependencyTypeBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/uj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: SampleDependencyTypeBox.java */
/* loaded from: classes.dex */
public class SampleDependencyTypeBox extends AbstractFullBox {
    public static final String TYPE = "sdtp";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private List<a> aDZ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SampleDependencyTypeBox.java", uj.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.coremedia.iso.boxes.SampleDependencyTypeBox", "", "", "", "java.util.List"), 139);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.coremedia.iso.boxes.SampleDependencyTypeBox", "java.util.List", "entries", "", "void"), 143);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.SampleDependencyTypeBox", "", "", "", "java.lang.String"), 148);
    }

    /* compiled from: SampleDependencyTypeBox.java */
    public static class R {
        private int value;

        public a(int i) {
            this.value = i;
        }

        public int Dd() {
            return (this.value >> 6) & 3;
        }

        public void dz(int i) {
            this.value = ((i & 3) << 6) | (this.value & 63);
        }

        public int De() {
            return (this.value >> 4) & 3;
        }

        public void dA(int i) {
            this.value = ((i & 3) << 4) | (this.value & TinkerReport.KEY_APPLIED_FAIL_COST_30S_LESS);
        }

        public int Df() {
            return (this.value >> 2) & 3;
        }

        public void dB(int i) {
            this.value = ((i & 3) << 2) | (this.value & 243);
        }

        public int Dg() {
            return this.value & 3;
        }

        public void dC(int i) {
            this.value = (i & 3) | (this.value & TinkerReport.KEY_LOADED_EXCEPTION_DEX);
        }

        public String toString() {
            return "Entry{reserved=" + Dd() + ", sampleDependsOn=" + De() + ", sampleIsDependentOn=" + Df() + ", sampleHasRedundancy=" + Dg() + '}';
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return obj != null && getClass() == obj.getClass() && this.value == ((a) obj).value;
        }

        public int hashCode() {
            return this.value;
        }
    }

    public uj() {
        super(TYPE);
        this.aDZ = new ArrayList();
    }

    @Override // def.aal
    protected long BS() {
        return this.aDZ.size() + 4;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        Iterator<a> it = this.aDZ.iterator();
        while (it.hasNext()) {
            so.f(byteBuffer, it.next().value);
        }
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        while (byteBuffer.remaining() > 0) {
            this.aDZ.add(new R(sm.r(byteBuffer)));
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

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "SampleDependencyTypeBox{entries=" + this.aDZ + '}';
    }
}
