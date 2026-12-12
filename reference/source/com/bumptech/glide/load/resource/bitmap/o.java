package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;
import android.util.Log;
import def.ml;
import def.mm;
import java.util.concurrent.locks.Lock;

/* compiled from: DrawableToBitmapConverter.java */
/* loaded from: classes.dex */
final class o {
    private static final String TAG = "DrawableToBitmap";
    private static final ml aFp = new mm() { // from class: com.bumptech.glide.load.resource.bitmap.o.1
        @Override // def.mm, def.ml
        public void n(Bitmap bitmap) {
        }
    };

    private o() {
    }

    @Nullable
    static com.bumptech.glide.load.engine.t<Bitmap> a(ml mlVar, Drawable drawable, int i, int i2) {
        Bitmap bitmap;
        Drawable current = drawable.getCurrent();
        boolean z = false;
        if (current instanceof BitmapDrawable) {
            bitmap = ((BitmapDrawable) current).getBitmap();
        } else if (current instanceof Animatable) {
            bitmap = null;
        } else {
            bitmap = b(mlVar, current, i, i2);
            z = true;
        }
        if (!z) {
            mlVar = aFp;
        }
        return f.a(bitmap, mlVar);
    }

    @Nullable
    private static Bitmap b(ml mlVar, Drawable drawable, int i, int i2) {
        if (i == Integer.MIN_VALUE && drawable.getIntrinsicWidth() <= 0) {
            if (Log.isLoggable(TAG, 5)) {
                Log.w(TAG, "Unable to draw " + drawable + " to Bitmap with Target.SIZE_ORIGINAL because the Drawable has no intrinsic width");
            }
            return null;
        }
        if (i2 == Integer.MIN_VALUE && drawable.getIntrinsicHeight() <= 0) {
            if (Log.isLoggable(TAG, 5)) {
                Log.w(TAG, "Unable to draw " + drawable + " to Bitmap with Target.SIZE_ORIGINAL because the Drawable has no intrinsic height");
            }
            return null;
        }
        if (drawable.getIntrinsicWidth() > 0) {
            i = drawable.getIntrinsicWidth();
        }
        if (drawable.getIntrinsicHeight() > 0) {
            i2 = drawable.getIntrinsicHeight();
        }
        Lock zq = x.zq();
        zq.lock();
        Bitmap b = mlVar.b(i, i2, Bitmap.Config.ARGB_8888);
        try {
            Canvas canvas = new Canvas(b);
            drawable.setBounds(0, 0, i, i2);
            drawable.draw(canvas);
            canvas.setBitmap(null);
            return b;
        } finally {
            zq.unlock();
        }
    }
}
