package com.android.launcher3;

import android.graphics.Rect;
import com.android.launcher3.dragndrop.DragView;

/* compiled from: DropTarget.java */
/* loaded from: classes.dex */
public interface m {
    void a(a aVar);

    void b(a aVar);

    void c(Rect rect);

    void c(a aVar);

    boolean d(a aVar);

    void e(a aVar);

    boolean hj();

    void hl();

    /* compiled from: DropTarget.java */
    public static class a {
        public boolean wo;
        public com.android.launcher3.accessibility.c wr;
        public int x = -1;
        public int y = -1;
        public int wh = -1;
        public int wi = -1;
        public boolean wj = false;
        public DragView wk = null;
        public aa wl = null;
        public aa wm = null;
        public l wn = null;
        public Runnable wp = null;
        public boolean cancelled = false;
        public boolean wq = true;

        public final float[] a(float[] fArr) {
            if (fArr == null) {
                fArr = new float[2];
            }
            int i = this.x - this.wh;
            int i2 = this.y - this.wi;
            fArr[0] = i + (this.wk.getDragRegion().width() / 2);
            fArr[1] = i2 + (this.wk.getDragRegion().height() / 2);
            return fArr;
        }
    }
}
