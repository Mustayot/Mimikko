/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.adg
 * 原始类名 : AppleRecordingYearBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/adg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.TimeZone;

/* compiled from: AppleRecordingYearBox.java */
/* loaded from: classes3.dex */
public class AppleRecordingYearBox extends AppleDataBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    DateFormat bia;
    Date bib;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AppleRecordingYearBox.java", adg.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getDate", "com.googlecode.mp4parser.boxes.apple.AppleRecordingYearBox", "", "", "", "java.util.Date"), 27);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setDate", "com.googlecode.mp4parser.boxes.apple.AppleRecordingYearBox", "java.util.Date", "date", "", "void"), 31);
    }

    public adg() {
        super("©day", 1);
        this.bib = new Date();
        this.bia = new SimpleDateFormat("yyyy-MM-dd'T'kk:mm:ssZ");
        this.bia.setTimeZone(TimeZone.getTimeZone(bgs.cTa));
    }

    public Date getDate() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bib;
    }

    public void setDate(Date date) {
        aau.JG().a(chf.a(aKp, this, this, date));
        this.bib = date;
    }

    @Override // def.acr
    protected byte[] Lr() {
        return sr.bi(cH(this.bia.format(this.bib)));
    }

    @Override // def.acr
    protected void S(ByteBuffer byteBuffer) {
        try {
            this.bib = this.bia.parse(cG(sm.a(byteBuffer, byteBuffer.remaining())));
        } catch (ParseException e) {
            throw new RuntimeException(e);
        }
    }

    protected static String cG(String str) {
        return str.replaceAll("Z$", "+0000").replaceAll("([0-9][0-9]):([0-9][0-9])$", "$1$2");
    }

    protected static String cH(String str) {
        return str.replaceAll("\\+0000$", "Z");
    }

    @Override // def.acr
    protected int Ls() {
        return sr.bi(cH(this.bia.format(this.bib))).length;
    }
}
