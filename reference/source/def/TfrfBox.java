/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afv
 * 原始类名 : TfrfBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;

/* compiled from: TfrfBox.java */
/* loaded from: classes3.dex */
public class TfrfBox extends AbstractFullBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    public List<a> aDZ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TfrfBox.java", afv.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getFragmentCount", "com.googlecode.mp4parser.boxes.piff.TfrfBox", "", "", "", "long"), 91);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.googlecode.mp4parser.boxes.piff.TfrfBox", "", "", "", "java.util.List"), 95);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.piff.TfrfBox", "", "", "", "java.lang.String"), 100);
    }

    public afv() {
        super(vc.TYPE);
        this.aDZ = new ArrayList();
    }

    @Override // def.aal
    public byte[] JA() {
        return new byte[]{-44, byx.MIN_VALUE, 126, -14, -54, 57, 70, -107, -114, 84, 38, -53, -98, 70, -89, -97};
    }

    @Override // def.aal
    protected long BS() {
        return (this.aDZ.size() * (getVersion() == 1 ? 16 : 8)) + 5;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.f(byteBuffer, this.aDZ.size());
        for (a aVar : this.aDZ) {
            if (getVersion() == 1) {
                so.a(byteBuffer, aVar.blZ);
                so.a(byteBuffer, aVar.bma);
            } else {
                so.b(byteBuffer, aVar.blZ);
                so.b(byteBuffer, aVar.bma);
            }
        }
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        int r = sm.r(byteBuffer);
        for (int i = 0; i < r; i++) {
            a aVar = new R();
            if (getVersion() == 1) {
                aVar.blZ = sm.t(byteBuffer);
                aVar.bma = sm.t(byteBuffer);
            } else {
                aVar.blZ = sm.n(byteBuffer);
                aVar.bma = sm.n(byteBuffer);
            }
            this.aDZ.add(aVar);
        }
    }

    public long NQ() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aDZ.size();
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aDZ;
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "TfrfBox{entries=" + this.aDZ + '}';
    }

    /* compiled from: TfrfBox.java */
    public class R {
        long blZ;
        long bma;

        public a() {
        }

        public long NR() {
            return this.blZ;
        }

        public long NS() {
            return this.bma;
        }

        public String toString() {
            return "Entry{fragmentAbsoluteTime=" + this.blZ + ", fragmentAbsoluteDuration=" + this.bma + '}';
        }
    }
}
