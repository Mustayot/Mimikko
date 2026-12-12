/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vv
 * 原始类名 : SegmentTypeBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* compiled from: SegmentTypeBox.java */
/* loaded from: classes.dex */
public class SegmentTypeBox extends AbstractBox {
    public static final String TYPE = "styp";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private String aKN;
    private long aKO;
    private List<String> aKP;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SegmentTypeBox.java", vv.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getMajorBrand", "com.coremedia.iso.boxes.fragment.SegmentTypeBox", "", "", "", "java.lang.String"), 85);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setMajorBrand", "com.coremedia.iso.boxes.fragment.SegmentTypeBox", "java.lang.String", "majorBrand", "", "void"), 94);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setMinorVersion", "com.coremedia.iso.boxes.fragment.SegmentTypeBox", "long", "minorVersion", "", "void"), 103);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getMinorVersion", "com.coremedia.iso.boxes.fragment.SegmentTypeBox", "", "", "", "long"), 113);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getCompatibleBrands", "com.coremedia.iso.boxes.fragment.SegmentTypeBox", "", "", "", "java.util.List"), 122);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setCompatibleBrands", "com.coremedia.iso.boxes.fragment.SegmentTypeBox", "java.util.List", "compatibleBrands", "", "void"), 126);
    }

    public vv() {
        super(TYPE);
        this.aKP = Collections.emptyList();
    }

    public vv(String str, long j, List<String> list) {
        super(TYPE);
        this.aKP = Collections.emptyList();
        this.aKN = str;
        this.aKO = j;
        this.aKP = list;
    }

    @Override // def.aal
    protected long BS() {
        return (this.aKP.size() * 4) + 8;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.aKN = sm.y(byteBuffer);
        this.aKO = sm.n(byteBuffer);
        int remaining = byteBuffer.remaining() / 4;
        this.aKP = new LinkedList();
        for (int i = 0; i < remaining; i++) {
            this.aKP.add(sm.y(byteBuffer));
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.put(sl.bk(this.aKN));
        so.b(byteBuffer, this.aKO);
        Iterator<String> it = this.aKP.iterator();
        while (it.hasNext()) {
            byteBuffer.put(sl.bk(it.next()));
        }
    }

    public String Cm() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aKN;
    }

    public void br(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.aKN = str;
    }

    public void ag(long j) {
        aau.JG().a(chf.a(aKq, this, this, cgs.dU(j)));
        this.aKO = j;
    }

    public long getMinorVersion() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.aKO;
    }

    public List<String> Cn() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aKP;
    }

    public void G(List<String> list) {
        aau.JG().a(chf.a(aKt, this, this, list));
        this.aKP = list;
    }

    @aaw
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("SegmentTypeBox[");
        sb.append("majorBrand=");
        sb.append(Cm());
        sb.append(";");
        sb.append("minorVersion=");
        sb.append(getMinorVersion());
        for (String str : this.aKP) {
            sb.append(";");
            sb.append("compatibleBrand=");
            sb.append(str);
        }
        sb.append("]");
        return sb.toString();
    }
}
