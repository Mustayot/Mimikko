package com.makeramen.roundedimageview;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.widget.ImageView;
import com.squareup.picasso.Transformation;
import java.util.Arrays;

/* compiled from: RoundedTransformationBuilder.java */
/* loaded from: classes.dex */
public final class e {
    private float[] bHk = {0.0f, 0.0f, 0.0f, 0.0f};
    private boolean bHc = false;
    private float bHd = 0.0f;
    private ColorStateList bHe = ColorStateList.valueOf(-16777216);
    private ImageView.ScaleType aSJ = ImageView.ScaleType.FIT_CENTER;
    private final DisplayMetrics bHr = Resources.getSystem().getDisplayMetrics();

    public e c(ImageView.ScaleType scaleType) {
        this.aSJ = scaleType;
        return this;
    }

    public e ax(float f) {
        this.bHk[0] = f;
        this.bHk[1] = f;
        this.bHk[2] = f;
        this.bHk[3] = f;
        return this;
    }

    public e j(int i, float f) {
        this.bHk[i] = f;
        return this;
    }

    public e ay(float f) {
        return ax(TypedValue.applyDimension(1, f, this.bHr));
    }

    public e k(int i, float f) {
        return j(i, TypedValue.applyDimension(1, f, this.bHr));
    }

    public e az(float f) {
        this.bHd = f;
        return this;
    }

    public e aA(float f) {
        this.bHd = TypedValue.applyDimension(1, f, this.bHr);
        return this;
    }

    public e jf(int i) {
        this.bHe = ColorStateList.valueOf(i);
        return this;
    }

    public e b(ColorStateList colorStateList) {
        this.bHe = colorStateList;
        return this;
    }

    public e cz(boolean z) {
        this.bHc = z;
        return this;
    }

    public Transformation WX() {
        return new Transformation() { // from class: com.makeramen.roundedimageview.e.1
            public Bitmap B(Bitmap bitmap) {
                Bitmap WR = d.A(bitmap).b(e.this.aSJ).d(e.this.bHk[0], e.this.bHk[1], e.this.bHk[2], e.this.bHk[3]).aw(e.this.bHd).a(e.this.bHe).cw(e.this.bHc).WR();
                if (!bitmap.equals(WR)) {
                    bitmap.recycle();
                }
                return WR;
            }

            public String key() {
                return "r:" + Arrays.toString(e.this.bHk) + "b:" + e.this.bHd + "c:" + e.this.bHe + "o:" + e.this.bHc;
            }
        };
    }
}
