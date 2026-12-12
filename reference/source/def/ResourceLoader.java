/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.oi
 * 原始类名 : ResourceLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/oi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.res.AssetFileDescriptor;
import android.content.res.Resources;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import def.ModelLoader;
import java.io.InputStream;

/* compiled from: ResourceLoader.java */
/* loaded from: classes.dex */
public class ResourceLoader<Data> implements ModelLoader<Integer, Data> {
    private static final String TAG = "ResourceLoader";
    private final od<Uri, Data> aEe;
    private final Resources aEf;

    @Override // def.od
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull Integer num) {
        return true;
    }

    public oi(Resources resources, od<Uri, Data> odVar) {
        this.aEf = resources;
        this.aEe = odVar;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<Data> b(@NonNull Integer num, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        Uri e = e(num);
        if (e == null) {
            return null;
        }
        return this.aEe.b(e, i, i2, gVar);
    }

    @Nullable
    private Uri e(Integer num) {
        try {
            return Uri.parse("android.resource://" + this.aEf.getResourcePackageName(num.intValue()) + '/' + this.aEf.getResourceTypeName(num.intValue()) + '/' + this.aEf.getResourceEntryName(num.intValue()));
        } catch (Resources.NotFoundException e) {
            if (!Log.isLoggable(TAG, 5)) {
                return null;
            }
            Log.w(TAG, "Received invalid resource id: " + num, e);
            return null;
        }
    }

    /* compiled from: ResourceLoader.java */
    public static class DefaultTaskExecutor implements ModelLoaderFactory<Integer, InputStream> {
        private final Resources aEf;

        @Override // def.oe
        public void yM() {
        }

        public c(Resources resources) {
            this.aEf = resources;
        }

        @Override // def.oe
        @NonNull
        public od<Integer, InputStream> a(oh ohVar) {
            return new ResourceLoader(this.aEf, ohVar.b(Uri.class, InputStream.class));
        }
    }

    /* compiled from: ResourceLoader.java */
    public static class ArchTaskExecutor implements ModelLoaderFactory<Integer, ParcelFileDescriptor> {
        private final Resources aEf;

        @Override // def.oe
        public void yM() {
        }

        public b(Resources resources) {
            this.aEf = resources;
        }

        @Override // def.oe
        @NonNull
        public od<Integer, ParcelFileDescriptor> a(oh ohVar) {
            return new ResourceLoader(this.aEf, ohVar.b(Uri.class, ParcelFileDescriptor.class));
        }
    }

    /* compiled from: ResourceLoader.java */
    public static final class R implements ModelLoaderFactory<Integer, AssetFileDescriptor> {
        private final Resources aEf;

        @Override // def.oe
        public void yM() {
        }

        public a(Resources resources) {
            this.aEf = resources;
        }

        @Override // def.oe
        public od<Integer, AssetFileDescriptor> a(oh ohVar) {
            return new ResourceLoader(this.aEf, ohVar.b(Uri.class, AssetFileDescriptor.class));
        }
    }

    /* compiled from: ResourceLoader.java */
    public static class TaskExecutor implements ModelLoaderFactory<Integer, Uri> {
        private final Resources aEf;

        @Override // def.oe
        public void yM() {
        }

        public d(Resources resources) {
            this.aEf = resources;
        }

        @Override // def.oe
        @NonNull
        public od<Integer, Uri> a(oh ohVar) {
            return new ResourceLoader(this.aEf, ol.za());
        }
    }
}
