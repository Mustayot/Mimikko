/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bci
 * 原始类名 : DefaultAlbumLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bci.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.media.ExifInterface;
import android.os.Handler;
import android.os.Looper;
import android.support.v4.util.LruCache;
import android.util.Log;
import android.widget.ImageView;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.tencent.bugly.beta.tinker.TinkerReport;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.R;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* compiled from: DefaultAlbumLoader.java */
/* loaded from: classes3.dex */
public class DefaultAlbumLoader implements com.mimikko.mimikkoui.photo_process.album.d {
    private static final String TAG = "bci";
    private static Drawable cEP = new ColorDrawable(Color.parseColor("#FF2B2B2B"));
    private static Drawable cEQ = new ColorDrawable(Color.parseColor("#FF2B2B2B"));
    private static bci cER;
    private static Handler cES;
    private final ExecutorService cEU = Executors.newFixedThreadPool(2);
    private LruCache<String, Bitmap> cET = new LruCache<String, Bitmap>(CommonNetImpl.MAX_SIZE_IN_KB) { // from class: def.bci.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.support.v4.util.LruCache
        /* renamed from: c, reason: merged with bridge method [inline-methods] */
        public int sizeOf(String str, Bitmap bitmap) {
            return bitmap.getRowBytes() * bitmap.getHeight();
        }
    };

    public static bci aqF() {
        if (cER == null) {
            synchronized (bci.class) {
                if (cER == null) {
                    cER = new DefaultAlbumLoader();
                }
            }
        }
        return cER;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Handler getHandler() {
        if (cES == null) {
            synchronized (bci.class) {
                if (cES == null) {
                    cES = new Handler(Looper.getMainLooper());
                }
            }
        }
        return cES;
    }

    public static void z(Drawable drawable) {
        if (drawable != null) {
            cEQ = drawable;
        }
    }

    public static void A(Drawable drawable) {
        if (drawable != null) {
            cEP = drawable;
        }
    }

    private bci() {
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.d
    public void a(ImageView imageView, AlbumFile albumFile, int i, int i2) {
        if (albumFile.aqc() == 1) {
            a(imageView, albumFile.getPath(), i, i2);
        } else {
            b(imageView, albumFile.getPath(), i, i2);
        }
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.d
    public void a(ImageView imageView, String str, int i, int i2) {
        imageView.setTag(bbg.h.album_image_load_tag, str);
        Bitmap h = h(str, i, i2);
        if (h == null) {
            imageView.setImageDrawable(cEQ);
            this.cEU.execute(new ArchTaskExecutor(this, imageView, str, i, i2));
            return;
        }
        a aVar = new R();
        aVar.mImageView = imageView;
        aVar.cEW = str;
        aVar.mBitmap = h;
        getHandler().post(aVar);
    }

    public void b(ImageView imageView, String str, int i, int i2) {
        imageView.setTag(bbg.h.album_image_load_tag, str);
        Bitmap h = h(str, i, i2);
        if (h == null) {
            imageView.setImageDrawable(cEQ);
            this.cEU.execute(new DefaultTaskExecutor(this, imageView, str, i, i2));
            return;
        }
        a aVar = new R();
        aVar.mImageView = imageView;
        aVar.cEW = str;
        aVar.mBitmap = h;
        getHandler().post(aVar);
    }

    /* compiled from: DefaultAlbumLoader.java */
    private static class DefaultTaskExecutor implements Runnable {
        private bci cEX;
        private int cEZ;
        private String cEe;
        private int cFa;
        private ImageView mImageView;

        c(bci bciVar, ImageView imageView, String str, int i, int i2) {
            this.cEX = bciVar;
            this.cEe = str;
            this.mImageView = imageView;
            this.cEZ = i;
            this.cFa = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            Bitmap bitmap;
            try {
                bitmap = BitmapFactory.decodeFile(new ThumbnailBuilder(this.mImageView.getContext()).hz(this.cEe));
            } catch (Exception e) {
                Log.w(bci.TAG, "Load thumbnail error, the path of file: " + this.cEe, e);
                bitmap = null;
            }
            D(bitmap);
        }

        private void D(Bitmap bitmap) {
            this.cEX.a(this.cEe, this.cEZ, this.cFa, bitmap);
            a aVar = new R();
            aVar.mBitmap = bitmap;
            aVar.mImageView = this.mImageView;
            aVar.cEW = this.cEe;
            bci.getHandler().post(aVar);
        }
    }

    /* compiled from: DefaultAlbumLoader.java */
    private static class ArchTaskExecutor implements Runnable {
        private bci cEX;
        private String cEY;
        private int cEZ;
        private int cFa;
        private ImageView mImageView;

        b(bci bciVar, ImageView imageView, String str, int i, int i2) {
            this.cEX = bciVar;
            this.cEY = str;
            this.mImageView = imageView;
            this.cEZ = i;
            this.cFa = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            D(bci.g(this.cEY, this.cEZ, this.cFa));
        }

        private void D(Bitmap bitmap) {
            this.cEX.a(this.cEY, this.cEZ, this.cFa, bitmap);
            a aVar = new R();
            aVar.mBitmap = bitmap;
            aVar.mImageView = this.mImageView;
            aVar.cEW = this.cEY;
            bci.getHandler().post(aVar);
        }
    }

    public static Bitmap g(String str, int i, int i2) {
        BufferedInputStream bufferedInputStream;
        int hu;
        File file = new File(str);
        if (file.exists()) {
            try {
                bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
                try {
                    BitmapFactory.Options options = new BitmapFactory.Options();
                    options.inJustDecodeBounds = true;
                    BitmapFactory.decodeStream(bufferedInputStream, null, options);
                    bufferedInputStream.close();
                    options.inSampleSize = a(options, i, i2);
                    boolean z = false;
                    options.inJustDecodeBounds = false;
                    Bitmap bitmap = null;
                    while (!z) {
                        BufferedInputStream bufferedInputStream2 = new BufferedInputStream(new FileInputStream(file));
                        try {
                            try {
                                bitmap = BitmapFactory.decodeStream(bufferedInputStream2, null, options);
                                z = true;
                            } catch (Throwable th) {
                                th = th;
                                bufferedInputStream = bufferedInputStream2;
                                if (bufferedInputStream != null) {
                                    try {
                                        bufferedInputStream.close();
                                    } catch (IOException e) {
                                        e.printStackTrace();
                                    }
                                }
                                throw th;
                            }
                        } catch (Exception e2) {
                            try {
                                e2.printStackTrace();
                                options.inSampleSize *= 2;
                            } catch (Exception unused) {
                                bufferedInputStream = bufferedInputStream2;
                                if (bufferedInputStream != null) {
                                    try {
                                        bufferedInputStream.close();
                                    } catch (IOException e3) {
                                        e3.printStackTrace();
                                    }
                                }
                                return null;
                            }
                        } catch (OutOfMemoryError e4) {
                            e4.printStackTrace();
                            options.inSampleSize *= 2;
                        }
                        bufferedInputStream2.close();
                        bufferedInputStream = bufferedInputStream2;
                    }
                    if ((str.endsWith(".jpg") || str.endsWith(".JPG") || str.endsWith(".jpeg") || str.endsWith(".JPEG")) && (hu = hu(str)) > 0) {
                        Matrix matrix = new Matrix();
                        matrix.setRotate(hu, bitmap.getWidth() / 2, bitmap.getHeight() / 2);
                        bitmap = Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), bitmap.getHeight(), matrix, true);
                    }
                    try {
                        bufferedInputStream.close();
                    } catch (IOException e5) {
                        e5.printStackTrace();
                    }
                    return bitmap;
                } catch (Exception unused2) {
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (Exception unused3) {
                bufferedInputStream = null;
            } catch (Throwable th3) {
                th = th3;
                bufferedInputStream = null;
            }
        }
        return null;
    }

    public static int a(BitmapFactory.Options options, int i, int i2) {
        int i3 = options.outHeight;
        int i4 = options.outWidth;
        int i5 = 1;
        if (i3 > i2 || i4 > i) {
            while (true) {
                if (i3 / i5 <= i2 && i4 / i5 <= i) {
                    break;
                }
                i5 *= 2;
            }
        }
        return i5;
    }

    public static int hu(String str) {
        try {
            int attributeInt = new ExifInterface(str).getAttributeInt("Orientation", 1);
            if (attributeInt == 3) {
                return TinkerReport.KEY_APPLIED_VERSION_CHECK;
            }
            if (attributeInt != 6) {
                return attributeInt != 8 ? 0 : 270;
            }
            return 90;
        } catch (Exception unused) {
            return 0;
        }
    }

    private Bitmap h(String str, int i, int i2) {
        Bitmap bitmap;
        synchronized (this.cET) {
            bitmap = this.cET.get(str + i + i2);
        }
        return bitmap;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, int i, int i2, Bitmap bitmap) {
        if (h(str, i, i2) != null || bitmap == null) {
            return;
        }
        synchronized (this.cET) {
            this.cET.put(str + i + i2, bitmap);
        }
    }

    /* compiled from: DefaultAlbumLoader.java */
    private static class R implements Runnable {
        String cEW;
        Bitmap mBitmap;
        ImageView mImageView;

        private a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.cEW.equals(this.mImageView.getTag(bbg.h.album_image_load_tag))) {
                if (this.mBitmap == null) {
                    this.mImageView.setImageDrawable(bci.cEP);
                } else {
                    this.mImageView.setImageBitmap(this.mBitmap);
                }
            }
        }
    }
}
