package com.android.launcher3.dragndrop;

import android.content.Context;
import android.view.DragEvent;
import android.view.MotionEvent;
import com.android.launcher3.bf;
import com.android.launcher3.m;

/* compiled from: DragDriver.java */
/* loaded from: classes.dex */
public abstract class c {
    protected final a Vb;

    /* compiled from: DragDriver.java */
    public interface a {
        void m(float f, float f2);

        void n(float f, float f2);

        void po();

        void pp();
    }

    public abstract boolean onDragEvent(DragEvent dragEvent);

    public void pq() {
    }

    public c(a aVar) {
        this.Vb = aVar;
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        switch (motionEvent.getAction()) {
            case 1:
            case 3:
                this.Vb.m(motionEvent.getX(), motionEvent.getY());
                this.Vb.n(motionEvent.getX(), motionEvent.getY());
                break;
            case 2:
                this.Vb.m(motionEvent.getX(), motionEvent.getY());
                break;
        }
        return true;
    }

    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 1) {
            this.Vb.n(motionEvent.getX(), motionEvent.getY());
        } else if (action == 3) {
            this.Vb.pp();
        }
        return true;
    }

    public static c a(Context context, b bVar, m.a aVar, d dVar) {
        if (bf.Js && dVar.VM != null) {
            return new j(bVar, context, aVar);
        }
        return new g(bVar);
    }
}
