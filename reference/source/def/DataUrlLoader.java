/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nu
 * 原始类名 : DataUrlLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.util.Base64;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import def.ModelLoader;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: DataUrlLoader.java */
/* loaded from: classes.dex */
public final class DataUrlLoader<Model, Data> implements ModelLoader<Model, Data> {
    private static final String aDn = "data:image";
    private static final String aDo = ";base64";
    private final a<Data> aDp;

    /* compiled from: DataUrlLoader.java */
    public interface R<Data> {
        void F(Data data) throws IOException;

        Data aW(String str) throws IllegalArgumentException;

        Class<Data> wW();
    }

    public nu(a<Data> aVar) {
        this.aDp = aVar;
    }

    @Override // def.od
    public od.a<Data> b(@NonNull Model model, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return new ModelLoader.a<>(new ObjectKey(model), new ArchTaskExecutor(model.toString(), this.aDp));
    }

    @Override // def.od
    public boolean M(@NonNull Model model) {
        return model.toString().startsWith(aDn);
    }

    /* compiled from: DataUrlLoader.java */
    private static final class ArchTaskExecutor<Data> implements DataFetcher<Data> {
        private final String aDq;
        private final a<Data> aDr;
        private Data data;

        @Override // def.lr
        public void cancel() {
        }

        b(String str, a<Data> aVar) {
            this.aDq = str;
            this.aDr = aVar;
        }

        @Override // def.lr
        public void a(@NonNull Priority priority, @NonNull lr.a<? super Data> aVar) {
            try {
                this.data = this.aDr.aW(this.aDq);
                aVar.G(this.data);
            } catch (IllegalArgumentException e) {
                aVar.d(e);
            }
        }

        @Override // def.lr
        public void cleanup() {
            try {
                this.aDr.F(this.data);
            } catch (IOException unused) {
            }
        }

        @Override // def.lr
        @NonNull
        public Class<Data> wW() {
            return this.aDr.wW();
        }

        @Override // def.lr
        @NonNull
        public DataSource wX() {
            return DataSource.LOCAL;
        }
    }

    /* compiled from: DataUrlLoader.java */
    public static final class DefaultTaskExecutor<Model> implements ModelLoaderFactory<Model, InputStream> {
        private final a<InputStream> aDs = new R<InputStream>() { // from class: def.nu.c.1
            @Override // def.nu.a
            /* renamed from: aX, reason: merged with bridge method [inline-methods] */
            public InputStream aW(String str) {
                if (!str.startsWith(nu.aDn)) {
                    throw new IllegalArgumentException("Not a valid image data URL.");
                }
                int indexOf = str.indexOf(44);
                if (indexOf == -1) {
                    throw new IllegalArgumentException("Missing comma in data URL.");
                }
                if (!str.substring(0, indexOf).endsWith(nu.aDo)) {
                    throw new IllegalArgumentException("Not a base64 image data URL.");
                }
                return new ByteArrayInputStream(Base64.decode(str.substring(indexOf + 1), 0));
            }

            @Override // def.nu.a
            /* renamed from: j, reason: merged with bridge method [inline-methods] */
            public void F(InputStream inputStream) throws IOException {
                inputStream.close();
            }

            @Override // def.nu.a
            public Class<InputStream> wW() {
                return InputStream.class;
            }
        };

        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        @NonNull
        public od<Model, InputStream> a(@NonNull oh ohVar) {
            return new DataUrlLoader(this.aDs);
        }
    }
}
