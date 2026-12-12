/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.lp
 * 原始类名 : AssetPathFetcher
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/lp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.res.AssetManager;
import android.support.annotation.NonNull;
import android.util.Log;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import java.io.IOException;

/* compiled from: AssetPathFetcher.java */
/* loaded from: classes3.dex */
public abstract class AssetPathFetcher<T> implements DataFetcher<T> {
    private static final String TAG = "AssetPathFetcher";
    private final String axK;
    private T data;
    private final AssetManager hW;

    protected abstract void F(T t) throws IOException;

    protected abstract T a(AssetManager assetManager, String str) throws IOException;

    @Override // def.lr
    public void cancel() {
    }

    public lp(AssetManager assetManager, String str) {
        this.hW = assetManager;
        this.axK = str;
    }

    @Override // def.lr
    public void a(@NonNull Priority priority, @NonNull lr.a<? super T> aVar) {
        try {
            this.data = a(this.hW, this.axK);
            aVar.G(this.data);
        } catch (IOException e) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Failed to load data from asset manager", e);
            }
            aVar.d(e);
        }
    }

    @Override // def.lr
    public void cleanup() {
        if (this.data == null) {
            return;
        }
        try {
            F(this.data);
        } catch (IOException unused) {
        }
    }

    @Override // def.lr
    @NonNull
    public DataSource wX() {
        return DataSource.LOCAL;
    }
}
