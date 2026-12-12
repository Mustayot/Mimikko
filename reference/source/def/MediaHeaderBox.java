/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tw
 * 原始类名 : MediaHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Date;

/* compiled from: MediaHeaderBox.java */
/* loaded from: classes.dex */
public class MediaHeaderBox extends AbstractFullBox {
    public static final String TYPE = "mdhd";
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
    private static final /* synthetic */ cfr.b aLf = null;
    private Date aLq;
    private long aLr;
    private Date creationTime;
    private long duration;
    private String language;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("MediaHeaderBox.java", tw.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getCreationTime", "com.coremedia.iso.boxes.MediaHeaderBox", "", "", "", "java.util.Date"), 46);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getModificationTime", "com.coremedia.iso.boxes.MediaHeaderBox", "", "", "", "java.util.Date"), 50);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.MediaHeaderBox", "", "", "", "java.lang.String"), 118);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getTimescale", "com.coremedia.iso.boxes.MediaHeaderBox", "", "", "", "long"), 54);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getDuration", "com.coremedia.iso.boxes.MediaHeaderBox", "", "", "", "long"), 58);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguage", "com.coremedia.iso.boxes.MediaHeaderBox", "", "", "", "java.lang.String"), 62);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setCreationTime", "com.coremedia.iso.boxes.MediaHeaderBox", "java.util.Date", "creationTime", "", "void"), 79);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "setModificationTime", "com.coremedia.iso.boxes.MediaHeaderBox", "java.util.Date", "modificationTime", "", "void"), 83);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setTimescale", "com.coremedia.iso.boxes.MediaHeaderBox", "long", "timescale", "", "void"), 87);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "setDuration", "com.coremedia.iso.boxes.MediaHeaderBox", "long", "duration", "", "void"), 91);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setLanguage", "com.coremedia.iso.boxes.MediaHeaderBox", "java.lang.String", "language", "", "void"), 95);
    }

    public tw() {
        super(TYPE);
        this.creationTime = new Date();
        this.aLq = new Date();
        this.language = "eng";
    }

    public Date getCreationTime() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.creationTime;
    }

    public Date CD() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aLq;
    }

    public long CE() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aLr;
    }

    public long getDuration() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.duration;
    }

    public String getLanguage() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.language;
    }

    @Override // def.aal
    protected long BS() {
        return (getVersion() == 1 ? 32L : 20L) + 2 + 2;
    }

    public void setCreationTime(Date date) {
        aau.JG().a(chf.a(aKt, this, this, date));
        this.creationTime = date;
    }

    public void b(Date date) {
        aau.JG().a(chf.a(aKu, this, this, date));
        this.aLq = date;
    }

    public void ai(long j) {
        aau.JG().a(chf.a(aKA, this, this, cgs.dU(j)));
        this.aLr = j;
    }

    public void setDuration(long j) {
        aau.JG().a(chf.a(aKB, this, this, cgs.dU(j)));
        this.duration = j;
    }

    public void setLanguage(String str) {
        aau.JG().a(chf.a(aKH, this, this, str));
        this.language = str;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        if (getVersion() == 1) {
            this.creationTime = agx.bB(sm.t(byteBuffer));
            this.aLq = agx.bB(sm.t(byteBuffer));
            this.aLr = sm.n(byteBuffer);
            this.duration = sm.t(byteBuffer);
        } else {
            this.creationTime = agx.bB(sm.n(byteBuffer));
            this.aLq = agx.bB(sm.n(byteBuffer));
            this.aLr = sm.n(byteBuffer);
            this.duration = sm.n(byteBuffer);
        }
        this.language = sm.x(byteBuffer);
        sm.p(byteBuffer);
    }

    public String toString() {
        aau.JG().a(chf.a(aLf, this, this));
        return "MediaHeaderBox[creationTime=" + getCreationTime() + ";modificationTime=" + CD() + ";timescale=" + CE() + ";duration=" + getDuration() + ";language=" + getLanguage() + "]";
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        if (getVersion() == 1) {
            so.a(byteBuffer, agx.c(this.creationTime));
            so.a(byteBuffer, agx.c(this.aLq));
            so.b(byteBuffer, this.aLr);
            so.a(byteBuffer, this.duration);
        } else {
            so.b(byteBuffer, agx.c(this.creationTime));
            so.b(byteBuffer, agx.c(this.aLq));
            so.b(byteBuffer, this.aLr);
            so.b(byteBuffer, this.duration);
        }
        so.a(byteBuffer, this.language);
        so.d(byteBuffer, 0);
    }
}
