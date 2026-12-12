package com.android.launcher3.dragndrop;

import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import com.android.launcher3.Launcher;
import com.android.launcher3.ap;
import com.android.launcher3.ba;
import com.android.launcher3.folder.FolderIcon;
import com.android.launcher3.util.v;
import java.util.concurrent.Callable;

/* compiled from: FolderAdaptiveIcon.java */
@TargetApi(26)
/* loaded from: classes.dex */
public class f extends AdaptiveIconDrawable {
    private static final String TAG = "FolderAdaptiveIcon";
    private final Path WI;
    private final Drawable Wp;

    private f(Drawable drawable, Drawable drawable2, Drawable drawable3, Path path) {
        super(drawable, drawable2);
        this.Wp = drawable3;
        this.WI = path;
    }

    @Override // android.graphics.drawable.AdaptiveIconDrawable
    public Path getIconMask() {
        return this.WI;
    }

    public Drawable pD() {
        return this.Wp;
    }

    public static f a(final Launcher launcher, final long j, Point point) {
        v.tb();
        int dimensionPixelSize = launcher.getResources().getDimensionPixelSize(ba.g.blur_size_medium_outline);
        final Bitmap createBitmap = Bitmap.createBitmap(point.x - dimensionPixelSize, point.y - dimensionPixelSize, Bitmap.Config.ARGB_8888);
        float extraInsetFraction = (AdaptiveIconDrawable.getExtraInsetFraction() * 2.0f) + 1.0f;
        final Bitmap createBitmap2 = Bitmap.createBitmap((int) (point.x * extraInsetFraction), (int) (point.y * extraInsetFraction), Bitmap.Config.ARGB_8888);
        try {
            return (f) new ap().submit(new Callable<f>() { // from class: com.android.launcher3.dragndrop.f.1
                @Override // java.util.concurrent.Callable
                /* renamed from: pE, reason: merged with bridge method [inline-methods] */
                public f call() throws Exception {
                    FolderIcon q = Launcher.this.q(j);
                    if (q == null) {
                        return null;
                    }
                    return f.a(q, createBitmap, createBitmap2);
                }
            }).get();
        } catch (Exception e) {
            Log.e(TAG, "Unable to create folder icon", e);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static f a(FolderIcon folderIcon, Bitmap bitmap, Bitmap bitmap2) {
        v.ta();
        float dimension = folderIcon.getResources().getDimension(ba.g.blur_size_medium_outline) / 2.0f;
        Canvas canvas = new Canvas();
        com.android.launcher3.folder.f folderBackground = folderIcon.getFolderBackground();
        canvas.setBitmap(bitmap);
        folderBackground.drawShadow(canvas);
        folderBackground.h(canvas);
        folderIcon.g(canvas);
        float extraInsetFraction = AdaptiveIconDrawable.getExtraInsetFraction() / ((AdaptiveIconDrawable.getExtraInsetFraction() * 2.0f) + 1.0f);
        float width = bitmap2.getWidth() * extraInsetFraction;
        float height = extraInsetFraction * bitmap2.getHeight();
        canvas.setBitmap(bitmap2);
        canvas.translate(width, height);
        folderIcon.getPreviewItemManager().draw(canvas);
        canvas.setBitmap(null);
        Path path = new Path();
        Matrix matrix = new Matrix();
        matrix.setTranslate(dimension, dimension);
        folderBackground.qI().transform(matrix, path);
        return new f(new ColorDrawable(folderBackground.qF()), new a(bitmap2, dimension - width, dimension - height), new a(bitmap, dimension, dimension), path);
    }

    /* compiled from: FolderAdaptiveIcon.java */
    private static class a extends Drawable {
        private final float WL;
        private final float WM;
        private final Bitmap mBitmap;
        private final Paint mPaint = new Paint(2);

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        a(Bitmap bitmap, float f, float f2) {
            this.mBitmap = bitmap;
            this.WL = f;
            this.WM = f2;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            canvas.drawBitmap(this.mBitmap, this.WL, this.WM, this.mPaint);
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.mPaint.setColorFilter(colorFilter);
        }
    }
}
