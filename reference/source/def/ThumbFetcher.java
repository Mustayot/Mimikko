/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.me
 * 原始类名 : ThumbFetcher
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/me.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.provider.MediaStore;
import android.support.annotation.NonNull;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: ThumbFetcher.java */
/* loaded from: classes.dex */
public class ThumbFetcher implements DataFetcher<InputStream> {
    private static final String TAG = "MediaStoreThumbFetcher";
    private final Uri ayl;
    private final mg aym;
    private InputStream inputStream;

    @Override // def.lr
    public void cancel() {
    }

    public static me a(Context context, Uri uri) {
        return a(context, uri, new R(context.getContentResolver()));
    }

    public static me b(Context context, Uri uri) {
        return a(context, uri, new ArchTaskExecutor(context.getContentResolver()));
    }

    private static me a(Context context, Uri uri, mf mfVar) {
        return new ThumbFetcher(uri, new ThumbnailStreamOpener(com.bumptech.glide.d.aZ(context).vO().vS(), mfVar, com.bumptech.glide.d.aZ(context).vI(), context.getContentResolver()));
    }

    @VisibleForTesting
    me(Uri uri, mg mgVar) {
        this.ayl = uri;
        this.aym = mgVar;
    }

    @Override // def.lr
    public void a(@NonNull Priority priority, @NonNull lr.a<? super InputStream> aVar) {
        try {
            this.inputStream = xb();
            aVar.G(this.inputStream);
        } catch (FileNotFoundException e) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Failed to find thumbnail file", e);
            }
            aVar.d(e);
        }
    }

    private InputStream xb() throws FileNotFoundException {
        InputStream n = this.aym.n(this.ayl);
        int m = n != null ? this.aym.m(this.ayl) : -1;
        return m != -1 ? new ExifOrientationStream(n, m) : n;
    }

    @Override // def.lr
    public void cleanup() {
        if (this.inputStream != null) {
            try {
                this.inputStream.close();
            } catch (IOException unused) {
            }
        }
    }

    @Override // def.lr
    @NonNull
    public Class<InputStream> wW() {
        return InputStream.class;
    }

    @Override // def.lr
    @NonNull
    public DataSource wX() {
        return DataSource.LOCAL;
    }

    /* compiled from: ThumbFetcher.java */
    static class ArchTaskExecutor implements ThumbnailQuery {
        private static final String[] ayn = {"_data"};
        private static final String ayo = "kind = 1 AND video_id = ?";
        private final ContentResolver ayc;

        b(ContentResolver contentResolver) {
            this.ayc = contentResolver;
        }

        @Override // def.mf
        public Cursor l(Uri uri) {
            return this.ayc.query(MediaStore.Video.Thumbnails.EXTERNAL_CONTENT_URI, ayn, ayo, new String[]{uri.getLastPathSegment()}, null);
        }
    }

    /* compiled from: ThumbFetcher.java */
    static class R implements ThumbnailQuery {
        private static final String[] ayn = {"_data"};
        private static final String ayo = "kind = 1 AND image_id = ?";
        private final ContentResolver ayc;

        a(ContentResolver contentResolver) {
            this.ayc = contentResolver;
        }

        @Override // def.mf
        public Cursor l(Uri uri) {
            return this.ayc.query(MediaStore.Images.Thumbnails.EXTERNAL_CONTENT_URI, ayn, ayo, new String[]{uri.getLastPathSegment()}, null);
        }
    }
}
