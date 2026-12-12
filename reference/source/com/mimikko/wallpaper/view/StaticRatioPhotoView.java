package com.mimikko.wallpaper.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewDebug;
import android.widget.ImageView;
import com.github.chrisbanes.photoview.PhotoView;
import def.bmh;

/* loaded from: classes2.dex */
public class StaticRatioPhotoView extends PhotoView {
    private float chI;
    private boolean dyc;

    public StaticRatioPhotoView(Context context) {
        super(context);
        this.chI = 1.8f;
        this.dyc = false;
    }

    public StaticRatioPhotoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.chI = 1.8f;
        this.dyc = false;
    }

    public StaticRatioPhotoView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.chI = 1.8f;
        this.dyc = false;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, bmh.r.StaticRatioPhotoView);
        this.chI = obtainStyledAttributes.getFloat(bmh.r.StaticRatioPhotoView_ratio, this.chI);
        this.dyc = obtainStyledAttributes.getBoolean(bmh.r.StaticRatioPhotoView_recycle, this.dyc);
        obtainStyledAttributes.recycle();
    }

    public StaticRatioPhotoView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.chI = 1.8f;
        this.dyc = false;
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onMeasure(int i, int i2) {
        int size = View.MeasureSpec.getSize(i);
        setMeasuredDimension(size, (int) (size * this.chI));
    }

    @Override // com.github.chrisbanes.photoview.PhotoView, android.widget.ImageView
    @ViewDebug.ExportedProperty
    public ImageView.ScaleType getScaleType() {
        return super.getScaleType();
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (this.dyc) {
            setImageBitmap(null);
        }
    }
}
