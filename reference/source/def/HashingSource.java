/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdq
 * 原始类名 : HashingSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* compiled from: HashingSource.java */
/* loaded from: classes3.dex */
public final class HashingSource extends ForwardingSource {
    private final MessageDigest aCu;
    private final Mac dYL;

    public static cdq b(ceb cebVar) {
        return new HashingSource(cebVar, "MD5");
    }

    public static cdq c(ceb cebVar) {
        return new HashingSource(cebVar, "SHA-1");
    }

    public static cdq d(ceb cebVar) {
        return new HashingSource(cebVar, "SHA-256");
    }

    public static cdq a(ceb cebVar, cdi cdiVar) {
        return new HashingSource(cebVar, cdiVar, "HmacSHA1");
    }

    public static cdq b(ceb cebVar, cdi cdiVar) {
        return new HashingSource(cebVar, cdiVar, "HmacSHA256");
    }

    private cdq(ceb cebVar, String str) {
        super(cebVar);
        try {
            this.aCu = MessageDigest.getInstance(str);
            this.dYL = null;
        } catch (NoSuchAlgorithmException unused) {
            throw new AssertionError();
        }
    }

    private cdq(ceb cebVar, cdi cdiVar, String str) {
        super(cebVar);
        try {
            this.dYL = Mac.getInstance(str);
            this.dYL.init(new SecretKeySpec(cdiVar.toByteArray(), str));
            this.aCu = null;
        } catch (InvalidKeyException e) {
            throw new IllegalArgumentException(e);
        } catch (NoSuchAlgorithmException unused) {
            throw new AssertionError();
        }
    }

    @Override // def.cdl, def.ceb
    public long read(cdf cdfVar, long j) throws IOException {
        long read = super.read(cdfVar, j);
        if (read != -1) {
            long j2 = cdfVar.size - read;
            long j3 = cdfVar.size;
            cdx cdxVar = cdfVar.dYu;
            while (j3 > j2) {
                cdxVar = cdxVar.dZe;
                j3 -= cdxVar.limit - cdxVar.pos;
            }
            while (j3 < cdfVar.size) {
                int i = (int) ((cdxVar.pos + j2) - j3);
                if (this.aCu != null) {
                    this.aCu.update(cdxVar.data, i, cdxVar.limit - i);
                } else {
                    this.dYL.update(cdxVar.data, i, cdxVar.limit - i);
                }
                j2 = (cdxVar.limit - cdxVar.pos) + j3;
                cdxVar = cdxVar.dZd;
                j3 = j2;
            }
        }
        return read;
    }

    public cdi aUz() {
        return cdi.of(this.aCu != null ? this.aCu.digest() : this.dYL.doFinal());
    }
}
