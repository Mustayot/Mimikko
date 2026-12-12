/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.na
 * 原始类名 : DiskLruCacheFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/na.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.DiskCache;
import java.io.File;

/* compiled from: DiskLruCacheFactory.java */
/* loaded from: classes.dex */
public class DiskLruCacheFactory implements DiskCache.a {
    private final long aBO;
    private final a aBP;

    /* compiled from: DiskLruCacheFactory.java */
    public interface R {
        File yp();
    }

    public na(final String str, long j) {
        this(new R() { // from class: def.na.1
            @Override // def.na.a
            public File yp() {
                return new File(str);
            }
        }, j);
    }

    public na(final String str, final String str2, long j) {
        this(new R() { // from class: def.na.2
            @Override // def.na.a
            public File yp() {
                return new File(str, str2);
            }
        }, j);
    }

    public na(a aVar, long j) {
        this.aBO = j;
        this.aBP = aVar;
    }

    @Override // def.mx.a
    public mx yn() {
        File yp = this.aBP.yp();
        if (yp == null) {
            return null;
        }
        if (yp.mkdirs() || (yp.exists() && yp.isDirectory())) {
            return nb.b(yp, this.aBO);
        }
        return null;
    }
}
