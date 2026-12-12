/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ay
 * 原始类名 : ImageAssetManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ay.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import android.view.View;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* compiled from: ImageAssetManager.java */
/* loaded from: classes3.dex */
public class ImageAssetManager {
    private static final Object hZ = new Object();
    private final Context context;
    private String ia;

    @Nullable
    private com.airbnb.lottie.d ib;
    private final Map<String, com.airbnb.lottie.i> ic;

    public ay(Drawable.Callback callback, String str, com.airbnb.lottie.d dVar, Map<String, com.airbnb.lottie.i> map) {
        this.ia = str;
        if (!TextUtils.isEmpty(str) && this.ia.charAt(this.ia.length() - 1) != '/') {
            this.ia += '/';
        }
        if (!(callback instanceof View)) {
            Log.w(com.airbnb.lottie.e.TAG, "LottieDrawable must be inside of a view for images to work.");
            this.ic = new HashMap();
            this.context = null;
        } else {
            this.context = ((View) callback).getContext();
            this.ic = map;
            a(dVar);
        }
    }

    public void a(@Nullable com.airbnb.lottie.d dVar) {
        this.ib = dVar;
    }

    @Nullable
    public Bitmap a(String str, @Nullable Bitmap bitmap) {
        if (bitmap == null) {
            com.airbnb.lottie.i iVar = this.ic.get(str);
            Bitmap bitmap2 = iVar.getBitmap();
            iVar.setBitmap(null);
            return bitmap2;
        }
        return b(str, bitmap);
    }

    @Nullable
    public Bitmap A(String str) {
        com.airbnb.lottie.i iVar = this.ic.get(str);
        if (iVar == null) {
            return null;
        }
        Bitmap bitmap = iVar.getBitmap();
        if (bitmap != null) {
            return bitmap;
        }
        if (this.ib != null) {
            Bitmap a = this.ib.a(iVar);
            if (a != null) {
                b(str, a);
            }
            return a;
        }
        String fileName = iVar.getFileName();
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = true;
        options.inDensity = 160;
        if (fileName.startsWith("data:") && fileName.indexOf("base64,") > 0) {
            try {
                byte[] decode = Base64.decode(fileName.substring(fileName.indexOf(44) + 1), 0);
                return b(str, BitmapFactory.decodeByteArray(decode, 0, decode.length, options));
            } catch (IllegalArgumentException e) {
                Log.w(com.airbnb.lottie.e.TAG, "data URL did not have correct base64 format.", e);
                return null;
            }
        }
        try {
            if (TextUtils.isEmpty(this.ia)) {
                throw new IllegalStateException("You must set an images folder before loading an image. Set it with LottieComposition#setImagesFolder or LottieDrawable#setImagesFolder");
            }
            return b(str, BitmapFactory.decodeStream(this.context.getAssets().open(this.ia + fileName), null, options));
        } catch (IOException e2) {
            Log.w(com.airbnb.lottie.e.TAG, "Unable to open asset.", e2);
            return null;
        }
    }

    public void aW() {
        synchronized (hZ) {
            Iterator<Map.Entry<String, com.airbnb.lottie.i>> it = this.ic.entrySet().iterator();
            while (it.hasNext()) {
                com.airbnb.lottie.i value = it.next().getValue();
                Bitmap bitmap = value.getBitmap();
                if (bitmap != null) {
                    bitmap.recycle();
                    value.setBitmap(null);
                }
            }
        }
    }

    public boolean u(Context context) {
        return (context == null && this.context == null) || this.context.equals(context);
    }

    private Bitmap b(String str, @Nullable Bitmap bitmap) {
        synchronized (hZ) {
            this.ic.get(str).setBitmap(bitmap);
        }
        return bitmap;
    }
}
