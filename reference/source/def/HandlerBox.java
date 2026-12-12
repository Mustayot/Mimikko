/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tp
 * 原始类名 : HandlerBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/* compiled from: HandlerBox.java */
/* loaded from: classes.dex */
public class HandlerBox extends AbstractFullBox {
    public static final String TYPE = "hdlr";
    public static final Map<String, String> aKT;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private long a;
    private String aKU;
    private boolean aKV;
    private long aKW;
    private long b;
    private long c;
    private String name;

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("HandlerBox.java", tp.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getHandlerType", "com.coremedia.iso.boxes.HandlerBox", "", "", "", "java.lang.String"), 78);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setName", "com.coremedia.iso.boxes.HandlerBox", "java.lang.String", "name", "", "void"), 87);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setHandlerType", "com.coremedia.iso.boxes.HandlerBox", "java.lang.String", "handlerType", "", "void"), 91);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getName", "com.coremedia.iso.boxes.HandlerBox", "", "", "", "java.lang.String"), 95);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getHumanReadableTrackType", "com.coremedia.iso.boxes.HandlerBox", "", "", "", "java.lang.String"), 99);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.HandlerBox", "", "", "", "java.lang.String"), 149);
    }

    static {
        BT();
        HashMap hashMap = new HashMap();
        hashMap.put("odsm", "ObjectDescriptorStream - defined in ISO/IEC JTC1/SC29/WG11 - CODING OF MOVING PICTURES AND AUDIO");
        hashMap.put("crsm", "ClockReferenceStream - defined in ISO/IEC JTC1/SC29/WG11 - CODING OF MOVING PICTURES AND AUDIO");
        hashMap.put("sdsm", "SceneDescriptionStream - defined in ISO/IEC JTC1/SC29/WG11 - CODING OF MOVING PICTURES AND AUDIO");
        hashMap.put("m7sm", "MPEG7Stream - defined in ISO/IEC JTC1/SC29/WG11 - CODING OF MOVING PICTURES AND AUDIO");
        hashMap.put("ocsm", "ObjectContentInfoStream - defined in ISO/IEC JTC1/SC29/WG11 - CODING OF MOVING PICTURES AND AUDIO");
        hashMap.put("ipsm", "IPMP Stream - defined in ISO/IEC JTC1/SC29/WG11 - CODING OF MOVING PICTURES AND AUDIO");
        hashMap.put("mjsm", "MPEG-J Stream - defined in ISO/IEC JTC1/SC29/WG11 - CODING OF MOVING PICTURES AND AUDIO");
        hashMap.put("mdir", "Apple Meta Data iTunes Reader");
        hashMap.put("mp7b", "MPEG-7 binary XML");
        hashMap.put("mp7t", "MPEG-7 XML");
        hashMap.put("vide", "Video Track");
        hashMap.put("soun", "Sound Track");
        hashMap.put(va.aMD, "Hint Track");
        hashMap.put("appl", "Apple specific");
        hashMap.put(ty.TYPE, "Timed Metadata track - defined in ISO/IEC JTC1/SC29/WG11 - CODING OF MOVING PICTURES AND AUDIO");
        aKT = Collections.unmodifiableMap(hashMap);
    }

    public tp() {
        super(TYPE);
        this.name = null;
        this.aKV = true;
    }

    public String Cp() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aKU;
    }

    public void setName(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.name = str;
    }

    public void bt(String str) {
        aau.JG().a(chf.a(aKq, this, this, str));
        this.aKU = str;
    }

    public String getName() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.name;
    }

    public String Cq() {
        aau.JG().a(chf.a(aKs, this, this));
        return aKT.get(this.aKU) != null ? aKT.get(this.aKU) : "Unknown Handler Type";
    }

    @Override // def.aal
    protected long BS() {
        if (this.aKV) {
            return sr.bl(this.name) + 25;
        }
        return sr.bl(this.name) + 24;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aKW = sm.n(byteBuffer);
        this.aKU = sm.y(byteBuffer);
        this.a = sm.n(byteBuffer);
        this.b = sm.n(byteBuffer);
        this.c = sm.n(byteBuffer);
        if (byteBuffer.remaining() > 0) {
            this.name = sm.a(byteBuffer, byteBuffer.remaining());
            if (this.name.endsWith("\u0000")) {
                this.name = this.name.substring(0, this.name.length() - 1);
                this.aKV = true;
                return;
            } else {
                this.aKV = false;
                return;
            }
        }
        this.aKV = false;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aKW);
        byteBuffer.put(sl.bk(this.aKU));
        so.b(byteBuffer, this.a);
        so.b(byteBuffer, this.b);
        so.b(byteBuffer, this.c);
        if (this.name != null) {
            byteBuffer.put(sr.bi(this.name));
        }
        if (this.aKV) {
            byteBuffer.put((byte) 0);
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKt, this, this));
        return "HandlerBox[handlerType=" + Cp() + ";name=" + getName() + "]";
    }
}
