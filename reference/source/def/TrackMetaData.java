/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abg
 * 原始类名 : TrackMetaData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Date;

/* compiled from: TrackMetaData.java */
/* loaded from: classes3.dex */
public class TrackMetaData implements Cloneable {
    private long aLr;
    private float aLt;
    private double aMB;
    int aMz;
    private double ix;
    private String language = "eng";
    private Date aLq = new Date();
    private Date creationTime = new Date();
    private ahe aLu = ahe.boY;
    private long aMy = 1;
    private int baW = 0;

    public String getLanguage() {
        return this.language;
    }

    public void setLanguage(String str) {
        this.language = str;
    }

    public long CE() {
        return this.aLr;
    }

    public void ai(long j) {
        this.aLr = j;
    }

    public Date CD() {
        return this.aLq;
    }

    public void b(Date date) {
        this.aLq = date;
    }

    public Date getCreationTime() {
        return this.creationTime;
    }

    public void setCreationTime(Date date) {
        this.creationTime = date;
    }

    public double cw() {
        return this.ix;
    }

    public void l(double d) {
        this.ix = d;
    }

    public double DM() {
        return this.aMB;
    }

    public void m(double d) {
        this.aMB = d;
    }

    public long DK() {
        return this.aMy;
    }

    public void av(long j) {
        this.aMy = j;
    }

    public int getLayer() {
        return this.aMz;
    }

    public void dI(int i) {
        this.aMz = i;
    }

    public float getVolume() {
        return this.aLt;
    }

    public void setVolume(float f) {
        this.aLt = f;
    }

    public int getGroup() {
        return this.baW;
    }

    public void fw(int i) {
        this.baW = i;
    }

    public ahe CK() {
        return this.aLu;
    }

    public void a(ahe aheVar) {
        this.aLu = aheVar;
    }

    public Object clone() {
        try {
            return super.clone();
        } catch (CloneNotSupportedException unused) {
            return null;
        }
    }
}
