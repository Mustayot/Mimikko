package com.mimikko.mimikkoui.share_feature;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.NinePatchDrawable;
import android.os.Environment;
import android.support.v4.content.ContextCompat;
import com.mimikko.mimikkoui.share_service.IResultCallback;
import com.mimikko.mimikkoui.share_service.IShareService;
import com.umeng.analytics.pro.b;
import def.ati;
import def.bgl;
import def.bgt;
import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.schedulers.Schedulers;
import java.io.File;
import java.io.FileOutputStream;
import java.util.Arrays;
import java.util.Random;
import kotlin.io.c;
import kotlin.s;

/* compiled from: ShareService.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u0005¢\u0006\u0002\u0010\u0002J>\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\b\u0010\u0007\u001a\u0004\u0018\u00010\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u00042\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0002JF\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0005\u001a\u00020\u00062\b\u0010\u0007\u001a\u0004\u0018\u00010\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u00042\b\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\b\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0017¨\u0006\u0015"}, aMD = {"Lcom/mimikko/mimikkoui/share_feature/ShareService;", "Lcom/mimikko/mimikkoui/share_service/IShareService;", "()V", "generateImage", "", b.M, "Landroid/content/Context;", "bitmap", "Landroid/graphics/Bitmap;", "offset", "Landroid/graphics/Rect;", "minHeight", "", "fileName", "bgs", "", "generateShareImage", "", "callback", "Lcom/mimikko/mimikkoui/share_service/IResultCallback;", "Companion", "share_feature_release"}, k = 1)
/* loaded from: classes2.dex */
public final class ShareService implements IShareService {
    public static final Companion Companion = new Companion(null);

    @cka
    public static final String TAG = "ShareService";

    /* compiled from: ShareService.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0005"}, aMD = {"Lcom/mimikko/mimikkoui/share_feature/ShareService$Companion;", "", "()V", "TAG", "", "share_feature_release"}, k = 1)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(bzf bzfVar) {
            this();
        }
    }

    @Override // com.mimikko.mimikkoui.share_service.IShareService
    @SuppressLint({"CheckResult"})
    public void generateShareImage(@cka Context context, @ckb final Bitmap bitmap, @cka final Rect rect, final int i, @cka final String str, @ckb final int[] iArr, @ckb final IResultCallback iResultCallback) {
        bzs.j(context, b.M);
        bzs.j(rect, "offset");
        bzs.j(str, "fileName");
        final Context applicationContext = context.getApplicationContext();
        Observable.just(bitmap).map(new Function<T, R>() { // from class: com.mimikko.mimikkoui.share_feature.ShareService$generateShareImage$1
            @Override // io.reactivex.functions.Function
            @ckb
            public final String apply(@cka Bitmap bitmap2) {
                String generateImage;
                bzs.j(bitmap2, "it");
                ShareService shareService = ShareService.this;
                Context context2 = applicationContext;
                bzs.f(context2, "appContext");
                generateImage = shareService.generateImage(context2, bitmap, rect, i, str, iArr);
                return generateImage;
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer<String>() { // from class: com.mimikko.mimikkoui.share_feature.ShareService$generateShareImage$2
            @Override // io.reactivex.functions.Consumer
            public final void accept(@ckb String str2) {
                IResultCallback iResultCallback2 = IResultCallback.this;
                if (iResultCallback2 != null) {
                    iResultCallback2.onResult(str2);
                }
            }
        }, new Consumer<Throwable>() { // from class: com.mimikko.mimikkoui.share_feature.ShareService$generateShareImage$3
            @Override // io.reactivex.functions.Consumer
            public final void accept(Throwable th) {
                bgl.e(ShareService.TAG, "generateShareImage...", th);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String generateImage(Context context, Bitmap bitmap, Rect rect, int i, String str, int[] iArr) {
        if (bitmap == null || iArr == null) {
            return null;
        }
        Drawable drawable = ContextCompat.getDrawable(context, iArr[new Random().nextInt(iArr.length)]);
        if (drawable == null) {
            bgl.e(TAG, "generateImage can not get bg bgs=" + Arrays.toString(iArr));
            return null;
        }
        Rect rect2 = new Rect(bgt.dip2px(context, rect.left), bgt.dip2px(context, rect.top), bgt.dip2px(context, rect.right), bgt.dip2px(context, rect.bottom));
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth() + rect2.left + rect2.right, Math.max(bitmap.getHeight(), bgt.dip2px(context, i)) + rect2.top + rect2.bottom, Bitmap.Config.ARGB_8888);
        if (drawable instanceof NinePatchDrawable) {
            Rect rect3 = new Rect();
            drawable.getPadding(rect3);
            bgl.d(TAG, "generateImage drawable.padding:" + rect3);
        }
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        Canvas canvas = new Canvas(createBitmap);
        bzs.f(createBitmap, "targetBitmap");
        drawable.setBounds(0, 0, createBitmap.getWidth(), createBitmap.getHeight());
        drawable.draw(canvas);
        canvas.save();
        canvas.translate(rect2.left, rect2.top);
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        canvas.restore();
        File file = new File(Environment.getExternalStorageDirectory(), ati.bJy);
        if (!file.exists() && !file.mkdirs()) {
            return null;
        }
        File file2 = new File(file, str + ".png");
        FileOutputStream fileOutputStream = new FileOutputStream(file2);
        Throwable th = (Throwable) null;
        try {
            try {
                createBitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
                c.a(fileOutputStream, th);
                return file2.getAbsolutePath();
            } finally {
            }
        } catch (Throwable th2) {
            c.a(fileOutputStream, th);
            throw th2;
        }
    }
}
