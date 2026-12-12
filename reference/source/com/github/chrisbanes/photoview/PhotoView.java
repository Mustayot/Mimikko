package com.github.chrisbanes.photoview;

import android.annotation.TargetApi;
import android.content.Context;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.View;
import android.widget.ImageView;

/* loaded from: classes.dex */
public class PhotoView extends ImageView {
    private j aSi;

    public PhotoView(Context context) {
        this(context, null);
    }

    public PhotoView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public PhotoView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init();
    }

    @TargetApi(21)
    public PhotoView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        init();
    }

    private void init() {
        this.aSi = new j(this);
        super.setScaleType(ImageView.ScaleType.MATRIX);
    }

    public j getAttacher() {
        return this.aSi;
    }

    @Override // android.widget.ImageView
    public ImageView.ScaleType getScaleType() {
        return this.aSi.getScaleType();
    }

    @Override // android.widget.ImageView
    public Matrix getImageMatrix() {
        return this.aSi.getImageMatrix();
    }

    @Override // android.view.View
    public void setOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        this.aSi.setOnLongClickListener(onLongClickListener);
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.aSi.setOnClickListener(onClickListener);
    }

    @Override // android.widget.ImageView
    public void setScaleType(ImageView.ScaleType scaleType) {
        if (this.aSi != null) {
            this.aSi.setScaleType(scaleType);
        }
    }

    @Override // android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        super.setImageDrawable(drawable);
        if (this.aSi != null) {
            this.aSi.update();
        }
    }

    @Override // android.widget.ImageView
    public void setImageResource(int i) {
        super.setImageResource(i);
        if (this.aSi != null) {
            this.aSi.update();
        }
    }

    @Override // android.widget.ImageView
    public void setImageURI(Uri uri) {
        super.setImageURI(uri);
        if (this.aSi != null) {
            this.aSi.update();
        }
    }

    @Override // android.widget.ImageView
    protected boolean setFrame(int i, int i2, int i3, int i4) {
        boolean frame = super.setFrame(i, i2, i3, i4);
        if (frame) {
            this.aSi.update();
        }
        return frame;
    }

    public void setRotationTo(float f) {
        this.aSi.setRotationTo(f);
    }

    public void setRotationBy(float f) {
        this.aSi.setRotationBy(f);
    }

    public boolean GM() {
        return this.aSi.GM();
    }

    public RectF getDisplayRect() {
        return this.aSi.getDisplayRect();
    }

    public void c(Matrix matrix) {
        this.aSi.c(matrix);
    }

    public boolean d(Matrix matrix) {
        return this.aSi.d(matrix);
    }

    public float getMinimumScale() {
        return this.aSi.getMinimumScale();
    }

    public float getMediumScale() {
        return this.aSi.getMediumScale();
    }

    public float getMaximumScale() {
        return this.aSi.getMaximumScale();
    }

    public float getScale() {
        return this.aSi.getScale();
    }

    public void setAllowParentInterceptOnEdge(boolean z) {
        this.aSi.setAllowParentInterceptOnEdge(z);
    }

    public void setMinimumScale(float f) {
        this.aSi.setMinimumScale(f);
    }

    public void setMediumScale(float f) {
        this.aSi.setMediumScale(f);
    }

    public void setMaximumScale(float f) {
        this.aSi.setMaximumScale(f);
    }

    public void setScaleLevels(float f, float f2, float f3) {
        this.aSi.setScaleLevels(f, f2, f3);
    }

    public void setOnMatrixChangeListener(e eVar) {
        this.aSi.setOnMatrixChangeListener(eVar);
    }

    public void setOnPhotoTapListener(g gVar) {
        this.aSi.setOnPhotoTapListener(gVar);
    }

    public void setOnOutsidePhotoTapListener(f fVar) {
        this.aSi.setOnOutsidePhotoTapListener(fVar);
    }

    public void setScale(float f) {
        this.aSi.setScale(f);
    }

    public void setScale(float f, boolean z) {
        this.aSi.setScale(f, z);
    }

    public void setScale(float f, float f2, float f3, boolean z) {
        this.aSi.setScale(f, f2, f3, z);
    }

    public void setZoomable(boolean z) {
        this.aSi.setZoomable(z);
    }

    public void setZoomTransitionDuration(int i) {
        this.aSi.setZoomTransitionDuration(i);
    }

    public void setOnDoubleTapListener(GestureDetector.OnDoubleTapListener onDoubleTapListener) {
        this.aSi.setOnDoubleTapListener(onDoubleTapListener);
    }

    public void setOnScaleChangeListener(h hVar) {
        this.aSi.setOnScaleChangeListener(hVar);
    }

    public void setOnSingleFlingListener(i iVar) {
        this.aSi.setOnSingleFlingListener(iVar);
    }
}
