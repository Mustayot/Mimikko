package com.mimikko.mimikkoui.float_ball.funs.screen_shoot;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.hardware.display.VirtualDisplay;
import android.media.Image;
import android.media.ImageReader;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.RequiresApi;
import def.bgl;
import def.bgq;
import def.bgs;
import def.bgt;
import def.bgw;
import def.bhk;
import def.bhp;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Action;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.schedulers.Schedulers;
import java.io.File;
import java.nio.ByteBuffer;
import java.util.Date;

/* compiled from: Shotter.java */
@RequiresApi(api = 21)
/* loaded from: classes2.dex */
public class b {
    private static final String TAG = "Shotter";
    public static final String cgO = "mimikko/screenShoot";
    public static final String cgP = "yyyy_MM_dd_hh_mm_ss";
    public static final long cgQ = 50;
    public static final long cgR = 400;
    public static final int cgS = 5;
    private MediaProjectionManager cgT;
    private ImageReader cgU;
    private VirtualDisplay cgV;
    private MediaProjection cgW;
    private a cgX;
    private int cgY;
    private String cgZ;
    private Point cgk = new Point();
    private Intent cha;
    private int chb;
    private final Context mContext;
    private int mResultCode;

    /* compiled from: Shotter.java */
    public interface a {
        void ga(@Nullable String str);

        void onStart();
    }

    public b(@NonNull Context context, int i, Intent intent) {
        this.mContext = context.getApplicationContext();
        this.mResultCode = i;
        this.cha = intent;
        this.cgT = (MediaProjectionManager) this.mContext.getSystemService("media_projection");
        Point gj = bhk.gj(this.mContext);
        this.cgk.set(gj.x, gj.y);
        this.cgU = ImageReader.newInstance(this.cgk.x, this.cgk.y, 1, 1);
        this.cgZ = new File(bgw.asm(), cgO).getAbsolutePath();
        this.cgY = bgt.fZ(this.mContext);
    }

    private void ahc() {
        this.cgW = this.cgT.getMediaProjection(this.mResultCode, this.cha);
        this.cgV = this.cgW.createVirtualDisplay("screen-mirror", this.cgk.x, this.cgk.y, this.cgY, 16, this.cgU.getSurface(), null, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ahd() {
        if (this.cgV == null) {
            return;
        }
        this.cgV.release();
        this.cgV = null;
        this.cgU.close();
    }

    public void a(@Nullable a aVar) {
        this.cgX = aVar;
        if (aVar != null) {
            aVar.onStart();
        }
        ahc();
        this.chb = 0;
        bhp.d(new Runnable() { // from class: com.mimikko.mimikkoui.float_ball.funs.screen_shoot.-$$Lambda$TmYy1uV6aft4H-rQqQ9MT66vNY4
            @Override // java.lang.Runnable
            public final void run() {
                b.this.ahf();
            }
        }, 400L);
    }

    @SuppressLint({"CheckResult"})
    /* renamed from: ahe, reason: merged with bridge method [inline-methods] */
    public void ahf() {
        final Image acquireLatestImage = this.cgU.acquireLatestImage();
        this.chb++;
        if (acquireLatestImage == null && this.chb < 5) {
            bhp.d(new Runnable() { // from class: com.mimikko.mimikkoui.float_ball.funs.screen_shoot.-$$Lambda$b$5FEZm7gxGTIVspRJjz9u5GFgDVk
                @Override // java.lang.Runnable
                public final void run() {
                    b.this.ahf();
                }
            }, 50L);
        }
        if (acquireLatestImage == null) {
            if (this.cgX != null) {
                this.cgX.ga(null);
            }
        } else {
            bgl.d(TAG, "startCapture mRetryCount=" + this.chb);
            Observable.just("").map(new Function() { // from class: com.mimikko.mimikkoui.float_ball.funs.screen_shoot.-$$Lambda$b$QELImWkT_VKY0opFFLPfb4VL8_4
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    Bitmap a2;
                    a2 = b.a(acquireLatestImage, (String) obj);
                    return a2;
                }
            }).map(new Function() { // from class: com.mimikko.mimikkoui.float_ball.funs.screen_shoot.-$$Lambda$b$lLdDrTDfUaOteYPenhFDW2x34wU
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    String C;
                    C = b.this.C((Bitmap) obj);
                    return C;
                }
            }).observeOn(Schedulers.io()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.float_ball.funs.screen_shoot.-$$Lambda$b$MKJSRKgVCc23ZFBDkHMw61bEgvY
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.this.gb((String) obj);
                }
            }, new Consumer() { // from class: com.mimikko.mimikkoui.float_ball.funs.screen_shoot.-$$Lambda$b$2eRhLwdUFTK-TW-d9X0po3pwpcw
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.this.q((Throwable) obj);
                }
            }, new Action() { // from class: com.mimikko.mimikkoui.float_ball.funs.screen_shoot.-$$Lambda$b$TKl3E4EoYWv3HTHM7MCXhsO4ugs
                @Override // io.reactivex.functions.Action
                public final void run() {
                    b.this.ahd();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Bitmap a(Image image, String str) throws Exception {
        int width = image.getWidth();
        int height = image.getHeight();
        Image.Plane[] planes = image.getPlanes();
        ByteBuffer buffer = planes[0].getBuffer();
        int pixelStride = planes[0].getPixelStride();
        Bitmap createBitmap = Bitmap.createBitmap(((planes[0].getRowStride() - (pixelStride * width)) / pixelStride) + width, height, Bitmap.Config.ARGB_8888);
        createBitmap.copyPixelsFromBuffer(buffer);
        Bitmap createBitmap2 = Bitmap.createBitmap(createBitmap, 0, 0, width, height);
        image.close();
        bgq.F(createBitmap);
        return createBitmap2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ String C(Bitmap bitmap) throws Exception {
        return bgw.a(bitmap, this.cgZ, bgs.a(new Date(), cgP) + ".jpg", Bitmap.CompressFormat.JPEG);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void gb(String str) throws Exception {
        bgw.Y(this.mContext, str);
        this.cgX.ga(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void q(Throwable th) throws Exception {
        bgl.e(TAG, "startCapture");
        this.cgX.ga(null);
    }
}
