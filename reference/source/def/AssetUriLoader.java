/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nq
 * 原始类名 : AssetUriLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.res.AssetManager;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.support.annotation.NonNull;
import def.ModelLoader;
import java.io.InputStream;

/* compiled from: AssetUriLoader.java */
/* loaded from: classes.dex */
public class AssetUriLoader<Data> implements ModelLoader<Uri, Data> {
    private static final String aDf = "android_asset";
    private static final String aDg = "file:///android_asset/";
    private static final int aDh = aDg.length();
    private final a<Data> aDi;
    private final AssetManager hW;

    /* compiled from: AssetUriLoader.java */
    public interface R<Data> {
        lr<Data> d(AssetManager assetManager, String str);
    }

    public nq(AssetManager assetManager, a<Data> aVar) {
        this.hW = assetManager;
        this.aDi = aVar;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<Data> b(@NonNull Uri uri, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return new ModelLoader.a<>(new ObjectKey(uri), this.aDi.d(this.hW, uri.toString().substring(aDh)));
    }

    @Override // def.od
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull Uri uri) {
        return "file".equals(uri.getScheme()) && !uri.getPathSegments().isEmpty() && aDf.equals(uri.getPathSegments().get(0));
    }

    /* compiled from: AssetUriLoader.java */
    public static class DefaultTaskExecutor implements R<InputStream>, oe<Uri, InputStream> {
        private final AssetManager hW;

        @Override // def.oe
        public void yM() {
        }

        public c(AssetManager assetManager) {
            this.hW = assetManager;
        }

        @Override // def.oe
        @NonNull
        public od<Uri, InputStream> a(oh ohVar) {
            return new AssetUriLoader(this.hW, this);
        }

        @Override // def.nq.a
        public lr<InputStream> d(AssetManager assetManager, String str) {
            return new StreamAssetPathFetcher(assetManager, str);
        }
    }

    /* compiled from: AssetUriLoader.java */
    public static class ArchTaskExecutor implements R<ParcelFileDescriptor>, oe<Uri, ParcelFileDescriptor> {
        private final AssetManager hW;

        @Override // def.oe
        public void yM() {
        }

        public b(AssetManager assetManager) {
            this.hW = assetManager;
        }

        @Override // def.oe
        @NonNull
        public od<Uri, ParcelFileDescriptor> a(oh ohVar) {
            return new AssetUriLoader(this.hW, this);
        }

        @Override // def.nq.a
        public lr<ParcelFileDescriptor> d(AssetManager assetManager, String str) {
            return new FileDescriptorAssetPathFetcher(assetManager, str);
        }
    }
}
