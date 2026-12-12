/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afn
 * 原始类名 : SampleGroupDescriptionBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.LinkedList;
import java.util.List;

/* compiled from: SampleGroupDescriptionBox.java */
/* loaded from: classes3.dex */
public class SampleGroupDescriptionBox extends AbstractFullBox {
    public static final String TYPE = "sgpd";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private int blP;
    private List<afk> blQ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SampleGroupDescriptionBox.java", afn.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultLength", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleGroupDescriptionBox", "", "", "", "int"), 145);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultLength", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleGroupDescriptionBox", "int", "defaultLength", "", "void"), 149);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getGroupEntries", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleGroupDescriptionBox", "", "", "", "java.util.List"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_APK_TINKER_ID_NOT_FOUND);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setGroupEntries", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleGroupDescriptionBox", "java.util.List", "groupEntries", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_RES_META);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "equals", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleGroupDescriptionBox", "java.lang.Object", "o", "", "boolean"), 162);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "hashCode", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleGroupDescriptionBox", "", "", "", "int"), TinkerReport.KEY_APPLIED_LIB_EXTRACT);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleGroupDescriptionBox", "", "", "", "java.lang.String"), 191);
    }

    public afn() {
        super(TYPE);
        this.blQ = new LinkedList();
        setVersion(1);
    }

    @Override // def.aal
    protected long BS() {
        long j = (getVersion() == 1 ? 12L : 8L) + 4;
        for (afk afkVar : this.blQ) {
            if (getVersion() == 1 && this.blP == 0) {
                j += 4;
            }
            j += afkVar.size();
        }
        return j;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.put(sl.bk(this.blQ.get(0).getType()));
        if (getVersion() == 1) {
            so.b(byteBuffer, this.blP);
        }
        so.b(byteBuffer, this.blQ.size());
        for (afk afkVar : this.blQ) {
            if (getVersion() == 1 && this.blP == 0) {
                so.b(byteBuffer, afkVar.Ns().limit());
            }
            byteBuffer.put(afkVar.Ns());
        }
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        if (getVersion() != 1) {
            throw new RuntimeException("SampleGroupDescriptionBox are only supported in version 1");
        }
        String y = sm.y(byteBuffer);
        if (getVersion() == 1) {
            this.blP = agv.bA(sm.n(byteBuffer));
        }
        long n = sm.n(byteBuffer);
        while (true) {
            long j = n - 1;
            if (n <= 0) {
                return;
            }
            int i = this.blP;
            if (getVersion() == 1) {
                if (this.blP == 0) {
                    i = agv.bA(sm.n(byteBuffer));
                }
                int position = byteBuffer.position() + i;
                ByteBuffer slice = byteBuffer.slice();
                slice.limit(i);
                this.blQ.add(i(slice, y));
                byteBuffer.position(position);
                n = j;
            } else {
                throw new RuntimeException("This should be implemented");
            }
        }
    }

    private afk i(ByteBuffer byteBuffer, String str) {
        afk afqVar;
        if (afm.TYPE.equals(str)) {
            afqVar = new RollRecoveryEntry();
        } else if (afl.TYPE.equals(str)) {
            afqVar = new RateShareEntry();
        } else if (afj.TYPE.equals(str)) {
            afqVar = new CencSampleEncryptionInformationGroupEntry();
        } else if (afr.TYPE.equals(str)) {
            afqVar = new VisualRandomAccessEntry();
        } else if (afp.TYPE.equals(str)) {
            afqVar = new TemporalLevelEntry();
        } else if (bmy.TYPE.equals(str)) {
            afqVar = new SyncSampleEntry();
        } else if (bmz.TYPE.equals(str)) {
            afqVar = new TemporalLayerSampleGroup();
        } else if (bna.TYPE.equals(str)) {
            afqVar = new TemporalSubLayerSampleGroup();
        } else if (bmx.TYPE.equals(str)) {
            afqVar = new StepwiseTemporalLayerEntry();
        } else {
            afqVar = new UnknownEntry(str);
        }
        afqVar.H(byteBuffer);
        return afqVar;
    }

    public int ND() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.blP;
    }

    public void hc(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.blP = i;
    }

    public List<afk> NE() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.blQ;
    }

    public void T(List<afk> list) {
        aau.JG().a(chf.a(aKr, this, this, list));
        this.blQ = list;
    }

    public boolean equals(Object obj) {
        aau.JG().a(chf.a(aKs, this, this, obj));
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        afn afnVar = (afn) obj;
        if (this.blP != afnVar.blP) {
            return false;
        }
        return this.blQ == null ? afnVar.blQ == null : this.blQ.equals(afnVar.blQ);
    }

    public int hashCode() {
        aau.JG().a(chf.a(aKt, this, this));
        return ((this.blP + 0) * 31) + (this.blQ != null ? this.blQ.hashCode() : 0);
    }

    public String toString() {
        aau.JG().a(chf.a(aKu, this, this));
        StringBuilder sb = new StringBuilder("SampleGroupDescriptionBox{groupingType='");
        sb.append(this.blQ.size() > 0 ? this.blQ.get(0).getType() : "????");
        sb.append('\'');
        sb.append(", defaultLength=");
        sb.append(this.blP);
        sb.append(", groupEntries=");
        sb.append(this.blQ);
        sb.append('}');
        return sb.toString();
    }
}
