package com.mimikko.mimikkoui.photo_process.album.widget.photoview;

import android.graphics.RectF;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.widget.ImageView;

/* compiled from: DefaultOnDoubleTapListener.java */
/* loaded from: classes2.dex */
public class b implements GestureDetector.OnDoubleTapListener {
    private d cGW;

    @Override // android.view.GestureDetector.OnDoubleTapListener
    public boolean onDoubleTapEvent(MotionEvent motionEvent) {
        return false;
    }

    public b(d dVar) {
        a(dVar);
    }

    public void a(d dVar) {
        this.cGW = dVar;
    }

    @Override // android.view.GestureDetector.OnDoubleTapListener
    public boolean onSingleTapConfirmed(MotionEvent motionEvent) {
        RectF displayRect;
        if (this.cGW == null) {
            return false;
        }
        ImageView arf = this.cGW.arf();
        if (this.cGW.arg() != null && (displayRect = this.cGW.getDisplayRect()) != null) {
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            if (displayRect.contains(x, y)) {
                this.cGW.arg().d(arf, (x - displayRect.left) / displayRect.width(), (y - displayRect.top) / displayRect.height());
                return true;
            }
            this.cGW.arg().arj();
        }
        if (this.cGW.arh() != null) {
            this.cGW.arh().e(arf, motionEvent.getX(), motionEvent.getY());
        }
        return false;
    }

    @Override // android.view.GestureDetector.OnDoubleTapListener
    public boolean onDoubleTap(MotionEvent motionEvent) {
        if (this.cGW == null) {
            return false;
        }
        try {
            float scale = this.cGW.getScale();
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            if (scale < this.cGW.getMediumScale()) {
                this.cGW.setScale(this.cGW.getMediumScale(), x, y, true);
            } else if (scale >= this.cGW.getMediumScale() && scale < this.cGW.getMaximumScale()) {
                this.cGW.setScale(this.cGW.getMaximumScale(), x, y, true);
            } else {
                this.cGW.setScale(this.cGW.getMinimumScale(), x, y, true);
            }
        } catch (ArrayIndexOutOfBoundsException unused) {
        }
        return true;
    }
}
