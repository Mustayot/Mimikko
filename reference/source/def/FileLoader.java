/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nv
 * 原始类名 : FileLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.ParcelFileDescriptor;
import android.support.annotation.NonNull;
import android.util.Log;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.DataFetcher;
import def.ModelLoader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: FileLoader.java */
/* loaded from: classes.dex */
public class FileLoader<Data> implements ModelLoader<File, Data> {
    private static final String TAG = "FileLoader";
    private final d<Data> aDu;

    /* compiled from: FileLoader.java */
    public interface TaskExecutor<Data> {
        void F(Data data) throws IOException;

        Data p(File file) throws FileNotFoundException;

        Class<Data> wW();
    }

    @Override // def.od
    /* renamed from: n, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull File file) {
        return true;
    }

    public nv(d<Data> dVar) {
        this.aDu = dVar;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<Data> b(@NonNull File file, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return new ModelLoader.a<>(new ObjectKey(file), new DefaultTaskExecutor(file, this.aDu));
    }

    /* compiled from: FileLoader.java */
    private static final class DefaultTaskExecutor<Data> implements DataFetcher<Data> {
        private final d<Data> aDv;
        private Data data;
        private final File file;

        @Override // def.lr
        public void cancel() {
        }

        c(File file, d<Data> dVar) {
            this.file = file;
            this.aDv = dVar;
        }

        @Override // def.lr
        public void a(@NonNull Priority priority, @NonNull lr.a<? super Data> aVar) {
            try {
                this.data = this.aDv.p(this.file);
                aVar.G(this.data);
            } catch (FileNotFoundException e) {
                if (Log.isLoggable(nv.TAG, 3)) {
                    Log.d(nv.TAG, "Failed to open file", e);
                }
                aVar.d(e);
            }
        }

        @Override // def.lr
        public void cleanup() {
            if (this.data != null) {
                try {
                    this.aDv.F(this.data);
                } catch (IOException unused) {
                }
            }
        }

        @Override // def.lr
        @NonNull
        public Class<Data> wW() {
            return this.aDv.wW();
        }

        @Override // def.lr
        @NonNull
        public DataSource wX() {
            return DataSource.LOCAL;
        }
    }

    /* compiled from: FileLoader.java */
    public static class R<Data> implements ModelLoaderFactory<File, Data> {
        private final d<Data> aDv;

        @Override // def.oe
        public final void yM() {
        }

        public a(d<Data> dVar) {
            this.aDv = dVar;
        }

        @Override // def.oe
        @NonNull
        public final od<File, Data> a(@NonNull oh ohVar) {
            return new FileLoader(this.aDv);
        }
    }

    /* compiled from: FileLoader.java */
    public static class FastSafeIterableMap extends R<InputStream> {
        public e() {
            super(new TaskExecutor<InputStream>() { // from class: def.nv.e.1
                @Override // def.nv.d
                /* renamed from: q, reason: merged with bridge method [inline-methods] */
                public InputStream p(File file) throws FileNotFoundException {
                    return new FileInputStream(file);
                }

                @Override // def.nv.d
                /* renamed from: j, reason: merged with bridge method [inline-methods] */
                public void F(InputStream inputStream) throws IOException {
                    inputStream.close();
                }

                @Override // def.nv.d
                public Class<InputStream> wW() {
                    return InputStream.class;
                }
            });
        }
    }

    /* compiled from: FileLoader.java */
    public static class ArchTaskExecutor extends R<ParcelFileDescriptor> {
        public b() {
            super(new TaskExecutor<ParcelFileDescriptor>() { // from class: def.nv.b.1
                @Override // def.nv.d
                /* renamed from: o, reason: merged with bridge method [inline-methods] */
                public ParcelFileDescriptor p(File file) throws FileNotFoundException {
                    return ParcelFileDescriptor.open(file, CommonNetImpl.FLAG_AUTH);
                }

                @Override // def.nv.d
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void F(ParcelFileDescriptor parcelFileDescriptor) throws IOException {
                    parcelFileDescriptor.close();
                }

                @Override // def.nv.d
                public Class<ParcelFileDescriptor> wW() {
                    return ParcelFileDescriptor.class;
                }
            });
        }
    }
}
