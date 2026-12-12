/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ok
 * 原始类名 : StringLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ok.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.res.AssetFileDescriptor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import def.ModelLoader;
import java.io.File;
import java.io.InputStream;

/* compiled from: StringLoader.java */
/* loaded from: classes.dex */
public class StringLoader<Data> implements ModelLoader<String, Data> {
    private final od<Uri, Data> aEe;

    @Override // def.od
    /* renamed from: aZ, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull String str) {
        return true;
    }

    public ok(od<Uri, Data> odVar) {
        this.aEe = odVar;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<Data> b(@NonNull String str, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        Uri ba = ba(str);
        if (ba == null) {
            return null;
        }
        return this.aEe.b(ba, i, i2, gVar);
    }

    @Nullable
    private static Uri ba(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        if (str.charAt(0) == '/') {
            return bb(str);
        }
        Uri parse = Uri.parse(str);
        return parse.getScheme() == null ? bb(str) : parse;
    }

    private static Uri bb(String str) {
        return Uri.fromFile(new File(str));
    }

    /* compiled from: StringLoader.java */
    public static class DefaultTaskExecutor implements ModelLoaderFactory<String, InputStream> {
        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        @NonNull
        public od<String, InputStream> a(oh ohVar) {
            return new StringLoader(ohVar.b(Uri.class, InputStream.class));
        }
    }

    /* compiled from: StringLoader.java */
    public static class ArchTaskExecutor implements ModelLoaderFactory<String, ParcelFileDescriptor> {
        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        @NonNull
        public od<String, ParcelFileDescriptor> a(oh ohVar) {
            return new StringLoader(ohVar.b(Uri.class, ParcelFileDescriptor.class));
        }
    }

    /* compiled from: StringLoader.java */
    public static final class R implements ModelLoaderFactory<String, AssetFileDescriptor> {
        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        public od<String, AssetFileDescriptor> a(oh ohVar) {
            return new StringLoader(ohVar.b(Uri.class, AssetFileDescriptor.class));
        }
    }
}
