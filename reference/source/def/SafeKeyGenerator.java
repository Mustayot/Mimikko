/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nj
 * 原始类名 : SafeKeyGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.v4.util.Pools;
import def.FactoryPools;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* compiled from: SafeKeyGenerator.java */
/* loaded from: classes.dex */
public class SafeKeyGenerator {
    private final ru<com.bumptech.glide.load.d, String> aCr = new LruCache<>(1000);
    private final Pools.Pool<a> aCs = sb.b(10, new FactoryPools.a<a>() { // from class: def.nj.1
        @Override // def.sb.a
        /* renamed from: yA, reason: merged with bridge method [inline-methods] */
        public a xL() {
            try {
                return new R(MessageDigest.getInstance("SHA-256"));
            } catch (NoSuchAlgorithmException e) {
                throw new RuntimeException(e);
            }
        }
    });

    public String h(com.bumptech.glide.load.d dVar) {
        String str;
        synchronized (this.aCr) {
            str = this.aCr.get(dVar);
        }
        if (str == null) {
            str = i(dVar);
        }
        synchronized (this.aCr) {
            this.aCr.put(dVar, str);
        }
        return str;
    }

    private String i(com.bumptech.glide.load.d dVar) {
        a aVar = (a) rx.checkNotNull(this.aCs.acquire());
        try {
            dVar.a(aVar.aCu);
            return rz.x(aVar.aCu.digest());
        } finally {
            this.aCs.release(aVar);
        }
    }

    /* compiled from: SafeKeyGenerator.java */
    private static final class R implements FactoryPools.c {
        final MessageDigest aCu;
        private final sd azb = sd.BM();

        a(MessageDigest messageDigest) {
            this.aCu = messageDigest;
        }

        @Override // def.sb.c
        @NonNull
        public sd xE() {
            return this.azb;
        }
    }
}
