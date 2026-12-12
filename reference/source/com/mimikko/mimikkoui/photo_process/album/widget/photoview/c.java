package com.mimikko.mimikkoui.photo_process.album.widget.photoview;

import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.view.GestureDetector;
import android.view.View;
import android.widget.ImageView;
import com.mimikko.mimikkoui.photo_process.album.widget.photoview.d;

/* compiled from: IPhotoView.java */
/* loaded from: classes2.dex */
public interface c {
    public static final float aSj = 1.75f;
    public static final float aSk = 1.0f;
    public static final int aSl = 200;
    public static final float lJ = 3.0f;

    void a(d.c cVar);

    void a(d.InterfaceC0070d interfaceC0070d);

    void a(d.e eVar);

    void a(d.f fVar);

    void a(d.g gVar);

    boolean arc();

    Bitmap ard();

    c are();

    void c(Matrix matrix);

    boolean d(Matrix matrix);

    RectF getDisplayRect();

    float getMaximumScale();

    float getMediumScale();

    float getMinimumScale();

    float getScale();

    ImageView.ScaleType getScaleType();

    void setAllowParentInterceptOnEdge(boolean z);

    void setMaximumScale(float f);

    void setMediumScale(float f);

    void setMinimumScale(float f);

    void setOnDoubleTapListener(GestureDetector.OnDoubleTapListener onDoubleTapListener);

    void setOnLongClickListener(View.OnLongClickListener onLongClickListener);

    void setRotationBy(float f);

    void setRotationTo(float f);

    void setScale(float f);

    void setScale(float f, float f2, float f3, boolean z);

    void setScale(float f, boolean z);

    void setScaleLevels(float f, float f2, float f3);

    void setScaleType(ImageView.ScaleType scaleType);

    void setZoomTransitionDuration(int i);

    void setZoomable(boolean z);
}
