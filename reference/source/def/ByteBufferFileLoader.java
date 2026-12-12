/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nt
 * 原始类名 : ByteBufferFileLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.util.Log;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import def.ModelLoader;
import java.io.File;
import java.io.IOException;
import java.nio.ByteBuffer;

/* compiled from: ByteBufferFileLoader.java */
/* loaded from: classes.dex */
public class ByteBufferFileLoader implements ModelLoader<File, ByteBuffer> {
    private static final String TAG = "ByteBufferFileLoader";

    @Override // def.od
    /* renamed from: n, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull File file) {
        return true;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<ByteBuffer> b(@NonNull File file, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return new ModelLoader.a<>(new ObjectKey(file), new R(file));
    }

    /* compiled from: ByteBufferFileLoader.java */
    public static class ArchTaskExecutor implements ModelLoaderFactory<File, ByteBuffer> {
        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        @NonNull
        public od<File, ByteBuffer> a(@NonNull oh ohVar) {
            return new ByteBufferFileLoader();
        }
    }

    /* compiled from: ByteBufferFileLoader.java */
    private static final class R implements DataFetcher<ByteBuffer> {
        private final File file;

        @Override // def.lr
        public void cancel() {
        }

        @Override // def.lr
        public void cleanup() {
        }

        a(File file) {
            this.file = file;
        }

        @Override // def.lr
        public void a(@NonNull Priority priority, @NonNull lr.a<? super ByteBuffer> aVar) {
            try {
                aVar.G(ro.r(this.file));
            } catch (IOException e) {
                if (Log.isLoggable(nt.TAG, 3)) {
                    Log.d(nt.TAG, "Failed to obtain ByteBuffer for file", e);
                }
                aVar.d(e);
            }
        }

        @Override // def.lr
        @NonNull
        public Class<ByteBuffer> wW() {
            return ByteBuffer.class;
        }

        @Override // def.lr
        @NonNull
        public DataSource wX() {
            return DataSource.LOCAL;
        }
    }
}
