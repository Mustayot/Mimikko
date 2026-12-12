/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.oa
 * 原始类名 : MediaStoreFileLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/oa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import def.ModelLoader;
import java.io.File;
import java.io.FileNotFoundException;

/* compiled from: MediaStoreFileLoader.java */
/* loaded from: classes.dex */
public final class MediaStoreFileLoader implements ModelLoader<Uri, File> {
    private final Context context;

    public oa(Context context) {
        this.context = context;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<File> b(@NonNull Uri uri, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return new ModelLoader.a<>(new ObjectKey(uri), new ArchTaskExecutor(this.context, uri));
    }

    @Override // def.od
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull Uri uri) {
        return md.h(uri);
    }

    /* compiled from: MediaStoreFileLoader.java */
    private static class ArchTaskExecutor implements DataFetcher<File> {
        private static final String[] aDK = {"_data"};
        private final Context context;
        private final Uri uri;

        @Override // def.lr
        public void cancel() {
        }

        @Override // def.lr
        public void cleanup() {
        }

        b(Context context, Uri uri) {
            this.context = context;
            this.uri = uri;
        }

        @Override // def.lr
        public void a(@NonNull Priority priority, @NonNull lr.a<? super File> aVar) {
            Cursor query = this.context.getContentResolver().query(this.uri, aDK, null, null, null);
            if (query != null) {
                try {
                    r0 = query.moveToFirst() ? query.getString(query.getColumnIndexOrThrow("_data")) : null;
                } finally {
                    query.close();
                }
            }
            if (TextUtils.isEmpty(r0)) {
                aVar.d(new FileNotFoundException("Failed to find file path for: " + this.uri));
                return;
            }
            aVar.G(new File(r0));
        }

        @Override // def.lr
        @NonNull
        public Class<File> wW() {
            return File.class;
        }

        @Override // def.lr
        @NonNull
        public DataSource wX() {
            return DataSource.LOCAL;
        }
    }

    /* compiled from: MediaStoreFileLoader.java */
    public static final class R implements ModelLoaderFactory<Uri, File> {
        private final Context context;

        @Override // def.oe
        public void yM() {
        }

        public a(Context context) {
            this.context = context;
        }

        @Override // def.oe
        @NonNull
        public od<Uri, File> a(oh ohVar) {
            return new MediaStoreFileLoader(this.context);
        }
    }
}
