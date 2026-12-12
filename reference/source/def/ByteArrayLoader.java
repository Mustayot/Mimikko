/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nr
 * 原始类名 : ByteArrayLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import def.ModelLoader;
import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.nio.ByteBuffer;

/* compiled from: ByteArrayLoader.java */
/* loaded from: classes.dex */
public class ByteArrayLoader<Data> implements ModelLoader<byte[], Data> {
    private final b<Data> aDj;

    /* compiled from: ByteArrayLoader.java */
    public interface ArchTaskExecutor<Data> {
        Data v(byte[] bArr);

        Class<Data> wW();
    }

    @Override // def.od
    /* renamed from: t, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull byte[] bArr) {
        return true;
    }

    public nr(b<Data> bVar) {
        this.aDj = bVar;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<Data> b(@NonNull byte[] bArr, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return new ModelLoader.a<>(new ObjectKey(bArr), new DefaultTaskExecutor(bArr, this.aDj));
    }

    /* compiled from: ByteArrayLoader.java */
    private static class DefaultTaskExecutor<Data> implements DataFetcher<Data> {
        private final b<Data> aDj;
        private final byte[] aDl;

        @Override // def.lr
        public void cancel() {
        }

        @Override // def.lr
        public void cleanup() {
        }

        c(byte[] bArr, b<Data> bVar) {
            this.aDl = bArr;
            this.aDj = bVar;
        }

        @Override // def.lr
        public void a(@NonNull Priority priority, @NonNull lr.a<? super Data> aVar) {
            aVar.G(this.aDj.v(this.aDl));
        }

        @Override // def.lr
        @NonNull
        public Class<Data> wW() {
            return this.aDj.wW();
        }

        @Override // def.lr
        @NonNull
        public DataSource wX() {
            return DataSource.LOCAL;
        }
    }

    /* compiled from: ByteArrayLoader.java */
    public static class R implements ModelLoaderFactory<byte[], ByteBuffer> {
        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        @NonNull
        public od<byte[], ByteBuffer> a(@NonNull oh ohVar) {
            return new ByteArrayLoader(new ArchTaskExecutor<ByteBuffer>() { // from class: def.nr.a.1
                @Override // def.nr.b
                /* renamed from: u, reason: merged with bridge method [inline-methods] */
                public ByteBuffer v(byte[] bArr) {
                    return ByteBuffer.wrap(bArr);
                }

                @Override // def.nr.b
                public Class<ByteBuffer> wW() {
                    return ByteBuffer.class;
                }
            });
        }
    }

    /* compiled from: ByteArrayLoader.java */
    public static class TaskExecutor implements ModelLoaderFactory<byte[], InputStream> {
        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        @NonNull
        public od<byte[], InputStream> a(@NonNull oh ohVar) {
            return new ByteArrayLoader(new ArchTaskExecutor<InputStream>() { // from class: def.nr.d.1
                @Override // def.nr.b
                /* renamed from: w, reason: merged with bridge method [inline-methods] */
                public InputStream v(byte[] bArr) {
                    return new ByteArrayInputStream(bArr);
                }

                @Override // def.nr.b
                public Class<InputStream> wW() {
                    return InputStream.class;
                }
            });
        }
    }
}
