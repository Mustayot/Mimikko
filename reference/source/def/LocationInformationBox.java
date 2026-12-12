/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wm
 * 原始类名 : LocationInformationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: LocationInformationBox.java */
/* loaded from: classes.dex */
public class LocationInformationBox extends AbstractFullBox {
    public static final String TYPE = "loci";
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
    private static final /* synthetic */ cfr.b aLE = null;
    private static final /* synthetic */ cfr.b aLF = null;
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    private int aOF;
    private double aOG;
    private double aOH;
    private double aOI;
    private String aOJ;
    private String aOK;
    private String language;
    private String name;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("LocationInformationBox.java", wm.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguage", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "", "", "", "java.lang.String"), 30);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setLanguage", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "java.lang.String", "language", "", "void"), 34);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getAltitude", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "", "", "", "double"), 70);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setAltitude", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "double", "altitude", "", "void"), 74);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "getAstronomicalBody", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "", "", "", "java.lang.String"), 78);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setAstronomicalBody", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "java.lang.String", "astronomicalBody", "", "void"), 82);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "getAdditionalNotes", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "", "", "", "java.lang.String"), 86);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "setAdditionalNotes", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "java.lang.String", "additionalNotes", "", "void"), 90);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getName", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "", "", "", "java.lang.String"), 38);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setName", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "java.lang.String", "name", "", "void"), 42);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getRole", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "", "", "", "int"), 46);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setRole", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "int", "role", "", "void"), 50);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getLongitude", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "", "", "", "double"), 54);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setLongitude", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "double", "longitude", "", "void"), 58);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getLatitude", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "", "", "", "double"), 62);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setLatitude", "com.coremedia.iso.boxes.threegpp26244.LocationInformationBox", "double", "latitude", "", "void"), 66);
    }

    public wm() {
        super(TYPE);
        this.name = "";
        this.aOJ = "";
        this.aOK = "";
    }

    public String getLanguage() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.language;
    }

    public void setLanguage(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.language = str;
    }

    public String getName() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.name;
    }

    public void setName(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.name = str;
    }

    public int getRole() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aOF;
    }

    public void er(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.aOF = i;
    }

    public double getLongitude() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.aOG;
    }

    public void setLongitude(double d) {
        aau.JG().a(chf.a(aKA, this, this, cgs.ab(d)));
        this.aOG = d;
    }

    public double getLatitude() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.aOH;
    }

    public void setLatitude(double d) {
        aau.JG().a(chf.a(aKH, this, this, cgs.ab(d)));
        this.aOH = d;
    }

    public double getAltitude() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.aOI;
    }

    public void setAltitude(double d) {
        aau.JG().a(chf.a(aLg, this, this, cgs.ab(d)));
        this.aOI = d;
    }

    public String FH() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.aOJ;
    }

    public void bD(String str) {
        aau.JG().a(chf.a(aLD, this, this, str));
        this.aOJ = str;
    }

    public String FI() {
        aau.JG().a(chf.a(aLE, this, this));
        return this.aOK;
    }

    public void bE(String str) {
        aau.JG().a(chf.a(aLF, this, this, str));
        this.aOK = str;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bi(this.name).length + 22 + sr.bi(this.aOJ).length + sr.bi(this.aOK).length;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.language = sm.x(byteBuffer);
        this.name = sm.s(byteBuffer);
        this.aOF = sm.r(byteBuffer);
        this.aOG = sm.u(byteBuffer);
        this.aOH = sm.u(byteBuffer);
        this.aOI = sm.u(byteBuffer);
        this.aOJ = sm.s(byteBuffer);
        this.aOK = sm.s(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.a(byteBuffer, this.language);
        byteBuffer.put(sr.bi(this.name));
        byteBuffer.put((byte) 0);
        so.f(byteBuffer, this.aOF);
        so.a(byteBuffer, this.aOG);
        so.a(byteBuffer, this.aOH);
        so.a(byteBuffer, this.aOI);
        byteBuffer.put(sr.bi(this.aOJ));
        byteBuffer.put((byte) 0);
        byteBuffer.put(sr.bi(this.aOK));
        byteBuffer.put((byte) 0);
    }
}
