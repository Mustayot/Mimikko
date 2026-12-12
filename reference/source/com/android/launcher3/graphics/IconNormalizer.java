package com.android.launcher3.graphics;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.internal.view.SupportMenu;
import com.android.launcher3.ad;
import com.android.launcher3.bf;
import com.liulishuo.filedownloader.model.b;
import java.io.File;
import java.nio.ByteBuffer;
import java.util.Random;

/* loaded from: classes.dex */
public class IconNormalizer {
    private static final float BOUND_RATIO_MARGIN = 0.05f;
    private static final float CIRCLE_AREA_BY_RECT = 0.7853982f;
    private static final boolean DEBUG = false;
    private static final float LINEAR_SCALE_SLOPE = 0.040449437f;
    private static final Object LOCK = new Object();
    private static final float MAX_CIRCLE_AREA_FACTOR = 0.6597222f;
    private static final float MAX_SQUARE_AREA_FACTOR = 0.6510417f;
    private static final int MIN_VISIBLE_ALPHA = 40;
    private static final float PIXEL_DIFF_PERCENTAGE_THRESHOLD = 0.005f;
    private static final float SCALE_NOT_INITIALIZED = 0.0f;
    private static final String TAG = "IconNormalizer";
    private static IconNormalizer sIconNormalizer;
    private float mAdaptiveIconScale;
    private final Bitmap mBitmap;
    private final Bitmap mBitmapARGB;
    private final Canvas mCanvas;
    private final Canvas mCanvasARGB;
    private final File mDir;
    private int mFileId;
    private final float[] mLeftBorder;
    private final Matrix mMatrix;
    private final int mMaxSize;
    private final Paint mPaintMaskShape;
    private final Paint mPaintMaskShapeOutline;
    private final byte[] mPixels;
    private final int[] mPixelsARGB;
    private final Random mRandom;
    private final float[] mRightBorder;
    private final Rect mBounds = new Rect();
    private final Rect mAdaptiveIconBounds = new Rect();
    private final Paint mPaintIcon = new Paint();

    private IconNormalizer(Context context) {
        this.mMaxSize = ad.U(context).yQ * 2;
        this.mBitmap = Bitmap.createBitmap(this.mMaxSize, this.mMaxSize, Bitmap.Config.ALPHA_8);
        this.mCanvas = new Canvas(this.mBitmap);
        this.mPixels = new byte[this.mMaxSize * this.mMaxSize];
        this.mPixelsARGB = new int[this.mMaxSize * this.mMaxSize];
        this.mLeftBorder = new float[this.mMaxSize];
        this.mRightBorder = new float[this.mMaxSize];
        this.mBitmapARGB = Bitmap.createBitmap(this.mMaxSize, this.mMaxSize, Bitmap.Config.ARGB_8888);
        this.mCanvasARGB = new Canvas(this.mBitmapARGB);
        this.mPaintIcon.setColor(-1);
        this.mPaintMaskShape = new Paint();
        this.mPaintMaskShape.setColor(SupportMenu.CATEGORY_MASK);
        this.mPaintMaskShape.setStyle(Paint.Style.FILL);
        this.mPaintMaskShape.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.XOR));
        this.mPaintMaskShapeOutline = new Paint();
        this.mPaintMaskShapeOutline.setStrokeWidth(context.getResources().getDisplayMetrics().density * 2.0f);
        this.mPaintMaskShapeOutline.setStyle(Paint.Style.STROKE);
        this.mPaintMaskShapeOutline.setColor(-16777216);
        this.mPaintMaskShapeOutline.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        this.mMatrix = new Matrix();
        this.mAdaptiveIconScale = 0.0f;
        this.mDir = context.getExternalFilesDir(null);
        this.mRandom = new Random();
    }

    private boolean isShape(Path path) {
        if (Math.abs((this.mBounds.width() / this.mBounds.height()) - 1.0f) > BOUND_RATIO_MARGIN) {
            return false;
        }
        this.mFileId = this.mRandom.nextInt();
        this.mBitmapARGB.eraseColor(0);
        this.mCanvasARGB.drawBitmap(this.mBitmap, 0.0f, 0.0f, this.mPaintIcon);
        this.mMatrix.reset();
        this.mMatrix.setScale(this.mBounds.width(), this.mBounds.height());
        this.mMatrix.postTranslate(this.mBounds.left, this.mBounds.top);
        path.transform(this.mMatrix);
        this.mCanvasARGB.drawPath(path, this.mPaintMaskShape);
        this.mCanvasARGB.drawPath(path, this.mPaintMaskShapeOutline);
        return isTransparentBitmap(this.mBitmapARGB);
    }

    private boolean isTransparentBitmap(Bitmap bitmap) {
        int width = this.mBounds.width();
        int height = this.mBounds.height();
        bitmap.getPixels(this.mPixelsARGB, 0, width, this.mBounds.left, this.mBounds.top, width, height);
        int i = 0;
        for (int i2 = 0; i2 < width * height; i2++) {
            if (Color.alpha(this.mPixelsARGB[i2]) > 40) {
                i++;
            }
        }
        return ((float) i) / ((float) (this.mBounds.width() * this.mBounds.height())) < PIXEL_DIFF_PERCENTAGE_THRESHOLD;
    }

    /* JADX WARN: Code restructure failed: missing block: B:89:0x004d, code lost:
    
        if (r4 <= r17.mMaxSize) goto L28;
     */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0084  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x00dd A[Catch: all -> 0x0184, TryCatch #0 {, blocks: (B:4:0x0009, B:6:0x000e, B:8:0x0012, B:11:0x001a, B:12:0x001f, B:16:0x0023, B:20:0x0030, B:22:0x0034, B:24:0x0059, B:28:0x008b, B:35:0x009a, B:38:0x00a1, B:42:0x00b3, B:44:0x00be, B:51:0x00ce, B:53:0x00dd, B:57:0x00f3, B:58:0x00e8, B:61:0x00f6, B:64:0x0117, B:66:0x0129, B:68:0x014b, B:70:0x014e, B:71:0x0157, B:73:0x015f, B:74:0x0166, B:76:0x016a, B:78:0x0170, B:80:0x0177, B:83:0x010c, B:86:0x0038, B:88:0x004b, B:91:0x0053, B:93:0x0057, B:94:0x004f), top: B:3:0x0009 }] */
    /* JADX WARN: Removed duplicated region for block: B:63:0x0108  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0129 A[Catch: all -> 0x0184, TryCatch #0 {, blocks: (B:4:0x0009, B:6:0x000e, B:8:0x0012, B:11:0x001a, B:12:0x001f, B:16:0x0023, B:20:0x0030, B:22:0x0034, B:24:0x0059, B:28:0x008b, B:35:0x009a, B:38:0x00a1, B:42:0x00b3, B:44:0x00be, B:51:0x00ce, B:53:0x00dd, B:57:0x00f3, B:58:0x00e8, B:61:0x00f6, B:64:0x0117, B:66:0x0129, B:68:0x014b, B:70:0x014e, B:71:0x0157, B:73:0x015f, B:74:0x0166, B:76:0x016a, B:78:0x0170, B:80:0x0177, B:83:0x010c, B:86:0x0038, B:88:0x004b, B:91:0x0053, B:93:0x0057, B:94:0x004f), top: B:3:0x0009 }] */
    /* JADX WARN: Removed duplicated region for block: B:73:0x015f A[Catch: all -> 0x0184, TryCatch #0 {, blocks: (B:4:0x0009, B:6:0x000e, B:8:0x0012, B:11:0x001a, B:12:0x001f, B:16:0x0023, B:20:0x0030, B:22:0x0034, B:24:0x0059, B:28:0x008b, B:35:0x009a, B:38:0x00a1, B:42:0x00b3, B:44:0x00be, B:51:0x00ce, B:53:0x00dd, B:57:0x00f3, B:58:0x00e8, B:61:0x00f6, B:64:0x0117, B:66:0x0129, B:68:0x014b, B:70:0x014e, B:71:0x0157, B:73:0x015f, B:74:0x0166, B:76:0x016a, B:78:0x0170, B:80:0x0177, B:83:0x010c, B:86:0x0038, B:88:0x004b, B:91:0x0053, B:93:0x0057, B:94:0x004f), top: B:3:0x0009 }] */
    /* JADX WARN: Removed duplicated region for block: B:83:0x010c A[Catch: all -> 0x0184, TryCatch #0 {, blocks: (B:4:0x0009, B:6:0x000e, B:8:0x0012, B:11:0x001a, B:12:0x001f, B:16:0x0023, B:20:0x0030, B:22:0x0034, B:24:0x0059, B:28:0x008b, B:35:0x009a, B:38:0x00a1, B:42:0x00b3, B:44:0x00be, B:51:0x00ce, B:53:0x00dd, B:57:0x00f3, B:58:0x00e8, B:61:0x00f6, B:64:0x0117, B:66:0x0129, B:68:0x014b, B:70:0x014e, B:71:0x0157, B:73:0x015f, B:74:0x0166, B:76:0x016a, B:78:0x0170, B:80:0x0177, B:83:0x010c, B:86:0x0038, B:88:0x004b, B:91:0x0053, B:93:0x0057, B:94:0x004f), top: B:3:0x0009 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized float getScale(@NonNull Drawable drawable, @Nullable RectF rectF, @Nullable Path path, @Nullable boolean[] zArr) {
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        float sqrt;
        if (bf.Jq && (drawable instanceof AdaptiveIconDrawable) && this.mAdaptiveIconScale != 0.0f) {
            if (rectF != null) {
                rectF.set(this.mAdaptiveIconBounds);
            }
            return this.mAdaptiveIconScale;
        }
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        if (intrinsicWidth > 0 && intrinsicHeight > 0) {
            if (intrinsicWidth > this.mMaxSize || intrinsicHeight > this.mMaxSize) {
                int max = Math.max(intrinsicWidth, intrinsicHeight);
                intrinsicWidth = (this.mMaxSize * intrinsicWidth) / max;
                intrinsicHeight = (this.mMaxSize * intrinsicHeight) / max;
            }
            this.mBitmap.eraseColor(0);
            drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
            drawable.draw(this.mCanvas);
            ByteBuffer wrap = ByteBuffer.wrap(this.mPixels);
            wrap.rewind();
            this.mBitmap.copyPixelsToBuffer(wrap);
            int i7 = this.mMaxSize + 1;
            int i8 = this.mMaxSize - intrinsicWidth;
            i = i7;
            i3 = -1;
            i4 = -1;
            i5 = -1;
            int i9 = 0;
            for (i2 = 0; i2 < intrinsicHeight; i2++) {
                int i10 = i9;
                int i11 = -1;
                int i12 = -1;
                for (int i13 = 0; i13 < intrinsicWidth; i13++) {
                    if ((this.mPixels[i10] & b.bAr) > 40) {
                        if (i11 == -1) {
                            i11 = i13;
                        }
                        i12 = i13;
                    }
                    i10++;
                }
                i9 = i10 + i8;
                this.mLeftBorder[i2] = i11;
                this.mRightBorder[i2] = i12;
                if (i11 != -1) {
                    if (i3 == -1) {
                        i3 = i2;
                    }
                    int min = Math.min(i, i11);
                    i4 = Math.max(i4, i12);
                    i5 = i2;
                    i = min;
                }
            }
            if (i3 != -1 && i4 != -1) {
                convertToConvexArray(this.mLeftBorder, 1, i3, i5);
                convertToConvexArray(this.mRightBorder, -1, i3, i5);
                float f = 0.0f;
                for (i6 = 0; i6 < intrinsicHeight; i6++) {
                    if (this.mLeftBorder[i6] > -1.0f) {
                        f += (this.mRightBorder[i6] - this.mLeftBorder[i6]) + 1.0f;
                    }
                }
                float f2 = f / (((i5 + 1) - i3) * ((i4 + 1) - i));
                float f3 = f2 >= CIRCLE_AREA_BY_RECT ? MAX_CIRCLE_AREA_FACTOR : ((1.0f - f2) * LINEAR_SCALE_SLOPE) + MAX_SQUARE_AREA_FACTOR;
                this.mBounds.left = i;
                this.mBounds.right = i4;
                this.mBounds.top = i3;
                this.mBounds.bottom = i5;
                if (rectF != null) {
                    float f4 = intrinsicWidth;
                    rectF.set(this.mBounds.left / f4, this.mBounds.top, 1.0f - (this.mBounds.right / f4), 1.0f - (this.mBounds.bottom / intrinsicHeight));
                }
                if (zArr != null && zArr.length > 0) {
                    zArr[0] = isShape(path);
                }
                sqrt = f / (intrinsicWidth * intrinsicHeight) > f3 ? (float) Math.sqrt(f3 / r8) : 1.0f;
                if (bf.Jq && (drawable instanceof AdaptiveIconDrawable) && this.mAdaptiveIconScale == 0.0f) {
                    this.mAdaptiveIconScale = sqrt;
                    this.mAdaptiveIconBounds.set(this.mBounds);
                }
                return sqrt;
            }
            return 1.0f;
        }
        intrinsicWidth = this.mMaxSize;
        if (intrinsicHeight <= 0 || intrinsicHeight > this.mMaxSize) {
            intrinsicHeight = this.mMaxSize;
        }
        this.mBitmap.eraseColor(0);
        drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
        drawable.draw(this.mCanvas);
        ByteBuffer wrap2 = ByteBuffer.wrap(this.mPixels);
        wrap2.rewind();
        this.mBitmap.copyPixelsToBuffer(wrap2);
        int i72 = this.mMaxSize + 1;
        int i82 = this.mMaxSize - intrinsicWidth;
        i = i72;
        i3 = -1;
        i4 = -1;
        i5 = -1;
        int i92 = 0;
        while (i2 < intrinsicHeight) {
        }
        if (i3 != -1) {
            convertToConvexArray(this.mLeftBorder, 1, i3, i5);
            convertToConvexArray(this.mRightBorder, -1, i3, i5);
            float f5 = 0.0f;
            while (i6 < intrinsicHeight) {
            }
            float f22 = f5 / (((i5 + 1) - i3) * ((i4 + 1) - i));
            if (f22 >= CIRCLE_AREA_BY_RECT) {
            }
            this.mBounds.left = i;
            this.mBounds.right = i4;
            this.mBounds.top = i3;
            this.mBounds.bottom = i5;
            if (rectF != null) {
            }
            if (zArr != null) {
                zArr[0] = isShape(path);
            }
            if (f5 / (intrinsicWidth * intrinsicHeight) > f3) {
            }
            if (bf.Jq) {
                this.mAdaptiveIconScale = sqrt;
                this.mAdaptiveIconBounds.set(this.mBounds);
            }
            return sqrt;
        }
        return 1.0f;
    }

    private static void convertToConvexArray(float[] fArr, int i, int i2, int i3) {
        float[] fArr2 = new float[fArr.length - 1];
        float f = Float.MAX_VALUE;
        int i4 = -1;
        for (int i5 = i2 + 1; i5 <= i3; i5++) {
            if (fArr[i5] > -1.0f) {
                if (f == Float.MAX_VALUE) {
                    i4 = i2;
                } else {
                    float f2 = ((fArr[i5] - fArr[i4]) / (i5 - i4)) - f;
                    float f3 = i;
                    if (f2 * f3 < 0.0f) {
                        while (i4 > i2) {
                            i4--;
                            if ((((fArr[i5] - fArr[i4]) / (i5 - i4)) - fArr2[i4]) * f3 >= 0.0f) {
                                break;
                            }
                        }
                    }
                }
                f = (fArr[i5] - fArr[i4]) / (i5 - i4);
                for (int i6 = i4; i6 < i5; i6++) {
                    fArr2[i6] = f;
                    fArr[i6] = fArr[i4] + ((i6 - i4) * f);
                }
                i4 = i5;
            }
        }
    }

    public static IconNormalizer getInstance(Context context) {
        synchronized (LOCK) {
            if (sIconNormalizer == null) {
                sIconNormalizer = new IconNormalizer(context);
            }
        }
        return sIconNormalizer;
    }
}
