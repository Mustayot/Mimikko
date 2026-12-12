/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aen
 * 原始类名 : ContentInformationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aen.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.LinkedHashMap;
import java.util.Map;

/* compiled from: ContentInformationBox.java */
/* loaded from: classes3.dex */
public class ContentInformationBox extends AbstractFullBox {
    public static final String TYPE = "cinf";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKB = null;
    private static final /* synthetic */ cfr.b aKH = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private static final /* synthetic */ cfr.b aLC = null;
    private static final /* synthetic */ cfr.b aLD = null;
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    String bje;
    String bji;
    String bjj;
    String bjk;
    String bjl;
    Map<String, String> bjm;
    Map<String, String> bjn;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ContentInformationBox.java", aen.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getMimeSubtypeName", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "", "", "", "java.lang.String"), 144);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setMimeSubtypeName", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "java.lang.String", "mimeSubtypeName", "", "void"), 148);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getBrandEntries", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "", "", "", "java.util.Map"), TinkerReport.KEY_APPLIED_RESOURCE_EXTRACT);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setBrandEntries", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "java.util.Map", "brandEntries", "", "void"), 188);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "getIdEntries", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "", "", "", "java.util.Map"), 192);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setIdEntries", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "java.util.Map", "idEntries", "", "void"), 196);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getProfileLevelIdc", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "", "", "", "java.lang.String"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_LIB_META);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setProfileLevelIdc", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "java.lang.String", "profileLevelIdc", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_TINKER_ID_NOT_EQUAL);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getCodecs", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "", "", "", "java.lang.String"), 160);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setCodecs", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "java.lang.String", "codecs", "", "void"), 164);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getProtection", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "", "", "", "java.lang.String"), 168);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setProtection", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "java.lang.String", "protection", "", "void"), 172);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguages", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "", "", "", "java.lang.String"), 176);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setLanguages", "com.googlecode.mp4parser.boxes.dece.ContentInformationBox", "java.lang.String", "languages", "", "void"), TinkerReport.KEY_APPLIED_VERSION_CHECK);
    }

    public aen() {
        super(TYPE);
        this.bjm = new LinkedHashMap();
        this.bjn = new LinkedHashMap();
    }

    @Override // def.aal
    protected long BS() {
        long bl = sr.bl(this.bji) + 1 + 4 + sr.bl(this.bje) + 1 + sr.bl(this.bjj) + 1 + sr.bl(this.bjk) + 1 + sr.bl(this.bjl) + 1 + 1;
        for (Map.Entry<String, String> entry : this.bjm.entrySet()) {
            bl = bl + sr.bl(entry.getKey()) + 1 + sr.bl(entry.getValue()) + 1;
        }
        long j = bl + 1;
        for (Map.Entry<String, String> entry2 : this.bjn.entrySet()) {
            j = j + sr.bl(entry2.getKey()) + 1 + sr.bl(entry2.getValue()) + 1;
        }
        return j;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.c(byteBuffer, this.bji);
        so.c(byteBuffer, this.bje);
        so.c(byteBuffer, this.bjj);
        so.c(byteBuffer, this.bjk);
        so.c(byteBuffer, this.bjl);
        so.f(byteBuffer, this.bjm.size());
        for (Map.Entry<String, String> entry : this.bjm.entrySet()) {
            so.c(byteBuffer, entry.getKey());
            so.c(byteBuffer, entry.getValue());
        }
        so.f(byteBuffer, this.bjn.size());
        for (Map.Entry<String, String> entry2 : this.bjn.entrySet()) {
            so.c(byteBuffer, entry2.getKey());
            so.c(byteBuffer, entry2.getValue());
        }
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.bji = sm.s(byteBuffer);
        this.bje = sm.s(byteBuffer);
        this.bjj = sm.s(byteBuffer);
        this.bjk = sm.s(byteBuffer);
        this.bjl = sm.s(byteBuffer);
        int r = sm.r(byteBuffer);
        while (true) {
            int i = r - 1;
            if (r <= 0) {
                break;
            }
            this.bjm.put(sm.s(byteBuffer), sm.s(byteBuffer));
            r = i;
        }
        int r2 = sm.r(byteBuffer);
        while (true) {
            int i2 = r2 - 1;
            if (r2 <= 0) {
                return;
            }
            this.bjn.put(sm.s(byteBuffer), sm.s(byteBuffer));
            r2 = i2;
        }
    }

    /* compiled from: ContentInformationBox.java */
    public static class R {
        String bjo;
        String version;

        public a(String str, String str2) {
            this.bjo = str;
            this.version = str2;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            if (this.bjo == null ? aVar.bjo == null : this.bjo.equals(aVar.bjo)) {
                return this.version == null ? aVar.version == null : this.version.equals(aVar.version);
            }
            return false;
        }

        public int hashCode() {
            return ((this.bjo != null ? this.bjo.hashCode() : 0) * 31) + (this.version != null ? this.version.hashCode() : 0);
        }
    }

    public String Mx() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bji;
    }

    public void cN(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.bji = str;
    }

    public String My() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bje;
    }

    public void cO(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.bje = str;
    }

    public String Mz() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bjj;
    }

    public void cP(String str) {
        aau.JG().a(chf.a(aKt, this, this, str));
        this.bjj = str;
    }

    public String MA() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.bjk;
    }

    public void cQ(String str) {
        aau.JG().a(chf.a(aKA, this, this, str));
        this.bjk = str;
    }

    public String MB() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.bjl;
    }

    public void cR(String str) {
        aau.JG().a(chf.a(aKH, this, this, str));
        this.bjl = str;
    }

    public Map<String, String> MC() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.bjm;
    }

    public void m(Map<String, String> map) {
        aau.JG().a(chf.a(aLg, this, this, map));
        this.bjm = map;
    }

    public Map<String, String> MD() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.bjn;
    }

    public void n(Map<String, String> map) {
        aau.JG().a(chf.a(aLD, this, this, map));
        this.bjn = map;
    }
}
