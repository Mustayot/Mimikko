package com.mimikko.mimikkoui.photo_process.durban.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import def.beb;

/* loaded from: classes2.dex */
public class GestureCropImageView extends CropImageView {
    private static final int cJS = 200;
    private GestureDetector aSu;
    private ScaleGestureDetector cJT;
    private beb cJU;
    private float cJV;
    private float cJW;
    private boolean cJX;
    private boolean cJY;
    private int cJZ;

    public GestureCropImageView(Context context) {
        super(context);
        this.cJX = true;
        this.cJY = true;
        this.cJZ = 5;
    }

    public GestureCropImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public GestureCropImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cJX = true;
        this.cJY = true;
        this.cJZ = 5;
    }

    public void setScaleEnabled(boolean z) {
        this.cJY = z;
    }

    public boolean asg() {
        return this.cJY;
    }

    public void setRotateEnabled(boolean z) {
        this.cJX = z;
    }

    public boolean ash() {
        return this.cJX;
    }

    public void setDoubleTapScaleSteps(int i) {
        this.cJZ = i;
    }

    public int getDoubleTapScaleSteps() {
        return this.cJZ;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if ((motionEvent.getAction() & 255) == 0) {
            asa();
        }
        if (motionEvent.getPointerCount() > 1) {
            this.cJV = (motionEvent.getX(0) + motionEvent.getX(1)) / 2.0f;
            this.cJW = (motionEvent.getY(0) + motionEvent.getY(1)) / 2.0f;
        }
        this.aSu.onTouchEvent(motionEvent);
        if (this.cJY) {
            this.cJT.onTouchEvent(motionEvent);
        }
        if (this.cJX) {
            this.cJU.onTouchEvent(motionEvent);
        }
        if ((motionEvent.getAction() & 255) == 1) {
            setImageToWrapCropBounds();
        }
        return true;
    }

    @Override // com.mimikko.mimikkoui.photo_process.durban.view.TransformImageView
    protected void init() {
        super.init();
        asi();
    }

    protected float getDoubleTapTargetScale() {
        return getCurrentScale() * ((float) Math.pow(getMaxScale() / getMinScale(), 1.0f / this.cJZ));
    }

    private void asi() {
        this.aSu = new GestureDetector(getContext(), new a(), null, true);
        this.cJT = new ScaleGestureDetector(getContext(), new c());
        this.cJU = new beb(new b());
    }

    private class c extends ScaleGestureDetector.SimpleOnScaleGestureListener {
        private c() {
        }

        @Override // android.view.ScaleGestureDetector.SimpleOnScaleGestureListener, android.view.ScaleGestureDetector.OnScaleGestureListener
        public boolean onScale(ScaleGestureDetector scaleGestureDetector) {
            GestureCropImageView.this.n(scaleGestureDetector.getScaleFactor(), GestureCropImageView.this.cJV, GestureCropImageView.this.cJW);
            return true;
        }
    }

    private class a extends GestureDetector.SimpleOnGestureListener {
        private a() {
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
        public boolean onDoubleTap(MotionEvent motionEvent) {
            GestureCropImageView.this.a(GestureCropImageView.this.getDoubleTapTargetScale(), motionEvent.getX(), motionEvent.getY(), 200L);
            return super.onDoubleTap(motionEvent);
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
            GestureCropImageView.this.L(-f, -f2);
            return true;
        }
    }

    private class b extends beb.b {
        private b() {
        }

        @Override // def.beb.b, def.beb.a
        public boolean a(beb bebVar) {
            GestureCropImageView.this.o(bebVar.arZ(), GestureCropImageView.this.cJV, GestureCropImageView.this.cJW);
            return true;
        }
    }
}
