/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.lz
 * 原始类名 : LocalUriFetcher
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/lz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentResolver;
import android.net.Uri;
import android.support.annotation.NonNull;
import android.util.Log;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import java.io.FileNotFoundException;
import java.io.IOException;

/* compiled from: LocalUriFetcher.java */
/* loaded from: classes.dex */
public abstract class LocalUriFetcher<T> implements DataFetcher<T> {
    private static final String TAG = "LocalUriFetcher";
    private final ContentResolver ayc;
    private T data;
    private final Uri uri;

    protected abstract void F(T t) throws IOException;

    protected abstract T b(Uri uri, ContentResolver contentResolver) throws FileNotFoundException;

    @Override // def.lr
    public void cancel() {
    }

    public lz(ContentResolver contentResolver, Uri uri) {
        this.ayc = contentResolver;
        this.uri = uri;
    }

    @Override // def.lr
    public final void a(@NonNull Priority priority, @NonNull lr.a<? super T> aVar) {
        try {
            this.data = b(this.uri, this.ayc);
            aVar.G(this.data);
        } catch (FileNotFoundException e) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Failed to open Uri", e);
            }
            aVar.d(e);
        }
    }

    @Override // def.lr
    public void cleanup() {
        if (this.data != null) {
            try {
                F(this.data);
            } catch (IOException unused) {
            }
        }
    }

    @Override // def.lr
    @NonNull
    public DataSource wX() {
        return DataSource.LOCAL;
    }
}
