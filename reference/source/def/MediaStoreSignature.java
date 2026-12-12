/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rm
 * 原始类名 : MediaStoreSignature
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.nio.ByteBuffer;
import java.security.MessageDigest;

/* compiled from: MediaStoreSignature.java */
/* loaded from: classes.dex */
public class MediaStoreSignature implements com.bumptech.glide.load.d {
    private final long aJB;

    @NonNull
    private final String mimeType;
    private final int orientation;

    public rm(@Nullable String str, long j, int i) {
        this.mimeType = str == null ? "" : str;
        this.aJB = j;
        this.orientation = i;
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        rm rmVar = (rm) obj;
        return this.aJB == rmVar.aJB && this.orientation == rmVar.orientation && this.mimeType.equals(rmVar.mimeType);
    }

    @Override // com.bumptech.glide.load.d
    public int hashCode() {
        return (((this.mimeType.hashCode() * 31) + ((int) (this.aJB ^ (this.aJB >>> 32)))) * 31) + this.orientation;
    }

    @Override // com.bumptech.glide.load.d
    public void a(@NonNull MessageDigest messageDigest) {
        messageDigest.update(ByteBuffer.allocate(12).putLong(this.aJB).putInt(this.orientation).array());
        messageDigest.update(this.mimeType.getBytes(axE));
    }
}
