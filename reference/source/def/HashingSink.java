/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdp
 * 原始类名 : HashingSink
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cdp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import javax.annotation.Nullable;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* compiled from: HashingSink.java */
/* loaded from: classes.dex */
public final class HashingSink extends ForwardingSink {

    @Nullable
    private final MessageDigest aCu;

    @Nullable
    private final Mac dYL;

    public static cdp b(cea ceaVar) {
        return new HashingSink(ceaVar, "MD5");
    }

    public static cdp c(cea ceaVar) {
        return new HashingSink(ceaVar, "SHA-1");
    }

    public static cdp d(cea ceaVar) {
        return new HashingSink(ceaVar, "SHA-256");
    }

    public static cdp e(cea ceaVar) {
        return new HashingSink(ceaVar, "SHA-512");
    }

    public static cdp a(cea ceaVar, cdi cdiVar) {
        return new HashingSink(ceaVar, cdiVar, "HmacSHA1");
    }

    public static cdp b(cea ceaVar, cdi cdiVar) {
        return new HashingSink(ceaVar, cdiVar, "HmacSHA256");
    }

    public static cdp c(cea ceaVar, cdi cdiVar) {
        return new HashingSink(ceaVar, cdiVar, "HmacSHA512");
    }

    private cdp(cea ceaVar, String str) {
        super(ceaVar);
        try {
            this.aCu = MessageDigest.getInstance(str);
            this.dYL = null;
        } catch (NoSuchAlgorithmException unused) {
            throw new AssertionError();
        }
    }

    private cdp(cea ceaVar, cdi cdiVar, String str) {
        super(ceaVar);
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

    @Override // def.cdk, def.cea
    public void write(cdf cdfVar, long j) throws IOException {
        cee.checkOffsetAndCount(cdfVar.size, 0L, j);
        cdx cdxVar = cdfVar.dYu;
        long j2 = 0;
        while (j2 < j) {
            int min = (int) Math.min(j - j2, cdxVar.limit - cdxVar.pos);
            if (this.aCu != null) {
                this.aCu.update(cdxVar.data, cdxVar.pos, min);
            } else {
                this.dYL.update(cdxVar.data, cdxVar.pos, min);
            }
            j2 += min;
            cdxVar = cdxVar.dZd;
        }
        super.write(cdfVar, j);
    }

    public cdi aUz() {
        return cdi.of(this.aCu != null ? this.aCu.digest() : this.dYL.doFinal());
    }
}
