package com.android.launcher3.dragndrop;

import android.content.Context;
import android.view.DragEvent;
import android.view.MotionEvent;
import com.android.launcher3.m;

/* compiled from: DragDriver.java */
/* loaded from: classes.dex */
class j extends c {
    float WX;
    float WY;

    @Override // com.android.launcher3.dragndrop.c
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    @Override // com.android.launcher3.dragndrop.c
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    j(b bVar, Context context, m.a aVar) {
        super(bVar);
        this.WX = 0.0f;
        this.WY = 0.0f;
    }

    @Override // com.android.launcher3.dragndrop.c
    public boolean onDragEvent(DragEvent dragEvent) {
        switch (dragEvent.getAction()) {
            case 1:
                this.WX = dragEvent.getX();
                this.WY = dragEvent.getY();
                break;
            case 2:
                this.WX = dragEvent.getX();
                this.WY = dragEvent.getY();
                this.Vb.m(dragEvent.getX(), dragEvent.getY());
                break;
            case 3:
                this.WX = dragEvent.getX();
                this.WY = dragEvent.getY();
                this.Vb.m(dragEvent.getX(), dragEvent.getY());
                this.Vb.n(this.WX, this.WY);
                break;
            case 4:
                this.Vb.pp();
                break;
            case 6:
                this.Vb.po();
                break;
        }
        return true;
    }
}
