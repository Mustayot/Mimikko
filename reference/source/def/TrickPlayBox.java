/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vn
 * 原始类名 : TrickPlayBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vn.smali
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

/* compiled from: TrickPlayBox.java */
/* loaded from: classes.dex */
public class TrickPlayBox extends AbstractFullBox {
    public static final String TYPE = "trik";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private List<a> aDZ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrickPlayBox.java", vn.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.coremedia.iso.boxes.dece.TrickPlayBox", "java.util.List", "entries", "", "void"), 32);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.coremedia.iso.boxes.dece.TrickPlayBox", "", "", "", "java.util.List"), 36);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.dece.TrickPlayBox", "", "", "", "java.lang.String"), 103);
    }

    public vn() {
        super(TYPE);
        this.aDZ = new ArrayList();
    }

    public void D(List<a> list) {
        aau.JG().a(chf.a(aKo, this, this, list));
        this.aDZ = list;
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aDZ;
    }

    /* compiled from: TrickPlayBox.java */
    public static class R {
        private int value;

        public a() {
        }

        public a(int i) {
            this.value = i;
        }

        public int Ej() {
            return (this.value >> 6) & 3;
        }

        public void dW(int i) {
            this.value &= 31;
            this.value = ((i & 3) << 6) | this.value;
        }

        public int Ek() {
            return this.value & 63;
        }

        public void dX(int i) {
            this.value = (i & 63) | this.value;
        }

        public String toString() {
            return "Entry{picType=" + Ej() + ",dependencyLevel=" + Ek() + '}';
        }
    }

    @Override // def.aal
    protected long BS() {
        return this.aDZ.size() + 4;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        while (byteBuffer.remaining() > 0) {
            this.aDZ.add(new R(sm.r(byteBuffer)));
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        Iterator<a> it = this.aDZ.iterator();
        while (it.hasNext()) {
            so.f(byteBuffer, it.next().value);
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "TrickPlayBox{entries=" + this.aDZ + '}';
    }
}
