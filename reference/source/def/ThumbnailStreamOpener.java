/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mg
 * 原始类名 : ThumbnailStreamOpener
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentResolver;
import android.database.Cursor;
import android.net.Uri;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.Log;
import com.bumptech.glide.load.ImageHeaderParser;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.List;

/* compiled from: ThumbnailStreamOpener.java */
/* loaded from: classes.dex */
class ThumbnailStreamOpener {
    private static final String TAG = "ThumbStreamOpener";
    private static final mc ayp = new FileService();
    private final mi ayb;
    private final ContentResolver ayc;
    private final mc ayq;
    private final mf ayr;
    private final List<ImageHeaderParser> ays;

    mg(List<ImageHeaderParser> list, mf mfVar, mi miVar, ContentResolver contentResolver) {
        this(list, ayp, mfVar, miVar, contentResolver);
    }

    mg(List<ImageHeaderParser> list, mc mcVar, mf mfVar, mi miVar, ContentResolver contentResolver) {
        this.ayq = mcVar;
        this.ayr = mfVar;
        this.ayb = miVar;
        this.ayc = contentResolver;
        this.ays = list;
    }

    /* JADX WARN: Removed duplicated region for block: B:30:0x0047 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    int m(Uri uri) {
        InputStream inputStream;
        Throwable e;
        try {
            inputStream = this.ayc.openInputStream(uri);
            try {
                try {
                    int b = com.bumptech.glide.load.c.b(this.ays, inputStream, this.ayb);
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (IOException unused) {
                        }
                    }
                    return b;
                } catch (IOException | NullPointerException e2) {
                    e = e2;
                    if (Log.isLoggable(TAG, 3)) {
                        Log.d(TAG, "Failed to open uri: " + uri, e);
                    }
                    if (inputStream == null) {
                        return -1;
                    }
                    try {
                        inputStream.close();
                        return -1;
                    } catch (IOException unused2) {
                        return -1;
                    }
                }
            } catch (Throwable th) {
                th = th;
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (IOException unused3) {
                    }
                }
                throw th;
            }
        } catch (IOException | NullPointerException e3) {
            inputStream = null;
            e = e3;
        } catch (Throwable th2) {
            th = th2;
            inputStream = null;
            if (inputStream != null) {
            }
            throw th;
        }
    }

    public InputStream n(Uri uri) throws FileNotFoundException {
        String o = o(uri);
        if (TextUtils.isEmpty(o)) {
            return null;
        }
        File aT = this.ayq.aT(o);
        if (!k(aT)) {
            return null;
        }
        Uri fromFile = Uri.fromFile(aT);
        try {
            return this.ayc.openInputStream(fromFile);
        } catch (NullPointerException e) {
            throw ((FileNotFoundException) new FileNotFoundException("NPE opening uri: " + uri + " -> " + fromFile).initCause(e));
        }
    }

    @Nullable
    private String o(@NonNull Uri uri) {
        Cursor l = this.ayr.l(uri);
        if (l != null) {
            try {
                if (l.moveToFirst()) {
                    return l.getString(0);
                }
            } finally {
                if (l != null) {
                    l.close();
                }
            }
        }
        if (l != null) {
            l.close();
        }
        return null;
    }

    private boolean k(File file) {
        return this.ayq.exists(file) && 0 < this.ayq.j(file);
    }
}
