/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmz
 * 原始类名 : TemporalLayerSampleGroup
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;

/* compiled from: TemporalLayerSampleGroup.java */
/* loaded from: classes3.dex */
public class TemporalLayerSampleGroup extends GroupEntry {
    public static final String TYPE = "tscl";
    int dzb;
    int dzc;
    boolean dzd;
    int dze;
    long dzf;
    long dzg;
    int dzh;
    int dzi;
    int dzj;
    int dzk;
    int dzl;

    @Override // def.afk
    public String getType() {
        return TYPE;
    }

    @Override // def.afk
    public int size() {
        return 20;
    }

    public int aEc() {
        return this.dzb;
    }

    public void pV(int i) {
        this.dzb = i;
    }

    public int aEd() {
        return this.dzc;
    }

    public void pW(int i) {
        this.dzc = i;
    }

    public boolean aEe() {
        return this.dzd;
    }

    public void fQ(boolean z) {
        this.dzd = z;
    }

    public int aEf() {
        return this.dze;
    }

    public void pX(int i) {
        this.dze = i;
    }

    public long aEg() {
        return this.dzf;
    }

    public void cX(long j) {
        this.dzf = j;
    }

    public long aEh() {
        return this.dzg;
    }

    public void cY(long j) {
        this.dzg = j;
    }

    public int aEi() {
        return this.dzh;
    }

    public void pY(int i) {
        this.dzh = i;
    }

    public int aEj() {
        return this.dzi;
    }

    public void pZ(int i) {
        this.dzi = i;
    }

    public int aEk() {
        return this.dzj;
    }

    public void qa(int i) {
        this.dzj = i;
    }

    public int aEl() {
        return this.dzk;
    }

    public void qb(int i) {
        this.dzk = i;
    }

    public int aEm() {
        return this.dzl;
    }

    public void qc(int i) {
        this.dzl = i;
    }

    @Override // def.afk
    public void H(ByteBuffer byteBuffer) {
        this.dzb = sm.r(byteBuffer);
        int r = sm.r(byteBuffer);
        this.dzc = (r & 192) >> 6;
        this.dzd = (r & 32) > 0;
        this.dze = r & 31;
        this.dzf = sm.n(byteBuffer);
        this.dzg = sm.z(byteBuffer);
        this.dzh = sm.r(byteBuffer);
        this.dzi = sm.p(byteBuffer);
        this.dzj = sm.p(byteBuffer);
        this.dzk = sm.r(byteBuffer);
        this.dzl = sm.p(byteBuffer);
    }

    @Override // def.afk
    public ByteBuffer Ns() {
        ByteBuffer allocate = ByteBuffer.allocate(20);
        so.f(allocate, this.dzb);
        so.f(allocate, (this.dzc << 6) + (this.dzd ? 32 : 0) + this.dze);
        so.b(allocate, this.dzf);
        so.d(allocate, this.dzg);
        so.f(allocate, this.dzh);
        so.d(allocate, this.dzi);
        so.d(allocate, this.dzj);
        so.f(allocate, this.dzk);
        so.d(allocate, this.dzl);
        return (ByteBuffer) allocate.rewind();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        bmz bmzVar = (bmz) obj;
        return this.dzb == bmzVar.dzb && this.dzj == bmzVar.dzj && this.dzl == bmzVar.dzl && this.dzk == bmzVar.dzk && this.dzi == bmzVar.dzi && this.dzg == bmzVar.dzg && this.dzh == bmzVar.dzh && this.dzf == bmzVar.dzf && this.dze == bmzVar.dze && this.dzc == bmzVar.dzc && this.dzd == bmzVar.dzd;
    }

    public int hashCode() {
        return (((((((((((((((((((this.dzb * 31) + this.dzc) * 31) + (this.dzd ? 1 : 0)) * 31) + this.dze) * 31) + ((int) (this.dzf ^ (this.dzf >>> 32)))) * 31) + ((int) (this.dzg ^ (this.dzg >>> 32)))) * 31) + this.dzh) * 31) + this.dzi) * 31) + this.dzj) * 31) + this.dzk) * 31) + this.dzl;
    }

    public String toString() {
        return "TemporalLayerSampleGroup{temporalLayerId=" + this.dzb + ", tlprofile_space=" + this.dzc + ", tltier_flag=" + this.dzd + ", tlprofile_idc=" + this.dze + ", tlprofile_compatibility_flags=" + this.dzf + ", tlconstraint_indicator_flags=" + this.dzg + ", tllevel_idc=" + this.dzh + ", tlMaxBitRate=" + this.dzi + ", tlAvgBitRate=" + this.dzj + ", tlConstantFrameRate=" + this.dzk + ", tlAvgFrameRate=" + this.dzl + '}';
    }
}
