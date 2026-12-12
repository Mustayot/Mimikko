package com.android.launcher3.allapps;

import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.Property;
import android.view.ContextThemeWrapper;
import com.android.launcher3.ba;
import com.android.launcher3.util.ac;
import def.bgo;

/* compiled from: AllAppsBackgroundDrawable.java */
/* loaded from: classes.dex */
public class a extends Drawable {
    protected final C0012a NH;
    protected final C0012a[] NI;
    private ObjectAnimator NJ;
    private final int mHeight;
    private final int mWidth;

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }

    /* compiled from: AllAppsBackgroundDrawable.java */
    /* renamed from: com.android.launcher3.allapps.a$a, reason: collision with other inner class name */
    protected static class C0012a {
        private Drawable NK;
        private float NM;
        private float NN;
        private int mAlpha;
        private int mGravity;

        public C0012a(Context context, int i, float f, float f2, int i2) {
            this.NK = bgo.getDrawable(context, i);
            this.NM = f;
            this.NN = f2;
            this.mGravity = i2;
        }

        public void setAlpha(int i) {
            this.NK.setAlpha(i);
            this.mAlpha = i;
        }

        public int getAlpha() {
            return this.mAlpha;
        }

        public void updateBounds(Rect rect) {
            int intrinsicWidth = this.NK.getIntrinsicWidth();
            int intrinsicHeight = this.NK.getIntrinsicHeight();
            int width = rect.left + ((int) (this.NM * rect.width()));
            int height = rect.top + ((int) (this.NN * rect.height()));
            if ((this.mGravity & 1) == 1) {
                width -= intrinsicWidth / 2;
            }
            if ((this.mGravity & 16) == 16) {
                height -= intrinsicHeight / 2;
            }
            this.NK.setBounds(width, height, intrinsicWidth + width, intrinsicHeight + height);
        }

        public void draw(Canvas canvas) {
            this.NK.draw(canvas);
        }

        public Rect getBounds() {
            return this.NK.getBounds();
        }
    }

    public a(Context context) {
        Resources resources = context.getResources();
        this.mWidth = resources.getDimensionPixelSize(ba.g.all_apps_background_canvas_width);
        this.mHeight = resources.getDimensionPixelSize(ba.g.all_apps_background_canvas_height);
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, ac.i(context, ba.d.isMainColorDark) ? ba.r.AllAppsEmptySearchBackground_Dark : ba.r.AllAppsEmptySearchBackground);
        this.NH = new C0012a(contextThemeWrapper, ba.h.ic_all_apps_bg_hand, 0.575f, 0.0f, 1);
        this.NI = new C0012a[4];
        this.NI[0] = new C0012a(contextThemeWrapper, ba.h.ic_all_apps_bg_icon_1, 0.375f, 0.0f, 1);
        this.NI[1] = new C0012a(contextThemeWrapper, ba.h.ic_all_apps_bg_icon_2, 0.3125f, 0.2f, 1);
        this.NI[2] = new C0012a(contextThemeWrapper, ba.h.ic_all_apps_bg_icon_3, 0.475f, 0.26f, 1);
        this.NI[3] = new C0012a(contextThemeWrapper, ba.h.ic_all_apps_bg_icon_4, 0.7f, 0.125f, 1);
    }

    public void g(float f, int i) {
        int i2 = (int) (f * 255.0f);
        if (getAlpha() != i2) {
            this.NJ = a(this.NJ);
            this.NJ = ObjectAnimator.ofInt(this, (Property<a, Integer>) com.android.launcher3.ac.Bz, i2);
            this.NJ.setDuration(i);
            this.NJ.start();
        }
    }

    public void G(float f) {
        int i = (int) (f * 255.0f);
        if (getAlpha() != i) {
            this.NJ = a(this.NJ);
            setAlpha(i);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.mWidth;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.mHeight;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        this.NH.draw(canvas);
        for (int i = 0; i < this.NI.length; i++) {
            this.NI[i].draw(canvas);
        }
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        this.NH.updateBounds(rect);
        for (int i = 0; i < this.NI.length; i++) {
            this.NI[i].updateBounds(rect);
        }
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.NH.setAlpha(i);
        for (int i2 = 0; i2 < this.NI.length; i2++) {
            this.NI[i2].setAlpha(i);
        }
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.NH.getAlpha();
    }

    private ObjectAnimator a(ObjectAnimator objectAnimator) {
        if (objectAnimator == null) {
            return null;
        }
        objectAnimator.cancel();
        return null;
    }
}
