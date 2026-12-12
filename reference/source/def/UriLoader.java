/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.om
 * 原始类名 : UriLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/om.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentResolver;
import android.content.res.AssetFileDescriptor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.support.annotation.NonNull;
import def.ModelLoader;
import java.io.InputStream;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* compiled from: UriLoader.java */
/* loaded from: classes.dex */
public class UriLoader<Data> implements ModelLoader<Uri, Data> {
    private static final Set<String> aEi = Collections.unmodifiableSet(new HashSet(Arrays.asList("file", "android.resource", "content")));
    private final c<Data> aEj;

    /* compiled from: UriLoader.java */
    public interface DefaultTaskExecutor<Data> {
        lr<Data> q(Uri uri);
    }

    public om(c<Data> cVar) {
        this.aEj = cVar;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<Data> b(@NonNull Uri uri, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return new ModelLoader.a<>(new ObjectKey(uri), this.aEj.q(uri));
    }

    @Override // def.od
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull Uri uri) {
        return aEi.contains(uri.getScheme());
    }

    /* compiled from: UriLoader.java */
    public static class TaskExecutor implements ModelLoaderFactory<Uri, InputStream>, c<InputStream> {
        private final ContentResolver ayc;

        @Override // def.oe
        public void yM() {
        }

        public d(ContentResolver contentResolver) {
            this.ayc = contentResolver;
        }

        @Override // def.om.c
        public lr<InputStream> q(Uri uri) {
            return new StreamLocalUriFetcher(this.ayc, uri);
        }

        @Override // def.oe
        @NonNull
        public od<Uri, InputStream> a(oh ohVar) {
            return new UriLoader(this);
        }
    }

    /* compiled from: UriLoader.java */
    public static class ArchTaskExecutor implements ModelLoaderFactory<Uri, ParcelFileDescriptor>, c<ParcelFileDescriptor> {
        private final ContentResolver ayc;

        @Override // def.oe
        public void yM() {
        }

        public b(ContentResolver contentResolver) {
            this.ayc = contentResolver;
        }

        @Override // def.om.c
        public lr<ParcelFileDescriptor> q(Uri uri) {
            return new FileDescriptorLocalUriFetcher(this.ayc, uri);
        }

        @Override // def.oe
        @NonNull
        public od<Uri, ParcelFileDescriptor> a(oh ohVar) {
            return new UriLoader(this);
        }
    }

    /* compiled from: UriLoader.java */
    public static final class R implements ModelLoaderFactory<Uri, AssetFileDescriptor>, c<AssetFileDescriptor> {
        private final ContentResolver ayc;

        @Override // def.oe
        public void yM() {
        }

        public a(ContentResolver contentResolver) {
            this.ayc = contentResolver;
        }

        @Override // def.oe
        public od<Uri, AssetFileDescriptor> a(oh ohVar) {
            return new UriLoader(this);
        }

        @Override // def.om.c
        public lr<AssetFileDescriptor> q(Uri uri) {
            return new AssetFileDescriptorLocalUriFetcher(this.ayc, uri);
        }
    }
}
