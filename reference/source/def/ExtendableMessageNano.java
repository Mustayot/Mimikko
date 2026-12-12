/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aaa
 * 原始类名 : ExtendableMessageNano
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aaa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.ExtendableMessageNano;
import java.io.IOException;

/* compiled from: ExtendableMessageNano.java */
/* loaded from: classes3.dex */
public abstract class ExtendableMessageNano<M extends ExtendableMessageNano<M>> extends MessageNano {
    protected aac aZr;

    @Override // def.aah
    protected int rK() {
        if (this.aZr == null) {
            return 0;
        }
        int i = 0;
        for (int i2 = 0; i2 < this.aZr.size(); i2++) {
            i += this.aZr.fq(i2).rK();
        }
        return i;
    }

    @Override // def.aah
    public void a(zz zzVar) throws IOException {
        if (this.aZr == null) {
            return;
        }
        for (int i = 0; i < this.aZr.size(); i++) {
            this.aZr.fq(i).a(zzVar);
        }
    }

    public final boolean a(aab<M, ?> aabVar) {
        return (this.aZr == null || this.aZr.fp(aak.fv(aabVar.tag)) == null) ? false : true;
    }

    public final <T> T b(aab<M, T> aabVar) {
        aad fp;
        if (this.aZr == null || (fp = this.aZr.fp(aak.fv(aabVar.tag))) == null) {
            return null;
        }
        return (T) fp.c(aabVar);
    }

    public final <T> M a(aab<M, T> aabVar, T t) {
        int fv = aak.fv(aabVar.tag);
        aad aadVar = null;
        if (t == null) {
            if (this.aZr != null) {
                this.aZr.remove(fv);
                if (this.aZr.isEmpty()) {
                    this.aZr = null;
                }
            }
        } else {
            if (this.aZr == null) {
                this.aZr = new FieldArray();
            } else {
                aadVar = this.aZr.fp(fv);
            }
            if (aadVar == null) {
                this.aZr.a(fv, new FieldData(aabVar, t));
            } else {
                aadVar.b(aabVar, t);
            }
        }
        return this;
    }

    protected final boolean a(zy zyVar, int i) throws IOException {
        int position = zyVar.getPosition();
        if (!zyVar.eN(i)) {
            return false;
        }
        int fv = aak.fv(i);
        aaj aajVar = new UnknownFieldData(i, zyVar.aC(position, zyVar.getPosition() - position));
        aad aadVar = null;
        if (this.aZr == null) {
            this.aZr = new FieldArray();
        } else {
            aadVar = this.aZr.fp(fv);
        }
        if (aadVar == null) {
            aadVar = new FieldData();
            this.aZr.a(fv, aadVar);
        }
        aadVar.a(aajVar);
        return true;
    }

    @Override // def.aah
    /* renamed from: Jq, reason: merged with bridge method [inline-methods] */
    public M clone() throws CloneNotSupportedException {
        M m = (M) super.clone();
        aae.a(this, m);
        return m;
    }
}
