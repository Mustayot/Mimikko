/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdx
 * 原始类名 : Segment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cdx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import javax.annotation.Nullable;

/* compiled from: Segment.java */
/* loaded from: classes.dex */
final class Segment {
    static final int SIZE = 8192;
    static final int dZa = 1024;
    boolean dZb;
    boolean dZc;
    cdx dZd;
    cdx dZe;
    final byte[] data;
    int limit;
    int pos;

    cdx() {
        this.data = new byte[8192];
        this.dZc = true;
        this.dZb = false;
    }

    cdx(byte[] bArr, int i, int i2, boolean z, boolean z2) {
        this.data = bArr;
        this.pos = i;
        this.limit = i2;
        this.dZb = z;
        this.dZc = z2;
    }

    cdx aUF() {
        this.dZb = true;
        return new Segment(this.data, this.pos, this.limit, true, false);
    }

    cdx aUG() {
        return new Segment((byte[]) this.data.clone(), this.pos, this.limit, false, true);
    }

    @Nullable
    public cdx aUH() {
        cdx cdxVar = this.dZd != this ? this.dZd : null;
        this.dZe.dZd = this.dZd;
        this.dZd.dZe = this.dZe;
        this.dZd = null;
        this.dZe = null;
        return cdxVar;
    }

    public cdx a(cdx cdxVar) {
        cdxVar.dZe = this;
        cdxVar.dZd = this.dZd;
        this.dZd.dZe = cdxVar;
        this.dZd = cdxVar;
        return cdxVar;
    }

    public cdx sG(int i) {
        cdx aUJ;
        if (i <= 0 || i > this.limit - this.pos) {
            throw new IllegalArgumentException();
        }
        if (i >= 1024) {
            aUJ = aUF();
        } else {
            aUJ = cdy.aUJ();
            System.arraycopy(this.data, this.pos, aUJ.data, 0, i);
        }
        aUJ.limit = aUJ.pos + i;
        this.pos += i;
        this.dZe.a(aUJ);
        return aUJ;
    }

    public void aUI() {
        if (this.dZe == this) {
            throw new IllegalStateException();
        }
        if (this.dZe.dZc) {
            int i = this.limit - this.pos;
            if (i > (8192 - this.dZe.limit) + (this.dZe.dZb ? 0 : this.dZe.pos)) {
                return;
            }
            a(this.dZe, i);
            aUH();
            cdy.b(this);
        }
    }

    public void a(cdx cdxVar, int i) {
        if (!cdxVar.dZc) {
            throw new IllegalArgumentException();
        }
        if (cdxVar.limit + i > 8192) {
            if (cdxVar.dZb) {
                throw new IllegalArgumentException();
            }
            if ((cdxVar.limit + i) - cdxVar.pos > 8192) {
                throw new IllegalArgumentException();
            }
            System.arraycopy(cdxVar.data, cdxVar.pos, cdxVar.data, 0, cdxVar.limit - cdxVar.pos);
            cdxVar.limit -= cdxVar.pos;
            cdxVar.pos = 0;
        }
        System.arraycopy(this.data, this.pos, cdxVar.data, cdxVar.limit, i);
        cdxVar.limit += i;
        this.pos += i;
    }
}
